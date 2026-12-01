/* ----------------------------------------------------------------------
   SPARTA - Stochastic PArallel Rarefied-gas Time-accurate Analyzer
   http://sparta.github.io
   Steve Plimpton, sjplimp@gmail.com, Michael Gallis, magalli@sandia.gov
   Sandia National Laboratories

   Copyright (2014) Sandia Corporation.  Under the terms of Contract
   DE-AC04-94AL85000 with Sandia Corporation, the U.S. Government retains
   certain rights in this software.  This software is distributed under
   the GNU General Public License.

   See the README file in the top-level SPARTA directory.
------------------------------------------------------------------------- */

/* ----------------------------------------------------------------------
   Contributing authors: adapter plan sparta_precice/SPARTA_PRECICE_ADAPTER_PLAN.md
   Phase 3: register one preCICE vertex per owned surf element (centroid),
   initialize preCICE on the first run, advance once per Nevery steps,
   stop the run when the coupling ends.  No data exchange yet.
------------------------------------------------------------------------- */

#include "string.h"
#include "stdlib.h"
#include "fix_precice.h"
#include "surf.h"
#include "domain.h"
#include "modify.h"
#include "compute.h"
#include "comm.h"
#include "update.h"
#include "timer.h"
#include "memory.h"
#include "error.h"

#include <precice/precice.hpp>
#include <precice/Tooling.hpp>
#include <string>
#include <exception>

using namespace SPARTA_NS;

enum{COMPUTE,FIX,CUSTOM};
enum{WINDOW};
enum{INT,DOUBLE};                      // several files

// all preCICE state is kept here so that fix_precice.h stays free of
// preCICE headers (see note in the header)

struct FixPrecice::Impl {
  precice::Participant *p;
  Impl() : p(NULL) {}
  ~Impl() { delete p; }      // preCICE finalizes in ~Participant if needed
};

/* ---------------------------------------------------------------------- */

