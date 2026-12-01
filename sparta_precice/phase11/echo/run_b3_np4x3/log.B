SPARTA (27 Aug 2026)
Running on 3 MPI task(s)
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
  CPU time = 0.000151 secs
  create/ghost percent = 63.5762 36.4238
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
  CPU time = 0.000224 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 25.4464 25.4464 0.892857 40.1786 8.03571 16.0714 0
  surf2grid time = 9e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 28.8889 12.2222 10 13.3333 6.66667 21.1111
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
  CPU time = 0.000512 secs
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
  modify    (ave,min,max) = 0.000127157 0.00012207 0.0001297
  total     (ave,min,max) = 3.08157 3.08157 3.08157
Step CPU Np Natt Ncoll Nscoll 
       0            0    18416        0        0        0 
Fix precice: step 250 window 1 iteration 1 complete
     250      0.01668    18067      116       82       16 
Fix precice: step 500 window 2 iteration 1 complete
     500     0.039461    18569      199      135       22 
Fix precice: step 750 window 3 iteration 1 complete
     750      0.06471    20498      254      178       14 
Fix precice: step 1000 window 4 iteration 1 complete
Fix precice: coupling finished at step 1000, stopping run
    1000     0.094562    22078       82       72       16 
Loop time of 0.0945787 on 3 procs for 1000 steps with 22078 particles
Performance: 10573.209 timesteps/s, 233.435 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.017673   | 0.034038   | 0.060735   |  10.3 | 35.99
Coll    | 0.00644    | 0.010856   | 0.018536   |   5.2 | 11.48
Sort    | 0.003986   | 0.0055043  | 0.008309   |   2.7 |  5.82
Comm    | 0.002328   | 0.0026337  | 0.002803   |   0.4 |  2.78
Modify  | 0.001191   | 0.0017997  | 0.002973   |   2.0 |  1.90
Output  | 0.000269   | 0.00030367 | 0.000347   |   0.0 |  0.32
MPI Sync| 0.00088    | 0.039383   | 0.062588   |  13.8 | 41.64
Other   |            | 6.067e-05  |            |       |  0.06

Particle moves    = 19313790 (19.3M)
Cells touched     = 19890250 (19.9M)
Particle comms    = 30357 (30.4K)
Boundary collides = 2137 (2.14K)
Boundary exits    = 18644 (18.6K)
SurfColl checks   = 5945595 (5.95M)
SurfColl occurs   = 14681 (14.7K)
Surf reactions    = 0 (0K)
Collide attempts  = 186722 (0.187M)
Collide occurs    = 122443 (0.122M)
Reactions         = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 6.80696e+07
Particle-moves/step: 19313.8
Cell-touches/particle/step: 1.02985
Particle comm iterations/step: 1
Particle fraction communicated: 0.00157178
Particle fraction colliding with boundary: 0.000110646
Particle fraction exiting boundary: 0.000965321
Surface-checks/particle/step: 0.307842
Surface-collisions/particle/step: 0.00076013
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0.00966781
Collisions/particle/step: 0.00633967
Reactions/particle/step: 0

Particles: 7359.33 ave 11989 max 3618 min
Histogram: 1 0 0 1 0 0 0 0 0 1
Cells:      150 ave 150 max 150 min
Histogram: 3 0 0 0 0 0 0 0 0 0
GhostCell: 20 ave 30 max 15 min
Histogram: 2 0 0 0 0 0 0 0 0 1
EmptyCell: 0 ave 0 max 0 min
Histogram: 3 0 0 0 0 0 0 0 0 0
Surfs:    50 ave 50 max 50 min
Histogram: 3 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 3 0 0 0 0 0 0 0 0 0
