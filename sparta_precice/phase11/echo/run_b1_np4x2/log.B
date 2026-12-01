SPARTA (27 Aug 2026)
Running on 2 MPI task(s)
# Phase 11 Test B: echo known patterns between two SPARTA participants (constant 300 K wall, 4 windows)
variable            who index A
variable            other index B
variable            surf index circle.surf
seed	    	    12345
dimension   	    2
global		    nrho 4.247e19 fnum 7e14 gridcut 0.01 comm/style all comm/sort yes
timestep            3.5e-7
boundary	    o ro p
create_box          -0.2 0.65 0.0 0.4 -0.5 0.5
Created orthogonal box = (-0.2 0 -0.5) to (0.65 0.4 0.5)
create_grid 	    30 15 1 block * * *
Created 450 child grid cells
  CPU time = 0.000196 secs
  create/ghost percent = 53.0612 46.9388
species             ar.species Ar
mixture             all vstream 2634.1 0 0 temp 200.0
collide             vss all ar.vss
collide_modify      vremax 1000 yes
read_surf	    ${surf} group 1
read_surf	    circle.surf group 1
  50 lines
  0 0.3048 xlo xhi
  0 0.1524 ylo yhi
  0 0 zlo zhi
  0.00957368 min line length
  21 0 = cells overlapping surfs, overlap cells with unmarked corner pts
  390 39 21 = cells outside/inside/overlapping surfs
  21 = surf cells with 1,2,etc splits
  0.303541 0.303541 = cell-wise and global flow volume
  CPU time = 0.000223 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 25.1121 21.5247 0.896861 44.3946 8.07175 15.2466 0.44843
  surf2grid time = 9.9e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 33.3333 12.1212 23.2323 5.05051 5.05051 15.1515
custom              surf create tag float 0 file file.tag${who} 1 tag
custom              surf create tag float 0 file file.tagB 1 tag
Reading custom file file.tagB ...
Custom surf attributes set = 50
custom              surf create cxy float 2 file file.cxy${who} 2 cxy[1] cxy[2]
custom              surf create cxy float 2 file file.cxyB 2 cxy[1] cxy[2]
Reading custom file file.cxyB ...
Custom surf attributes set = 100
compute             1 surf all all etot
fix                 1 ave/surf all 1 250 250 c_1[1] ave one
fix                 2 precice all 250 precice-config.xml SPARTA-${who} Mesh-${who} write Tag${who} s_tag write Cxy${who} vector s_cxy[1] s_cxy[2] write Flux${who} f_1 read Tag${other} s_tagin read Cxy${other} s_cxyin read Flux${other} s_fluxin initread no meshfile mesh${who}
fix                 2 precice all 250 precice-config.xml SPARTA-B Mesh-${who} write Tag${who} s_tag write Cxy${who} vector s_cxy[1] s_cxy[2] write Flux${who} f_1 read Tag${other} s_tagin read Cxy${other} s_cxyin read Flux${other} s_fluxin initread no meshfile mesh${who}
fix                 2 precice all 250 precice-config.xml SPARTA-B Mesh-B write Tag${who} s_tag write Cxy${who} vector s_cxy[1] s_cxy[2] write Flux${who} f_1 read Tag${other} s_tagin read Cxy${other} s_cxyin read Flux${other} s_fluxin initread no meshfile mesh${who}
fix                 2 precice all 250 precice-config.xml SPARTA-B Mesh-B write TagB s_tag write Cxy${who} vector s_cxy[1] s_cxy[2] write Flux${who} f_1 read Tag${other} s_tagin read Cxy${other} s_cxyin read Flux${other} s_fluxin initread no meshfile mesh${who}
fix                 2 precice all 250 precice-config.xml SPARTA-B Mesh-B write TagB s_tag write CxyB vector s_cxy[1] s_cxy[2] write Flux${who} f_1 read Tag${other} s_tagin read Cxy${other} s_cxyin read Flux${other} s_fluxin initread no meshfile mesh${who}
fix                 2 precice all 250 precice-config.xml SPARTA-B Mesh-B write TagB s_tag write CxyB vector s_cxy[1] s_cxy[2] write FluxB f_1 read Tag${other} s_tagin read Cxy${other} s_cxyin read Flux${other} s_fluxin initread no meshfile mesh${who}
fix                 2 precice all 250 precice-config.xml SPARTA-B Mesh-B write TagB s_tag write CxyB vector s_cxy[1] s_cxy[2] write FluxB f_1 read TagA s_tagin read Cxy${other} s_cxyin read Flux${other} s_fluxin initread no meshfile mesh${who}
fix                 2 precice all 250 precice-config.xml SPARTA-B Mesh-B write TagB s_tag write CxyB vector s_cxy[1] s_cxy[2] write FluxB f_1 read TagA s_tagin read CxyA s_cxyin read Flux${other} s_fluxin initread no meshfile mesh${who}
fix                 2 precice all 250 precice-config.xml SPARTA-B Mesh-B write TagB s_tag write CxyB vector s_cxy[1] s_cxy[2] write FluxB f_1 read TagA s_tagin read CxyA s_cxyin read FluxA s_fluxin initread no meshfile mesh${who}
fix                 2 precice all 250 precice-config.xml SPARTA-B Mesh-B write TagB s_tag write CxyB vector s_cxy[1] s_cxy[2] write FluxB f_1 read TagA s_tagin read CxyA s_cxyin read FluxA s_fluxin initread no meshfile meshB
Fix precice: participant SPARTA-B, mesh Mesh-B, preCICE 3.5.0;no-info [git failed to run];PRECICE_FEATURE_MPI_COMMUNICATION=Y;PRECICE_FEATURE_PETSC_MAPPING=Y;PRECICE_FEATURE_GINKGO_MAPPING=Y;PRECICE_FEATURE_PYTHON_ACTIONS=Y;PRECICE_BINDINGS_C=Y;PRECICE_BINDINGS_FORTRAN=Y;CXX=AppleClang;CXXFLAGS= -O3 -DNDEBUG;LDFLAGS=
surf_collide        1 diffuse 300.0 1.0
surf_modify         1 collide 1
fix                 in emit/face all xlo twopass
create_particles    all n 0 twopass
Created 18416 particles
  CPU time = 0.000575 secs