FixPrecice::FixPrecice(SPARTA *sparta, int narg, char **arg) :
  Fix(sparta, narg, arg)
{
  // fix ID precice group-ID Nevery config-file participant-name mesh-name keyword args ...

  if (narg < 7) error->all(FLERR,"Illegal fix precice command");

  // implicit mode is checked first: `global surfs implicit` sets the flag
  // before any surfs exist, and the fix is not meant for that mode at all

  if (surf->implicit)
    error->all(FLERR,"Cannot use fix precice with implicit surfs");
  if (!surf->exist)
    error->all(FLERR,"Cannot use fix precice with no surfs defined");

  int igroup = surf->find_group(arg[2]);
  if (igroup < 0) error->all(FLERR,"Fix precice group ID does not exist");
  groupbit = surf->bitmask[igroup];

  nevery = atoi(arg[3]);
  if (nevery <= 0) error->all(FLERR,"Illegal fix precice command");

  int n = strlen(arg[4]) + 1;
  configfile = new char[n];
  strcpy(configfile,arg[4]);
  n = strlen(arg[5]) + 1;
  participant = new char[n];
  strcpy(participant,arg[5]);
  n = strlen(arg[6]) + 1;
  meshname = new char[n];
  strcpy(meshname,arg[6]);

  meshfile = NULL;
  dimension = domain->dimension;
  nwrite = 0;
  wfields = NULL;
  nread = 0;
  rfields = NULL;
  initread = 1;
  dtmode = WINDOW;
  nwindow = 0; niter = 0; nadvance = 0; ckpt_step = -1;
  ninit = 0; inits = NULL;

  // optional keywords

  int iarg = 7;
  while (iarg < narg) {
    if (strcmp(arg[iarg],"meshfile") == 0) {
      if (iarg+2 > narg) error->all(FLERR,"Illegal fix precice command");
      n = strlen(arg[iarg+1]) + 1;
      meshfile = new char[n];
      strcpy(meshfile,arg[iarg+1]);
      iarg += 2;
    } else if (strcmp(arg[iarg],"write") == 0) {
      // write data-name source   OR   write data-name vector src1 src2 [src3]
      if (iarg+3 > narg) error->all(FLERR,"Illegal fix precice command");
      wfields = (WriteField *)
        memory->srealloc(wfields,(nwrite+1)*sizeof(WriteField),"precice:wfields");
      WriteField &wf = wfields[nwrite];
      n = strlen(arg[iarg+1]) + 1;
      wf.dataname = new char[n];
      strcpy(wf.dataname,arg[iarg+1]);
      wf.buf = NULL;
      if (strcmp(arg[iarg+2],"vector") == 0) {
        wf.ncomp = dimension;
        if (iarg+3+wf.ncomp > narg) error->all(FLERR,"Illegal fix precice command");
        wf.src = new Source[wf.ncomp];
        for (int c = 0; c < wf.ncomp; c++) parse_source(arg[iarg+3+c],wf.src[c]);
        iarg += 3 + wf.ncomp;
      } else {
        wf.ncomp = 1;
        wf.src = new Source[1];
        parse_source(arg[iarg+2],wf.src[0]);
        iarg += 3;
      }
      nwrite++;
    } else if (strcmp(arg[iarg],"read") == 0) {
      // read data-name s_attribute
      if (iarg+3 > narg) error->all(FLERR,"Illegal fix precice command");
      if (strncmp(arg[iarg+2],"s_",2) != 0)
        error->all(FLERR,"Fix precice read target must be a custom per-surf attribute (s_name)");
      rfields = (ReadField *)
        memory->srealloc(rfields,(nread+1)*sizeof(ReadField),"precice:rfields");
      ReadField &rf = rfields[nread];
      n = strlen(arg[iarg+1]) + 1;
      rf.dataname = new char[n];
      strcpy(rf.dataname,arg[iarg+1]);
      n = strlen(arg[iarg+2]);
      rf.attrname = new char[n];
      strcpy(rf.attrname,&arg[iarg+2][2]);
      rf.ncomp = 0; rf.custom = -1; rf.created = 0;
      rf.minflag = 0; rf.minvalue = 0.0; rf.buf = NULL;
      nread++;
      iarg += 3;
    } else if (strcmp(arg[iarg],"readmin") == 0) {
      // readmin s_attribute value : abort if any received value < value
      if (iarg+3 > narg) error->all(FLERR,"Illegal fix precice command");
      int found = 0;
      for (int r = 0; r < nread; r++)
        if (strncmp(arg[iarg+1],"s_",2) == 0 && strcmp(&arg[iarg+1][2],rfields[r].attrname) == 0) {
          rfields[r].minflag = 1;
          rfields[r].minvalue = atof(arg[iarg+2]);
          found = 1;
        }
      if (!found) error->all(FLERR,"Fix precice readmin attribute is not a read target");
      iarg += 3;
    } else if (strcmp(arg[iarg],"init") == 0) {
      // init s_attribute value : initial value of a read attribute (first run)
      if (iarg+3 > narg) error->all(FLERR,"Illegal fix precice command");
      if (strncmp(arg[iarg+1],"s_",2) != 0)
        error->all(FLERR,"Fix precice init target must be a custom per-surf attribute (s_name)");
      inits = (InitValue *) memory->srealloc(inits,(ninit+1)*sizeof(InitValue),"precice:inits");
      n = strlen(arg[iarg+1]);
      inits[ninit].attrname = new char[n];
      strcpy(inits[ninit].attrname,&arg[iarg+1][2]);
      inits[ninit].value = atof(arg[iarg+2]);
      ninit++;
      iarg += 3;
    } else if (strcmp(arg[iarg],"initread") == 0) {
      if (iarg+2 > narg) error->all(FLERR,"Illegal fix precice command");
      if (strcmp(arg[iarg+1],"yes") == 0) initread = 1;
      else if (strcmp(arg[iarg+1],"no") == 0) initread = 0;
      else error->all(FLERR,"Illegal fix precice command");
      iarg += 2;
    } else if (strcmp(arg[iarg],"dt") == 0) {
      if (iarg+2 > narg) error->all(FLERR,"Illegal fix precice command");
      if (strcmp(arg[iarg+1],"window") == 0) dtmode = WINDOW;
      else error->all(FLERR,"Fix precice dt mode must be window (sparta subcycling not supported)");
      iarg += 2;
    } else if (strcmp(arg[iarg],"checkpoint") == 0) {
      if (iarg+2 > narg) error->all(FLERR,"Illegal fix precice command");
      if (strcmp(arg[iarg+1],"resample") != 0)
        error->all(FLERR,"Fix precice checkpoint mode must be resample (particle rollback not supported)");
      iarg += 2;
    } else error->all(FLERR,"Illegal fix precice command");
  }

  // this fix exposes one global scalar: 1 while coupling is ongoing, else 0

  scalar_flag = 1;
  vector_flag = 1;
  size_vector = 4;
  global_freq = 1;
  ongoing = 1;
  firstflag = 1;

  nvert = 0;
  ivert = NULL;
  vertexids = NULL;
  coords = NULL;
  surfids = NULL;

  // construct the preCICE participant on SPARTA's own communicator
  // preCICE parses the XML here; errors in the XML abort here

  impl = new Impl();
  try {
    impl->p = new precice::Participant(participant,configfile,
                                       comm->me,comm->nprocs,(void *) &world);
  } catch (std::exception &e) {
    // preCICE reports configuration problems as exceptions;
    // convert to a SPARTA error so the run stops cleanly on all ranks
    char msg[1024];
    snprintf(msg,sizeof(msg),"Fix precice: preCICE error: %s",e.what());
    error->one(FLERR,msg);
  }

  if (comm->me == 0) {
    std::string info = precice::getVersionInformation();
    if (screen) fprintf(screen,"Fix precice: participant %s, mesh %s, "
                        "preCICE %s\n",participant,meshname,info.c_str());
    if (logfile) fprintf(logfile,"Fix precice: participant %s, mesh %s, "
                         "preCICE %s\n",participant,meshname,info.c_str());
  }

  // read targets: custom per-surf attributes, created here if absent so that
  // later commands (surf_collide, fix emit/surf) can refer to them
  // a scalar preCICE datum -> custom vector; a vector datum -> custom array
  // with one column per component; an existing attribute may have more columns

  for (int r = 0; r < nread; r++) {
    ReadField &rf = rfields[r];
    try {
      rf.ncomp = impl->p->getDataDimensions(meshname,rf.dataname);
    } catch (std::exception &e) {
      char msg[1024];
      snprintf(msg,sizeof(msg),"Fix precice: preCICE error: %s",e.what());
      error->one(FLERR,msg);
    }
    rf.custom = surf->find_custom(rf.attrname);
    if (rf.custom < 0) {
      int ncols = (rf.ncomp == 1) ? 0 : rf.ncomp;
      rf.custom = surf->add_custom(rf.attrname,DOUBLE,ncols);
      rf.created = 1;
    } else {
      if (surf->etype[rf.custom] != DOUBLE)
        error->all(FLERR,"Fix precice read attribute is not floating point");
      if (rf.ncomp == 1 && surf->esize[rf.custom] != 0)
        error->all(FLERR,"Fix precice read attribute for scalar data must be a vector");
      if (rf.ncomp > 1 && surf->esize[rf.custom] < rf.ncomp)
        error->all(FLERR,"Fix precice read attribute has fewer columns than the data");
    }
  }
}

