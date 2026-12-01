SPARTA (27 Aug 2026)
Running on 4 MPI task(s)
################################################################################
# 3d flow around a sphere
#
# Note:
#  - The "comm/sort” option to the “global” command is used to match MPI runs.
#  - The “twopass” option is used to match Kokkos runs.
# The "comm/sort" and "twopass" options should not be used for production runs.
################################################################################

seed	    	    12345
dimension   	    3

global              gridcut 0.1 comm/sort yes surfs explicit/distributed

boundary	    o r r

create_box  	    -2 2 -2 2 -2 2
Created orthogonal box = (-2 -2 -2) to (2 2 2)

create_grid         20 20 20
WARNING: Could not acquire nearby ghost cells b/c grid partition is not clumped (/Users/ay807100/Documents/Codebase/sparta_new/sparta/src/grid.cpp:486)
Created 8000 child grid cells
  CPU time = 0.000164 secs
  create/ghost percent = 85.9756 14.0244

balance_grid        rcb cell
Balance grid migrated 5600 cells
  CPU time = 0.000602 secs
  reassign/sort/migrate/ghost percent = 29.9003 0.830565 26.412 42.8571

global		    nrho 1.0 fnum 0.0005

species		    air.species N O
mixture		    air N O vstream 100.0 0 0

read_surf           data.sphere
  1200 triangles
  -1 1 xlo xhi
  -1 1 ylo yhi
  -1 1 zlo zhi
  0.100631 min triangle edge length
  0.00439601 min triangle area
  440 0 = cells overlapping surfs, overlap cells with unmarked corner pts
  7256 304 440 = cells outside/inside/overlapping surfs
  440 = surf cells with 1,2,etc splits
  59.8617 59.8617 = cell-wise and global flow volume
  CPU time = 0.002628 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 18.2268 6.65906 0.494673 42.8082 31.8113 3.1583 0
  surf2grid time = 0.001125 secs
  map/comm1/comm2/comm3/comm4/split percent = 16.2667 2.31111 4.97778 1.6 6.57778 65.6889
surf_collide	    1 diffuse 300.0 0.0
surf_modify         all collide 1

collide		    vss air air.vss

fix		    in emit/face air xlo twopass

timestep 	    0.0001

#compute             2 surf all all n press ke
#fix                 save ave/surf all 1 50 50 c_2[*] ave running
#region              slab block INF INF INF INF -0.1 0.1
#dump                2 image all 50 image.*.ppm type type pdiam 0.03 #		    view 70 120 size 512 512 axes yes 0.9 0.02 #                    gridz -0.8 proc gline yes 0.005 #                    surf f_save[2] 0.0
#dump_modify	    2 pad 4 region slab
#dump_modify         2 cmap surf min max cf 0.0 2 min orange max green

stats		    100
stats_style	    step cpu np nattempt ncoll nscoll nscheck
compute             q surf all all etot press
fix                 qa ave/surf all 1 250 250 c_q[*] ave one
dump                ds surf all 250 dump.surf.txt id f_qa[*]
run 		    1000
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 0 0 0
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.0946045 0.0944824 0.0947266
  modify    (ave,min,max) = 0.00457764 0.00457764 0.00457764
  total     (ave,min,max) = 1.61298 1.61285 1.6131
Step CPU Np Natt Ncoll Nscoll Nscheck 
       0            0        0        0        0        0        0 
     100     0.029479    51450        0        0      210    26250 
     200     0.072983    64437        0        0      247    32440 
     300     0.118924    68434        0        0      234    32019 
     400     0.165399    70487        0        0      267    34618 
     500     0.212292    71395        0        0      227    32693 
     600     0.259407    71978        0        0      245    33816 
     700      0.30693    72675        0        0      241    33353 
     800     0.354881    72957        0        0      235    34621 
     900     0.402294    72919        0        0      233    34269 
    1000     0.450497    73254        0        0      263    35667 
Loop time of 0.450505 on 4 procs for 1000 steps with 73254 particles
Performance: 2219.731 timesteps/s, 162.604 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.17369    | 0.25413    | 0.33652    |  15.9 | 56.41
Coll    | 0.027723   | 0.033107   | 0.038607   |   2.9 |  7.35
Sort    | 0.014708   | 0.01906    | 0.023751   |   3.1 |  4.23
Comm    | 0.010303   | 0.010757   | 0.011093   |   0.3 |  2.39
Modify  | 0.000942   | 0.018051   | 0.035229   |  12.7 |  4.01
Output  | 0.000589   | 0.000706   | 0.000777   |   0.0 |  0.16
MPI Sync| 0.003842   | 0.1142     | 0.22175    |  31.7 | 25.35
Other   |            | 0.0004967  |            |       |  0.11

Particle moves    = 66568782 (66.6M)
Cells touched     = 97796938 (97.8M)
Particle comms    = 963303 (0.963M)
Boundary collides = 1128402 (1.13M)
Boundary exits    = 601342 (0.601M)
SurfColl checks   = 31509513 (31.5M)
SurfColl occurs   = 231849 (0.232M)
Surf reactions    = 0 (0K)
Collide attempts  = 0 (0K)
Collide occurs    = 0 (0K)
Reactions         = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 3.69412e+07
Particle-moves/step: 66568.8
Cell-touches/particle/step: 1.46911
Particle comm iterations/step: 1
Particle fraction communicated: 0.0144708
Particle fraction colliding with boundary: 0.0169509
Particle fraction exiting boundary: 0.00903339
Surface-checks/particle/step: 0.473338
Surface-collisions/particle/step: 0.00348285
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0
Collisions/particle/step: 0
Reactions/particle/step: 0

Particles: 18313.5 ave 22683 max 13903 min
Histogram: 2 0 0 0 0 0 0 0 0 2
Cells:      2000 ave 2000 max 2000 min
Histogram: 4 0 0 0 0 0 0 0 0 0
GhostCell: 420 ave 420 max 420 min
Histogram: 4 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
Surfs:    383 ave 384 max 382 min
Histogram: 2 0 0 0 0 0 0 0 0 2
GhostSurf: 92 ave 92 max 92 min
Histogram: 4 0 0 0 0 0 0 0 0 0