dump                ds surf all 250 dump.${who}.txt id s_tag s_cxy[1] s_cxy[2] f_1 s_tagin s_cxyin[1] s_cxyin[2] s_fluxin
dump                ds surf all 250 dump.B.txt id s_tag s_cxy[1] s_cxy[2] f_1 s_tagin s_cxyin[1] s_cxyin[2] s_fluxin
dump_modify         ds format float %.17g
stats_style         step cpu np nattempt ncoll nscoll
stats               250
run                 100000
Fix precice: registered 50 vertices on mesh Mesh-B (2-d)
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 1.5625 1.5625 1.5625
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.000190735 0.000190735 0.000190735
  total     (ave,min,max) = 3.08163 3.08163 3.08163
Step CPU Np Natt Ncoll Nscoll 
       0            0    18416        0        0        0 
Fix precice: step 250 window 1 iteration 1 complete
     250     0.021552    18071      121       91       17 
Fix precice: step 500 window 2 iteration 1 complete
     500     0.050744    18599      193      115       24 
Fix precice: step 750 window 3 iteration 1 complete
     750     0.085869    20430      261      181       21 
Fix precice: step 1000 window 4 iteration 1 complete
Fix precice: coupling finished at step 1000, stopping run
    1000     0.125764    22008       79       66       17 
Loop time of 0.125774 on 2 procs for 1000 steps with 22008 particles
Performance: 7950.769 timesteps/s, 174.981 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.027987   | 0.054277   | 0.080568   |  11.3 | 43.15
Coll    | 0.010047   | 0.017824   | 0.0256     |   5.8 | 14.17
Sort    | 0.006545   | 0.009307   | 0.012069   |   2.9 |  7.40
Comm    | 0.002068   | 0.002354   | 0.00264    |   0.6 |  1.87
Modify  | 0.001415   | 0.0024045  | 0.003394   |   2.0 |  1.91
Output  | 0.000379   | 0.00039    | 0.000401   |   0.0 |  0.31
MPI Sync| 0.000957   | 0.039105   | 0.077252   |  19.3 | 31.09
Other   |            | 0.000113   |            |       |  0.09

Particle moves    = 19287885 (19.3M)
Cells touched     = 19863046 (19.9M)
Particle comms    = 13807 (13.8K)
Boundary collides = 2099 (2.1K)
Boundary exits    = 18714 (18.7K)
SurfColl checks   = 5910712 (5.91M)
SurfColl occurs   = 14711 (14.7K)
Surf reactions    = 0 (0K)
Collide attempts  = 185644 (0.186M)
Collide occurs    = 122008 (0.122M)
Reactions         = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 7.66768e+07
Particle-moves/step: 19287.9
Cell-touches/particle/step: 1.02982
Particle comm iterations/step: 1
Particle fraction communicated: 0.000715838
Particle fraction colliding with boundary: 0.000108825
Particle fraction exiting boundary: 0.000970246
Surface-checks/particle/step: 0.306447
Surface-collisions/particle/step: 0.000762707
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0.0096249
Collisions/particle/step: 0.00632563
Reactions/particle/step: 0

Particles: 11004 ave 15987 max 6021 min
Histogram: 1 0 0 0 0 0 0 0 0 1
Cells:      225 ave 225 max 225 min
Histogram: 2 0 0 0 0 0 0 0 0 0
GhostCell: 15 ave 15 max 15 min
Histogram: 2 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 2 0 0 0 0 0 0 0 0 0
Surfs:    50 ave 50 max 50 min
Histogram: 2 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 2 0 0 0 0 0 0 0 0 0