/* ---------------------------------------------------------------------- */

FixPrecice::~FixPrecice()
{
  delete impl;
  delete [] configfile;
  delete [] participant;
  delete [] meshname;
  delete [] meshfile;
  memory->destroy(ivert);
  memory->destroy(vertexids);
  memory->destroy(coords);
  memory->destroy(surfids);
  for (int w = 0; w < nwrite; w++) {
    delete [] wfields[w].dataname;
    for (int c = 0; c < wfields[w].ncomp; c++) delete [] wfields[w].src[c].id;
    delete [] wfields[w].src;
    memory->destroy(wfields[w].buf);
  }
  memory->sfree(wfields);
  for (int r = 0; r < nread; r++) {
    if (rfields[r].created) surf->remove_custom(rfields[r].custom);
    delete [] rfields[r].dataname;
    delete [] rfields[r].attrname;
    memory->destroy(rfields[r].buf);
  }
  memory->sfree(rfields);
  for (int q = 0; q < ninit; q++) delete [] inits[q].attrname;
  memory->sfree(inits);
}

/* ---------------------------------------------------------------------- */

int FixPrecice::setmask()
{
  int mask = 0;
  mask |= END_OF_STEP;
  return mask;
}

/* ----------------------------------------------------------------------
   first run only: register the mesh and initialize preCICE
   (blocks until the partner participant is up)
------------------------------------------------------------------------- */

