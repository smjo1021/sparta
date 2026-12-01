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
  CPU time = 0.000964 secs
  create/ghost percent = 10.166 89.834
species             ar.species Ar
mixture             all vstream 2634.1 0 0 temp 200.0
collide             vss all ar.vss
collide_modify      vremax 1000 yes
read_surf	    ${surf} group 1
read_surf	    circle100.surf group 1
  100 lines
  0 0.3048 xlo xhi
  0 0.152399 ylo yhi
  0 0 zlo zhi
  0.00309049 min line length
  21 0 = cells overlapping surfs, overlap cells with unmarked corner pts
  390 39 21 = cells outside/inside/overlapping surfs
  21 = surf cells with 1,2,etc splits
  0.303524 0.303524 = cell-wise and global flow volume
  CPU time = 0.000765 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 78.5621 8.10458 0.261438 10.4575 2.61438 4.05229 0
  surf2grid time = 8e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 25 10 13.75 11.25 7.5 26.25
custom              surf create tag float 0 file file.tag${who} 1 tag
custom              surf create tag float 0 file file.tagB 1 tag
Reading custom file file.tagB ...
Custom surf attributes set = 100
custom              surf create cxy float 2 file file.cxy${who} 2 cxy[1] cxy[2]
custom              surf create cxy float 2 file file.cxyB 2 cxy[1] cxy[2]
Reading custom file file.cxyB ...
Custom surf attributes set = 200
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
Created 18415 particles
  CPU time = 0.000647 secs
dump                ds surf all 250 dump.${who}.txt id s_tag s_cxy[1] s_cxy[2] f_1 s_tagin s_cxyin[1] s_cxyin[2] s_fluxin
dump                ds surf all 250 dump.B.txt id s_tag s_cxy[1] s_cxy[2] f_1 s_tagin s_cxyin[1] s_cxyin[2] s_fluxin
dump_modify         ds format float %.17g
stats_style         step cpu np nattempt ncoll nscoll
stats               250
run                 100000
Fix precice: registered 100 vertices on mesh Mesh-B (2-d)
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 1.5625 1.5625 1.5625
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.0102997 0.0102997 0.0102997
  modify    (ave,min,max) = 0.00038147 0.00038147 0.00038147
  total     (ave,min,max) = 3.08698 3.08698 3.08698
Step CPU Np Natt Ncoll Nscoll 
       0            0    18415        0        0        0 
Fix precice: step 250 window 1 iteration 1 complete
     250     0.021215    18059      124       83       16 
Fix precice: step 500 window 2 iteration 1 complete
     500     0.050819    18566      217      139       22 
Fix precice: step 750 window 3 iteration 1 complete
     750     0.084947    20414      261      169       13 
Fix precice: step 1000 window 4 iteration 1 complete
Fix precice: coupling finished at step 1000, stopping run
    1000     0.122642    22018       79       68       19 
Loop time of 0.122654 on 2 procs for 1000 steps with 22018 particles
Performance: 8153.016 timesteps/s, 179.513 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.024529   | 0.054282   | 0.084036   |  12.8 | 44.26
Coll    | 0.009074   | 0.015822   | 0.022571   |   5.4 | 12.90
Sort    | 0.005601   | 0.008265   | 0.010929   |   2.9 |  6.74
Comm    | 0.001141   | 0.001208   | 0.001275   |   0.2 |  0.98
Modify  | 0.001063   | 0.002011   | 0.002959   |   2.1 |  1.64
Output  | 0.000481   | 0.000547   | 0.000613   |   0.0 |  0.45
MPI Sync| 0.000292   | 0.040451   | 0.08061    |  20.0 | 32.98
Other   |            | 6.7e-05    |            |       |  0.05

Particle moves    = 19284730 (19.3M)
Cells touched     = 19859925 (19.9M)
Particle comms    = 13835 (13.8K)
Boundary collides = 2143 (2.14K)
Boundary exits    = 18703 (18.7K)
SurfColl checks   = 10208383 (10.2M)
SurfColl occurs   = 14783 (14.8K)
Surf reactions    = 0 (0K)
Collide attempts  = 187353 (0.187M)
Collide occurs    = 122920 (0.123M)
Reactions         = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 7.86144e+07
Particle-moves/step: 19284.7
Cell-touches/particle/step: 1.02983
Particle comm iterations/step: 1
Particle fraction communicated: 0.000717407
Particle fraction colliding with boundary: 0.000111124
Particle fraction exiting boundary: 0.000969835
Surface-checks/particle/step: 0.529351
Surface-collisions/particle/step: 0.000766565
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0.0097151
Collisions/particle/step: 0.00637395
Reactions/particle/step: 0

Particles: 11009 ave 15995 max 6023 min
Histogram: 1 0 0 0 0 0 0 0 0 1
Cells:      225 ave 225 max 225 min
Histogram: 2 0 0 0 0 0 0 0 0 0
GhostCell: 15 ave 15 max 15 min
Histogram: 2 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 2 0 0 0 0 0 0 0 0 0
Surfs:    100 ave 100 max 100 min
Histogram: 2 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 2 0 0 0 0 0 0 0 0 0
