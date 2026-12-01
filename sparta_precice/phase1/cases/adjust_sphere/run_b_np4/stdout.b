SPARTA (27 Aug 2026)
Running on 4 MPI task(s)
Created orthogonal box = (-0.2 0 0) to (0.65 0.4 0.4)
Created 6750 child grid cells
  CPU time = 0.000421 secs
  create/ghost percent = 39.4299 60.5701
Reading surface file ...
  300 triangles
  clipped to 300 tris
  0 0.3048 xlo xhi
  0 0.1524 ylo yhi
  0 0.1524 zlo zhi
  0.0153362 min triangle edge length
  0.000102101 min triangle area
  149 0 = cells overlapping surfs, overlap cells with unmarked corner pts
  40 tiny edges removed
  6481 120 149 = cells outside/inside/overlapping surfs
  149 = surf cells with 1,2,etc splits
  0.13233726707057 0.132337267070571 = cell-wise and global flow volume
  CPU time = 0.001771 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 25.0141 6.94523 0.621118 46.0192 21.4003 4.91248 0.0564653
  surf2grid time = 0.000815 secs
  map/comm1/comm2/comm3/comm4/split percent = 16.5644 2.08589 6.99387 1.59509 2.57669 65.7669
Creating particles ...
WARNING: Created unexpected # of particles: 28099 versus 28101 (/Users/ay807100/Documents/Codebase/sparta_new/sparta/src/create_particles.cpp:445)
Created 28099 particles
  CPU time = 0.00057 secs
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 1.5625 1.5625 1.5625
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.0377655 0.0377655 0.0377655
  modify    (ave,min,max) = 0.335312 0.312996 0.357628
  total     (ave,min,max) = 3.44937 3.42706 3.47169
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel 
       0            0    28099        0        0        0     6750        1 
     250     0.035313    27254       96       77        5    52271        2 
     500      0.13473    26645       49       34        5   197052        3 
     750     0.425355    27370       33       27        9   260311        3 
    1000     0.784028    27847        0        0        5   289634        3 
    1250     1.171027    28253       27       23        3   305517        3 
    1500     1.609973    28543       31       28        3   316829        3 
    1750      2.06456    28613       43       40        3   324956        3 
    2000      2.50813    28825        0        0        2   330311        3 
Loop time of 2.50815 on 4 procs for 2000 steps with 28825 particles
Performance: 797.400 timesteps/s, 22.985 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.2479     | 0.35652    | 0.44274    |  11.7 | 14.21
Coll    | 0.11621    | 0.15671    | 0.17588    |   6.0 |  6.25
Sort    | 0.13037    | 0.17268    | 0.19723    |   6.1 |  6.88
Comm    | 0.01048    | 0.010639   | 0.01071    |   0.1 |  0.42
Modify  | 1.1366     | 1.4899     | 1.6511     |  17.1 | 59.40
Output  | 0.000843   | 0.0011885  | 0.001854   |   1.2 |  0.05
MPI Sync| 0.12475    | 0.31977    | 0.86418    |  55.6 | 12.75
Other   |            | 0.000734   |            |       |  0.03

Particle moves    = 55776743 (55.8M)
Cells touched     = 61480760 (61.5M)
Particle comms    = 66493 (66.5K)
Boundary collides = 11154 (11.2K)
Boundary exits    = 61701 (61.7K)
SurfColl checks   = 3245075 (3.25M)
SurfColl occurs   = 9184 (9.18K)
Surf reactions    = 0 (0K)
Collide attempts  = 75744 (75.7K)
Collide occurs    = 64184 (64.2K)
Gas reactions     = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 5.55954e+06
Particle-moves/step: 27888.4
Cell-touches/particle/step: 1.10227
Particle comm iterations/step: 1.0005
Particle fraction communicated: 0.00119213
Particle fraction colliding with boundary: 0.000199976
Particle fraction exiting boundary: 0.00110621
Surface-checks/particle/step: 0.0581797
Surface-collisions/particle/step: 0.000164656
Surface-reactions/particle/step: 0
Collision-attempts/particle/step: 0.00135799
Collisions/particle/step: 0.00115073
Gas-reactions/particle/step: 0

Particles: 7206.25 ave 8446 max 4692 min
Histogram: 1 0 0 0 0 0 1 0 0 2
Cells:     82577.8 ave 100514 max 60361 min
Histogram: 1 0 0 1 0 0 0 0 1 1
GhostCell: 8284.75 ave 9194 max 7771 min
Histogram: 1 1 0 1 0 0 0 0 0 1
EmptyCell: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
Surfs:     300 ave 300 max 300 min
Histogram: 4 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