void FixPrecice::init()
{
  // re-resolve compute/fix/custom sources every run

  for (int w = 0; w < nwrite; w++)
    for (int c = 0; c < wfields[w].ncomp; c++) check_source(wfields[w].src[c]);

  for (int r = 0; r < nread; r++) {
    rfields[r].custom = surf->find_custom(rfields[r].attrname);
    if (rfields[r].custom < 0)
      error->all(FLERR,"Fix precice read attribute no longer exists");
  }

  // computes with per-surf tallies only tally on steps some consumer asked for

  bigint nvalid = (update->ntimestep/nevery)*nevery + nevery;
  for (int w = 0; w < nwrite; w++)
    for (int c = 0; c < wfields[w].ncomp; c++)
      if (wfields[w].src[c].type == COMPUTE) wfields[w].src[c].compute->addstep(nvalid);

  if (!firstflag) return;
  firstflag = 0;

  build_mesh();

  // initial values of read attributes (owned values of the registered vertices)

  for (int q = 0; q < ninit; q++) {
    int idx = surf->find_custom(inits[q].attrname);
    if (idx < 0) error->all(FLERR,"Fix precice init attribute does not exist");
    if (surf->etype[idx] != DOUBLE || surf->esize[idx] != 0)
      error->all(FLERR,"Fix precice init attribute must be a floating-point vector");
    double *vec = surf->edvec[surf->ewhich[idx]];
    for (int k = 0; k < nvert; k++) vec[ivert[k]] = inits[q].value;
    surf->estatus[idx] = 0;
  }
  if (ninit) modify->custom_surf_changed();

  // data dimension check and per-field buffers

  for (int w = 0; w < nwrite; w++) {
    int pd = impl->p->getDataDimensions(meshname,wfields[w].dataname);
    if (pd != wfields[w].ncomp) {
      char msg[256];
      snprintf(msg,sizeof(msg),"Fix precice data %s has %d components in preCICE "
               "but %d sources were given",wfields[w].dataname,pd,wfields[w].ncomp);
      error->all(FLERR,msg);
    }
    memory->create(wfields[w].buf,(bigint) nvert*wfields[w].ncomp,"precice:wbuf");
  }
  for (int r = 0; r < nread; r++)
    memory->create(rfields[r].buf,(bigint) nvert*rfields[r].ncomp,"precice:rbuf");

  try {
    impl->p->setMeshVertices(meshname,
                             precice::span<const double>(coords,(size_t) nvert*dimension),
                             precice::span<precice::VertexID>(vertexids,(size_t) nvert));

    if (meshfile) {
      // debug dump: one line per vertex = vertexID surfID x y (z)
      // owned index i -> global surf index m (non-distributed) or mylines/mytris[i]
      char fname[256];
      snprintf(fname,sizeof(fname),"%s.%d",meshfile,comm->me);
      FILE *fp = fopen(fname,"w");
      if (!fp) error->one(FLERR,"Fix precice cannot open meshfile");
      fprintf(fp,"# rank %d nown %d nvert %d dimension %d\n",
              comm->me,surf->nown,nvert,dimension);
      for (int k = 0; k < nvert; k++) {
        fprintf(fp,"%d " SURFINT_FORMAT,vertexids[k],surfids[k]);
        for (int d = 0; d < dimension; d++) fprintf(fp," %.17g",coords[k*dimension+d]);
        fprintf(fp,"\n");
      }
      fclose(fp);
    }

    if (impl->p->requiresInitialData())
      error->all(FLERR,"Fix precice: initial data is required by the "
                 "configuration but writing is not implemented yet");

    impl->p->initialize();
  } catch (std::exception &e) {
    char msg[1024];
    snprintf(msg,sizeof(msg),"Fix precice: preCICE error: %s",e.what());
    error->one(FLERR,msg);
  }

  ongoing = impl->p->isCouplingOngoing() ? 1 : 0;

  // values for the first window: read at the end of the window (relative time = dt)
  // serial scheme with SPARTA second: initialize() has received the first
  // participant's first-window data (verified in T4/T5, see logs)

  if (ongoing && initread) read_fields(impl->p->getMaxTimeStepSize());
}

