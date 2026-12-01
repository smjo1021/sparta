SPARTA (27 Aug 2026)
Running on 4 MPI task(s)
Created orthogonal box = (0 0 -0.5) to (10 10 0.5)
WARNING: Could not acquire nearby ghost cells b/c grid partition is not clumped (/Users/ay807100/Documents/Codebase/sparta_new/sparta/src/grid.cpp:486)
Created 100 child grid cells
  CPU time = 0.000165 secs
  create/ghost percent = 92.1212 7.87879
Balance grid migrated 74 cells
  CPU time = 0.000155 secs
  reassign/sort/migrate/ghost percent = 72.2581 2.58065 10.9677 14.1935
Reading surface file ...
  50 lines
  2 8 xlo xhi
  2.00592 7.99408 ylo yhi
  0 0 zlo zhi
  0.376743 min line length
  24 0 = cells overlapping surfs, overlap cells with unmarked corner pts
  60 16 24 = cells outside/inside/overlapping surfs
  24 = surf cells with 1,2,etc splits
  71.8000224480208 71.8000224480208 = cell-wise and global flow volume
  CPU time = 0.000337 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 63.5015 12.1662 0.296736 18.9911 5.04451 5.63798 0
  surf2grid time = 6.4e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 18.75 18.75 4.6875 14.0625 9.375 23.4375
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 0 0 0
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.000286102 0.000274658 0.000297546
  total     (ave,min,max) = 1.51923 1.51922 1.51924
Step CPU Np Natt Ncoll Nscoll Nscheck 
       0            0        0        0        0        0        0 
     100      0.00298     5691        0        0        0     9646 
     200     0.006545    10903        0        0        1    11044 
     300     0.010937    15084        0        0        1    11538 
Loop time of 0.010942 on 4 procs for 300 steps with 15084 particles
Performance: 27417.291 timesteps/s, 413.562 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.004895   | 0.0053872  | 0.005762   |   0.4 | 49.23
Coll    | 0.000634   | 0.000649   | 0.000656   |   0.0 |  5.93
Sort    | 0.00051    | 0.000523   | 0.00054    |   0.0 |  4.78
Comm    | 0.000842   | 0.00086175 | 0.000882   |   0.0 |  7.88
Modify  | 0.002357   | 0.0025463  | 0.002678   |   0.2 | 23.27
Output  | 7.5e-05    | 7.75e-05   | 8.5e-05    |   0.0 |  0.71
MPI Sync| 0.000446   | 0.0008665  | 0.001322   |   0.0 |  7.92
Other   |            | 3.075e-05  |            |       |  0.28

Particle moves    = 2434759 (2.43M)
Cells touched     = 2473941 (2.47M)
Particle comms    = 5445 (5.45K)
Boundary collides = 1732 (1.73K)
Boundary exits    = 1898 (1.9K)
SurfColl checks   = 2784226 (2.78M)
SurfColl occurs   = 96 (0.096K)
Surf reactions    = 0 (0K)
Collide attempts  = 0 (0K)
Collide occurs    = 0 (0K)
Gas reactions     = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 5.56287e+07
Particle-moves/step: 8115.86
Cell-touches/particle/step: 1.01609
Particle comm iterations/step: 1.96
Particle fraction communicated: 0.00223636
Particle fraction colliding with boundary: 0.000711364
Particle fraction exiting boundary: 0.000779543
Surface-checks/particle/step: 1.14353
Surface-collisions/particle/step: 3.9429e-05
Surface-reactions/particle/step: 0
Collision-attempts/particle/step: 0
Collisions/particle/step: 0
Gas-reactions/particle/step: 0

Particles: 3771 ave 3912 max 3674 min
Histogram: 1 0 1 0 1 0 0 0 0 1
Cells:     25 ave 29 max 21 min
Histogram: 1 1 0 0 0 0 0 0 1 1
GhostCell: 17.25 ave 20 max 14 min
Histogram: 1 1 0 0 0 0 0 0 0 2
EmptyCell: 12 ave 13 max 11 min
Histogram: 1 0 0 0 0 2 0 0 0 1
Surfs:     50 ave 50 max 50 min
Histogram: 4 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
