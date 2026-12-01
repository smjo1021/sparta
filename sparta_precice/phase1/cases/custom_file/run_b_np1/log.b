SPARTA (27 Aug 2026)
Running on 1 MPI task(s)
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
Created 400 child grid cells
  CPU time = 0.000127 secs
  create/ghost percent = 73.2283 26.7717
balance_grid        rcb cell
Balance grid migrated 0 cells
  CPU time = 6.7e-05 secs
  reassign/sort/migrate/ghost percent = 56.7164 1.49254 17.9104 23.8806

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
  CPU time = 0.000312 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 56.0897 10.5769 0.961538 24.6795 7.69231 7.05128 0
  surf2grid time = 7.7e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 31.1688 10.3896 15.5844 5.19481 6.49351 20.7792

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
  modify    (ave,min,max) = 0.000762939 0.000762939 0.000762939
  total     (ave,min,max) = 1.51971 1.51971 1.51971
Step CPU Np Natt Ncoll Nscoll Nscheck 
       0            0        0        0        0        0        0 
     100     0.000163       22        0        0        0        0 
     200     0.000261       35        0        0        0        9 
     300     0.000377       40        0        0        0        5 
     400     0.000478       35        0        0        1        8 
     500      0.00059       36        0        0        0        8 
     600     0.000689       42        0        0        0        1 
     700     0.000797       47        0        0        0       15 
     800      0.00092       46        0        0        1       17 
     900     0.001036       53        0        0        0        8 
    1000     0.001355       37        0        0        0       12 
    1100     0.001487       52        0        0        0        8 
    1200     0.001603       54        0        0        1        4 
    1300     0.001733       47        0        0        0        2 
    1400      0.00184       47        0        0        0        9 
    1500     0.001973       50        0        0        0        8 
    1600     0.002078       41        0        0        0        7 
    1700     0.002191       51        0        0        0       10 
    1800     0.002332       47        0        0        0        9 
    1900     0.002439       41        0        0        1       29 
    2000     0.002767       43        0        0        0        6 
Loop time of 0.00277 on 1 procs for 2000 steps with 43 particles
Performance: 722021.661 timesteps/s, 31.047 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.000732   | 0.000732   | 0.000732   |   0.0 | 26.43
Coll    | 0.00039    | 0.00039    | 0.00039    |   0.0 | 14.08
Sort    | 0.00022    | 0.00022    | 0.00022    |   0.0 |  7.94
Comm    | 5.8e-05    | 5.8e-05    | 5.8e-05    |   0.0 |  2.09
Modify  | 0.001034   | 0.001034   | 0.001034   |   0.0 | 37.33
Output  | 0.000185   | 0.000185   | 0.000185   |   0.0 |  6.68
MPI Sync| 6.5e-05    | 6.5e-05    | 6.5e-05    |   0.0 |  2.35
Other   |            | 8.6e-05    |            |       |  3.10

Particle moves    = 83193 (83.2K)
Cells touched     = 94007 (94K)
Particle comms    = 0 (0K)
Boundary collides = 399 (0.399K)
Boundary exits    = 381 (0.381K)
SurfColl checks   = 17751 (17.8K)
SurfColl occurs   = 394 (0.394K)
Surf reactions    = 0 (0K)
Collide attempts  = 0 (0K)
Collide occurs    = 0 (0K)
Reactions         = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 3.00336e+07
Particle-moves/step: 41.5965
Cell-touches/particle/step: 1.12999
Particle comm iterations/step: 1
Particle fraction communicated: 0
Particle fraction colliding with boundary: 0.00479608
Particle fraction exiting boundary: 0.00457971
Surface-checks/particle/step: 0.213371
Surface-collisions/particle/step: 0.00473598
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0
Collisions/particle/step: 0
Reactions/particle/step: 0

Particles: 43 ave 43 max 43 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Cells:      400 ave 400 max 400 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Surfs:    50 ave 50 max 50 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