/* ----------------------------------------------------------------------
   one preCICE vertex per surf element I own that is in the group
   vertex position = element centroid: midpoint of a line, centroid of a tri
   owned layout = same as fix surf/temp, compute surf, fix ave/surf:
     non-distributed: owned index i <-> global surf index m = me + i*nprocs
     distributed:     owned index i <-> mylines[i] / mytris[i]
------------------------------------------------------------------------- */

void FixPrecice::build_mesh()
{
  int me = comm->me;
  int nprocs = comm->nprocs;
  int nsown = surf->nown;
  int distributed = surf->distributed;

  Surf::Line *lines;
  Surf::Tri *tris;
  if (distributed) {
    lines = surf->mylines;
    tris = surf->mytris;
  } else {
    lines = surf->lines;
    tris = surf->tris;
  }

  // preCICE mesh dimension must match the simulation dimension

  int pdim = impl->p->getMeshDimensions(meshname);
  if (pdim != dimension)
    error->all(FLERR,"Fix precice mesh dimension does not match "
               "the simulation dimension");

  memory->destroy(ivert);
  memory->destroy(vertexids);
  memory->destroy(coords);
  memory->create(ivert,nsown,"precice:ivert");
  memory->create(vertexids,nsown,"precice:vertexids");
  memory->create(coords,(bigint) nsown*dimension,"precice:coords");
  memory->destroy(surfids);
  memory->create(surfids,nsown,"precice:surfids");

  nvert = 0;
  for (int i = 0; i < nsown; i++) {
    int m;
    if (distributed) m = i;
    else m = me + i*nprocs;

    if (dimension == 2) {
      if (!(lines[m].mask & groupbit)) continue;
      double *p1 = lines[m].p1;
      double *p2 = lines[m].p2;
      coords[nvert*2]   = 0.5*(p1[0]+p2[0]);
      coords[nvert*2+1] = 0.5*(p1[1]+p2[1]);
    } else {
      if (!(tris[m].mask & groupbit)) continue;
      double *p1 = tris[m].p1;
      double *p2 = tris[m].p2;
      double *p3 = tris[m].p3;
      coords[nvert*3]   = (p1[0]+p2[0]+p3[0])/3.0;
      coords[nvert*3+1] = (p1[1]+p2[1]+p3[1])/3.0;
      coords[nvert*3+2] = (p1[2]+p2[2]+p3[2])/3.0;
    }
    ivert[nvert] = i;
    if (dimension == 2) surfids[nvert] = lines[m].id;
    else surfids[nvert] = tris[m].id;
    nvert++;
  }

  bigint nvert_all;
  bigint nvert_me = nvert;
  MPI_Allreduce(&nvert_me,&nvert_all,1,MPI_SPARTA_BIGINT,MPI_SUM,world);
  if (nvert_all == 0)
    error->all(FLERR,"Fix precice group contains no surf elements");

  if (me == 0) {
    if (screen) fprintf(screen,"Fix precice: registered " BIGINT_FORMAT
                        " vertices on mesh %s (%d-d)\n",nvert_all,meshname,dimension);
    if (logfile) fprintf(logfile,"Fix precice: registered " BIGINT_FORMAT
                         " vertices on mesh %s (%d-d)\n",nvert_all,meshname,dimension);
  }
}

/* ----------------------------------------------------------------------
   once every Nevery steps: complete one preCICE time window
   Phase 3: nothing is written or read
   when preCICE reports the coupling has ended: finalize and stop the run
   (timer->force_timeout(), the mechanism fix halt uses)
------------------------------------------------------------------------- */

