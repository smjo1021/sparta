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
   PRECICE package: fix precice = couple per-surf data to another code
   through the preCICE library (https://precice.org), preCICE >= 3.
   This header is included by modify.cpp (via style_fix.h), which is
   compiled with the core C++ standard, so it must not include any
   preCICE header; the preCICE objects live behind the Impl pointer.
------------------------------------------------------------------------- */

#ifdef FIX_CLASS

FixStyle(precice,FixPrecice)

#else

#ifndef SPARTA_FIX_PRECICE_H
#define SPARTA_FIX_PRECICE_H

#include "fix.h"

namespace SPARTA_NS {

class FixPrecice : public Fix {
 public:
  FixPrecice(class SPARTA *, int, char **);
  virtual ~FixPrecice();
  int setmask();
  void init();
  void end_of_step();
  double compute_scalar();
  double compute_vector(int);

 private:
  int groupbit;
  char *configfile;        // preCICE configuration XML
  char *participant;       // this participant's name in the XML
  char *meshname;          // mesh this fix provides to preCICE

  int ongoing;             // 1 while preCICE reports the coupling is ongoing
  int initread;            // 1 = read the read-fields right after initialize()
  int dtmode;              // WINDOW: advance by the full preCICE window
  bigint nwindow;          // completed time windows
  int niter;               // iteration within the current window (implicit)
  bigint nadvance;         // total advance() calls = SPARTA sampling blocks run
  bigint ckpt_step;        // SPARTA step at the last checkpoint request

  struct InitValue { char *attrname; double value; };
  int ninit;
  InitValue *inits;
  int firstflag;           // 1 until the mesh is registered and preCICE initialized
  int dimension;           // 2 or 3, must equal the preCICE mesh dimension
  char *meshfile;          // optional prefix for a per-rank mesh dump (debug)

  int nvert;               // # of owned surf elements in group = preCICE vertices
  int *ivert;              // owned index i (0..nown-1) of each vertex
  int *vertexids;          // preCICE vertex IDs, one per registered vertex
  double *coords;          // centroids, nvert*dimension
  surfint *surfids;        // surf ID behind each vertex at registration (ownership check)

  surfint vertex_surf_id(int);
  void check_ownership();

  void build_mesh();

  // write fields: SPARTA per-surf quantities sent to preCICE
  // each field has ncomp components (1 = scalar, dimension = vector),
  // each component comes from a compute (c_), fix (f_) or custom attribute (s_)

  struct Source {
    int type;              // COMPUTE, FIX, CUSTOM
    char *id;              // ID of compute/fix or name of custom attribute
    int index;             // 0 = per-surf vector, N = column N of per-surf array
    class Compute *compute;
    class Fix *fix;
    int custom;            // index of custom attribute
  };
  struct WriteField {
    char *dataname;        // preCICE data name
    int ncomp;
    Source *src;           // ncomp sources
    double *buf;           // nvert*ncomp values, vertex-major
  };
  int nwrite;
  WriteField *wfields;

  void parse_source(char *, Source &);
  void check_source(Source &);
  void fetch_source(Source &, double *, int);
  void write_fields();

  // read fields: preCICE data received into custom per-surf attributes

  struct ReadField {
    char *dataname;        // preCICE data name
    char *attrname;        // custom per-surf attribute name
    int ncomp;             // preCICE data dimension (1 = scalar)
    int custom;            // custom attribute index
    int created;           // 1 if this fix created the attribute
    double minvalue;       // abort if any received value is below (readmin keyword)
    int minflag;
    double *buf;           // nvert*ncomp
  };
  int nread;
  ReadField *rfields;

  void read_fields(double);

  struct Impl;             // defined only in fix_precice.cpp (holds precice::Participant)
  Impl *impl;
};

}

#endif
#endif

/* ERROR/WARNING messages:

E: Illegal fix precice command

Self-explanatory.  Check the input script syntax and compare to the
documentation for the command.

E: Cannot use fix precice with no surfs defined

The fix couples per-surf data; define explicit surfs first (read_surf).

E: Cannot use fix precice with implicit surfs

Only explicit surfs are supported.

E: Fix precice group ID does not exist

Self-explanatory.

E: Fix precice keyword ... is not implemented yet

The keyword is reserved for a later phase of the adapter.

*/
