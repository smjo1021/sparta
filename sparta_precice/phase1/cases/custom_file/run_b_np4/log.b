SPARTA (27 Aug 2026)
Running on 4 MPI task(s)
################################################################################
# 2d flow around a circle
#
# Note:
#  - The "comm/sort” option to the “global” command is used to match MPI runs.
#  - The “twopass” option is used to match Kokkos runs.
# The "comm/sort" and "twopass" options should not be used for production runs.
################################################################################

seed	    	    12345
dimension   	    2
global              gridcut 0.0 comm/sort yes

boundary	    o r p

create_box  	    0 10 0 10 -0.5 0.5
Created orthogonal box = (0 0 -0.5) to (10 10 0.5)
create_grid 	    20 20 1
WARNING: Could not acquire nearby ghost cells b/c grid partition is not clumped (/Users/ay807100/Documents/Codebase/sparta_new/sparta/src/grid.cpp:486)
Created 400 child grid cells
  CPU time = 0.000237 secs
  create/ghost percent = 91.5612 8.43882
balance_grid        rcb cell
Balance grid migrated 280 cells
  CPU time = 0.000154 secs
  reassign/sort/migrate/ghost percent = 64.2857 2.5974 14.9351 18.1818

global		    nrho 1.0 fnum 1.0

species		    air.species N O
mixture		    air N O vstream 100.0 0 0

read_surf           data.circle
  50 lines
  2 8 xlo xhi
  2.00592 7.99408 ylo yhi
  0 0 zlo zhi
  0.376743 min line length
  48 0 = cells overlapping surfs, overlap cells with unmarked corner pts
  264 88 48 = cells outside/inside/overlapping surfs
  48 = surf cells with 1,2,etc splits
  71.8 71.8 = cell-wise and global flow volume
  CPU time = 0.00029 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 53.4483 14.8276 0.344828 24.8276 6.55172 6.89655 0.344828
  surf2grid time = 7.2e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 23.6111 22.2222 8.33333 8.33333 8.33333 15.2778

custom              surf create tsurf float 0 file file.custom.0 1 tsurf
Reading custom file file.custom.0 ...
Custom surf attributes set = 50

surf_collide	    1 diffuse s_tsurf 0.0
surf_modify         all collide 1

collide             vss air air.vss

fix		    in emit/face air xlo twopass # subsonic 0.1 NULL

timestep 	    0.0001

#dump                2 image all 50 image.*.ppm type type pdiam 0.1 #                    surf proc 0.01 size 512 512 zoom 1.75 #                    gline yes 0.005
#dump_modify	    2 pad 4

#dump                1 surf all 500 tmp.custom id type s_tsurf

stats		    100
stats_style	    step cpu np nattempt ncoll nscoll nscheck

fix                 cust custom 1000 surf file file.custom.* 1 tsurf
compute             q surf all all etot press
fix                 qa ave/surf all 1 250 250 c_q[*] ave one
dump                ds surf all 250 dump.surf.txt id s_tsurf f_qa[*]
run                 2000
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 0 0 0
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.000190735 0.000183105 0.000198364
  total     (ave,min,max) = 1.51913 1.51913 1.51914
Step CPU Np Natt Ncoll Nscoll Nscheck 
       0            0        0        0        0        0        0 
     100     0.000494       26        0        0        0        0 
     200     0.000686       31        0        0        0        6 
     300     0.000912       40        0        0        1       16 
     400     0.001105       36        0        0        0        7 
     500      0.00131       40        0        0        0        7 
     600     0.001523       42        0        0        0       11 
     700     0.001742       43        0        0        0        3 
     800     0.002069       33        0        0        0        4 
     900     0.002477       29        0        0        0        1 
    1000     0.003067       34        0        0        0       12 
    1100     0.003488       46        0        0        0        9 
    1200     0.003979       41        0        0        1        6 
    1300     0.004257       42        0        0        1       11 
    1400     0.004509       30        0        0        0        7 
    1500     0.004803       40        0        0        0        4 
    1600     0.005061       45        0        0        0        4 
    1700     0.005266       41        0        0        0        9 
    1800     0.005498       45        0        0        0        6 
    1900     0.005701       40        0        0        0        4 
    2000     0.006123       31        0        0        0        9 
Loop time of 0.006128 on 4 procs for 2000 steps with 31 particles
Performance: 326370.757 timesteps/s, 10.117 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.000172   | 0.00027375 | 0.000384   |   0.0 |  4.47
Coll    | 0.000101   | 0.00011575 | 0.00013    |   0.0 |  1.89
Sort    | 7.5e-05    | 8.575e-05  | 9.5e-05    |   0.0 |  1.40
Comm    | 0.003064   | 0.0031565  | 0.003231   |   0.1 | 51.51
Modify  | 0.000569   | 0.000719   | 0.000879   |   0.0 | 11.73
Output  | 0.000177   | 0.000204   | 0.000279   |   0.0 |  3.33
MPI Sync| 0.001203   | 0.001512   | 0.001843   |   0.8 | 24.67
Other   |            | 6.125e-05  |            |       |  1.00

Particle moves    = 74836 (74.8K)
Cells touched     = 84659 (84.7K)
Particle comms    = 293 (0.293K)
Boundary collides = 349 (0.349K)
Boundary exits    = 370 (0.37K)
SurfColl checks   = 14373 (14.4K)
SurfColl occurs   = 358 (0.358K)
Surf reactions    = 0 (0K)
Collide attempts  = 0 (0K)
Collide occurs    = 0 (0K)
Reactions         = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 3.05304e+06
Particle-moves/step: 37.418
Cell-touches/particle/step: 1.13126
Particle comm iterations/step: 1.1345
Particle fraction communicated: 0.00391523
Particle fraction colliding with boundary: 0.00466353
Particle fraction exiting boundary: 0.00494414
Surface-checks/particle/step: 0.19206
Surface-collisions/particle/step: 0.00478379
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0
Collisions/particle/step: 0
Reactions/particle/step: 0

Particles: 7.75 ave 12 max 3 min
Histogram: 1 1 0 0 0 0 0 0 0 2
Cells:      100 ave 100 max 100 min
Histogram: 4 0 0 0 0 0 0 0 0 0
GhostCell: 21 ave 21 max 21 min
Histogram: 4 0 0 0 0 0 0 0 0 0
EmptyCell: 21 ave 21 max 21 min
Histogram: 4 0 0 0 0 0 0 0 0 0
Surfs:    50 ave 50 max 50 min
Histogram: 4 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