void FixPrecice::end_of_step()
{
  if (!ongoing) return;

  check_ownership();
  write_fields();

  try {
    // implicit coupling, re-sample policy (plan D2): the "checkpoint" is the
    // step counter only; a repeated window is simply the next Nevery steps
    // with the newly received boundary values, no particle rollback

    if (impl->p->requiresWritingCheckpoint()) ckpt_step = update->ntimestep;

    double dt = impl->p->getMaxTimeStepSize();
    for (int w = 0; w < nwrite; w++)
      impl->p->writeData(meshname,wfields[w].dataname,
                         precice::span<const precice::VertexID>(vertexids,(size_t) nvert),
                         precice::span<const double>(wfields[w].buf,(size_t) nvert*wfields[w].ncomp));
    impl->p->advance(dt);
    nadvance++;
    ongoing = impl->p->isCouplingOngoing() ? 1 : 0;

    int repeat = impl->p->requiresReadingCheckpoint() ? 1 : 0;
    if (repeat) niter++;
    else { nwindow++; niter = 0; }
    if (comm->me == 0) {
      const char *what = repeat ? "repeat (re-sample)" : "complete";
      if (screen) fprintf(screen,"Fix precice: step " BIGINT_FORMAT " window " BIGINT_FORMAT
                          " iteration %d %s\n",update->ntimestep,repeat ? nwindow+1 : nwindow,niter+1,what);
      if (logfile) fprintf(logfile,"Fix precice: step " BIGINT_FORMAT " window " BIGINT_FORMAT
                           " iteration %d %s\n",update->ntimestep,repeat ? nwindow+1 : nwindow,niter+1,what);
    }

    if (ongoing) read_fields(impl->p->getMaxTimeStepSize());
    if (!ongoing) {
      impl->p->finalize();
      if (comm->me == 0) {
        if (screen) fprintf(screen,"Fix precice: coupling finished at step "
                            BIGINT_FORMAT ", stopping run\n",update->ntimestep);
        if (logfile) fprintf(logfile,"Fix precice: coupling finished at step "
                             BIGINT_FORMAT ", stopping run\n",update->ntimestep);
      }
      timer->force_timeout();
    }
  } catch (std::exception &e) {
    char msg[1024];
    snprintf(msg,sizeof(msg),"Fix precice: preCICE error: %s",e.what());
    error->one(FLERR,msg);
  }
}

/* ---------------------------------------------------------------------- */

double FixPrecice::compute_scalar()
{
  return (double) ongoing;
}

/* ----------------------------------------------------------------------
   parse one source spec: c_ID, c_ID[N], f_ID, f_ID[N], s_name, s_name[N]
------------------------------------------------------------------------- */

void FixPrecice::parse_source(char *str, Source &s)
{
  if (strncmp(str,"c_",2) == 0) s.type = COMPUTE;
  else if (strncmp(str,"f_",2) == 0) s.type = FIX;
  else if (strncmp(str,"s_",2) == 0) s.type = CUSTOM;
  else error->all(FLERR,"Invalid source in fix precice write");

  int n = strlen(str);
  s.id = new char[n];
  strcpy(s.id,&str[2]);
  char *ptr = strchr(s.id,'[');
  if (ptr) {
    if (s.id[strlen(s.id)-1] != ']')
      error->all(FLERR,"Invalid source in fix precice write");
    s.index = atoi(ptr+1);
    if (s.index <= 0) error->all(FLERR,"Invalid source in fix precice write");
    *ptr = '\0';
  } else s.index = 0;
  s.compute = NULL;
  s.fix = NULL;
  s.custom = -1;
}

/* ----------------------------------------------------------------------
   resolve a source and check it provides per-surf data of the right shape
   same checks as fix surf/temp
------------------------------------------------------------------------- */

void FixPrecice::check_source(Source &s)
{
  if (s.type == COMPUTE) {
    int ic = modify->find_compute(s.id);
    if (ic < 0) error->all(FLERR,"Could not find fix precice compute ID");
    s.compute = modify->compute[ic];
    if (s.compute->per_surf_flag == 0)
      error->all(FLERR,"Fix precice compute does not compute per-surf info");
    if (s.index == 0 && s.compute->size_per_surf_cols > 0)
      error->all(FLERR,"Fix precice compute does not compute per-surf vector");
    if (s.index > 0 && s.compute->size_per_surf_cols == 0)
      error->all(FLERR,"Fix precice compute does not compute per-surf array");
    if (s.index > 0 && s.index > s.compute->size_per_surf_cols)
      error->all(FLERR,"Fix precice compute array is accessed out-of-range");

  } else if (s.type == FIX) {
    int ifx = modify->find_fix(s.id);
    if (ifx < 0) error->all(FLERR,"Could not find fix precice fix ID");
    s.fix = modify->fix[ifx];
    if (s.fix->per_surf_flag == 0)
      error->all(FLERR,"Fix precice fix does not compute per-surf info");
    if (s.index == 0 && s.fix->size_per_surf_cols > 0)
      error->all(FLERR,"Fix precice fix does not compute per-surf vector");
    if (s.index > 0 && s.fix->size_per_surf_cols == 0)
      error->all(FLERR,"Fix precice fix does not compute per-surf array");
    if (s.index > 0 && s.index > s.fix->size_per_surf_cols)
      error->all(FLERR,"Fix precice fix array is accessed out-of-range");
    if (nevery % s.fix->per_surf_freq)
      error->all(FLERR,"Fix precice source fix not computed at compatible times");
    // the source fix must run before this fix within a step
    int me = modify->find_fix(id);
    if (ifx > me)
      error->all(FLERR,"Fix precice source fix must be defined before fix precice");

  } else if (s.type == CUSTOM) {
    s.custom = surf->find_custom(s.id);
    if (s.custom < 0) error->all(FLERR,"Could not find fix precice custom attribute");
    if (surf->etype[s.custom] != DOUBLE)
      error->all(FLERR,"Fix precice custom attribute is not floating point");
    if (s.index == 0 && surf->esize[s.custom] > 0)
      error->all(FLERR,"Fix precice custom attribute is not a vector");
    if (s.index > 0 && surf->esize[s.custom] == 0)
      error->all(FLERR,"Fix precice custom attribute is not an array");
    if (s.index > 0 && s.index > surf->esize[s.custom])
      error->all(FLERR,"Fix precice custom attribute array is accessed out-of-range");
  }
}

/* ----------------------------------------------------------------------
   copy one source into buf with stride, for the nvert registered vertices
   owned index of vertex k is ivert[k]; per-surf data of computes/fixes/
   custom attributes is in the owned layout (plan §1.3)
------------------------------------------------------------------------- */

void FixPrecice::fetch_source(Source &s, double *buf, int stride)
{
  double *vec = NULL;
  double **arr = NULL;

  if (s.type == COMPUTE) {
    s.compute->post_process_surf();
    if (s.index == 0) vec = s.compute->vector_surf;
    else arr = s.compute->array_surf;
  } else if (s.type == FIX) {
    if (s.index == 0) vec = s.fix->vector_surf;
    else arr = s.fix->array_surf;
  } else {
    if (s.index == 0) vec = surf->edvec[surf->ewhich[s.custom]];
    else arr = surf->edarray[surf->ewhich[s.custom]];
  }

  if (s.index == 0)
    for (int k = 0; k < nvert; k++) buf[k*stride] = vec[ivert[k]];
  else {
    int icol = s.index - 1;
    for (int k = 0; k < nvert; k++) buf[k*stride] = arr[ivert[k]][icol];
  }
}

/* ----------------------------------------------------------------------
   fill every write field's buffer from its sources
   computes: clear invocation flags first, schedule the next tally step after
------------------------------------------------------------------------- */

void FixPrecice::write_fields()
{
  if (nwrite == 0) return;

  modify->clearstep_compute();

  for (int w = 0; w < nwrite; w++) {
    WriteField &wf = wfields[w];
    for (int c = 0; c < wf.ncomp; c++)
      fetch_source(wf.src[c],&wf.buf[c],wf.ncomp);
  }

  bigint nvalid = update->ntimestep + nevery;
  for (int w = 0; w < nwrite; w++)
    for (int c = 0; c < wfields[w].ncomp; c++)
      if (wfields[w].src[c].type == COMPUTE) wfields[w].src[c].compute->addstep(nvalid);
}

/* ----------------------------------------------------------------------
   read every read field from preCICE at relative time rtime within the
   current window and store it in the owned custom attribute values of the
   registered vertices; flag the attribute as changed (spread next step) and
   notify fixes that depend on custom per-surf data (e.g. fix emit/surf)
   same mechanism as fix surf/temp and the custom/fix custom file path
------------------------------------------------------------------------- */

void FixPrecice::read_fields(double rtime)
{
  if (nread == 0) return;

  for (int r = 0; r < nread; r++) {
    ReadField &rf = rfields[r];
    impl->p->readData(meshname,rf.dataname,
                      precice::span<const precice::VertexID>(vertexids,(size_t) nvert),
                      rtime,
                      precice::span<double>(rf.buf,(size_t) nvert*rf.ncomp));

    if (rf.minflag) {
      int bad = 0;
      for (int k = 0; k < nvert*rf.ncomp; k++)
        if (rf.buf[k] < rf.minvalue) bad = 1;
      int badany;
      MPI_Allreduce(&bad,&badany,1,MPI_INT,MPI_MAX,world);
      if (badany) {
        char msg[256];
        snprintf(msg,sizeof(msg),"Fix precice received a value of %s below %g",
                 rf.dataname,rf.minvalue);
        error->all(FLERR,msg);
      }
    }

    if (rf.ncomp == 1) {
      double *vec = surf->edvec[surf->ewhich[rf.custom]];
      for (int k = 0; k < nvert; k++) vec[ivert[k]] = rf.buf[k];
    } else {
      double **arr = surf->edarray[surf->ewhich[rf.custom]];
      for (int k = 0; k < nvert; k++)
        for (int c = 0; c < rf.ncomp; c++) arr[ivert[k]][c] = rf.buf[k*rf.ncomp+c];
    }
    surf->estatus[rf.custom] = 0;
  }

  modify->custom_surf_changed();
}

/* ----------------------------------------------------------------------
   surf ID currently behind registered vertex k, from the live owned layout
------------------------------------------------------------------------- */

surfint FixPrecice::vertex_surf_id(int k)
{
  int i = ivert[k];
  if (surf->distributed) {
    if (dimension == 2) return surf->mylines[i].id;
    return surf->mytris[i].id;
  }
  int m = comm->me + i*comm->nprocs;
  if (dimension == 2) return surf->lines[m].id;
  return surf->tris[m].id;
}

/* ----------------------------------------------------------------------
   the preCICE mesh is static: every registered vertex must still map to the
   same surf element, on the same rank, at every exchange.  This guards the
   assumption that owned-surf layout does not change with load balancing,
   grid adaptation or surf commands.  Cost: nvert integer compares per window.
   SPARTA_PRECICE_SELFTEST (test builds only) corrupts one stored ID on
   rank 0 at the first window so that the check is shown to trip.
------------------------------------------------------------------------- */

void FixPrecice::check_ownership()
{
#ifdef SPARTA_PRECICE_SELFTEST
  static int selftest_done = 0;
  if (!selftest_done && comm->me == 0 && nvert > 0) {
    surfids[0] += 1;
    selftest_done = 1;
  }
#endif

  int bad = 0;
  if (surf->nown < nvert) bad = 1;
  else
    for (int k = 0; k < nvert; k++)
      if (vertex_surf_id(k) != surfids[k]) { bad = 1; break; }

  int badany;
  MPI_Allreduce(&bad,&badany,1,MPI_INT,MPI_MAX,world);
  if (badany)
    error->all(FLERR,"Fix precice: owned surf elements changed since the "
               "preCICE mesh was registered (ownership check failed)");
}

/* ----------------------------------------------------------------------
   global vector: [ongoing, completed windows, iteration in current window,
                   total advance() calls (= sampling blocks run)]
------------------------------------------------------------------------- */

double FixPrecice::compute_vector(int i)
{
  if (i == 0) return (double) ongoing;
  if (i == 1) return (double) nwindow;
  if (i == 2) return (double) niter;
  return (double) nadvance;
}
