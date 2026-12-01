SPARTA (27 Aug 2026)
Running on 1 MPI task(s)
Created orthogonal box = (-2 -2 -2) to (2 2 2)
Created 8000 child grid cells
  CPU time = 0.000608 secs
  create/ghost percent = 28.9474 71.0526
Balance grid migrated 0 cells
  CPU time = 0.000477 secs
  reassign/sort/migrate/ghost percent = 20.9644 1.46751 7.75681 69.8113
Reading surface file ...
  1200 triangles
  -1 1 xlo xhi
  -1 1 ylo yhi
  -1 1 zlo zhi
  0.100631 min triangle edge length
  0.00439601 min triangle area
  440 0 = cells overlapping surfs, overlap cells with unmarked corner pts
  7256 304 440 = cells outside/inside/overlapping surfs
  440 = surf cells with 1,2,etc splits
  59.86171345446 59.861713454453 = cell-wise and global flow volume
  CPU time = 0.006855 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 5.51422 6.8709 0.598104 51.5536 35.4632 2.83005 0
  surf2grid time = 0.003534 secs
  map/comm1/comm2/comm3/comm4/split percent = 13.0447 1.35823 5.06508 1.10357 4.41426 72.9202
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 0 0 0
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.292969 0.292969 0.292969
  modify    (ave,min,max) = 0.0183105 0.0183105 0.0183105
  total     (ave,min,max) = 1.82507 1.82507 1.82507
Step CPU Np Natt Ncoll Nscoll Nscheck 
       0            0        0        0        0        0        0 
     100     0.068253    51396        0        0      193    25765 
     200     0.190217    64211        0        0      257    31509 
     300     0.324283    68460        0        0      214    32929 
     400     0.462704    70336        0        0      219    33814 
     500     0.602997    71338        0        0      233    32626 
     600     0.743757    72079        0        0      249    34516 
     700     0.885661    72224        0        0      256    34684 
     800     1.028851    72387        0        0      258    34128 
     900      1.17877    72765        0        0      255    33780 
    1000     1.329602    72780        0        0      223    33502 
Loop time of 1.32961 on 1 procs for 1000 steps with 72780 particles
Performance: 752.100 timesteps/s, 54.738 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 1.0089     | 1.0089     | 1.0089     |   0.0 | 75.88
Coll    | 0.16893    | 0.16893    | 0.16893    |   0.0 | 12.70
Sort    | 0.080154   | 0.080154   | 0.080154   |   0.0 |  6.03
Comm    | 0.002011   | 0.002011   | 0.002011   |   0.0 |  0.15
Modify  | 0.066579   | 0.066579   | 0.066579   |   0.0 |  5.01
Output  | 0.001204   | 0.001204   | 0.001204   |   0.0 |  0.09
MPI Sync| 6.5e-05    | 6.5e-05    | 6.5e-05    |   0.0 |  0.00
Other   |            | 0.001753   |            |       |  0.13

Particle moves    = 66452849 (66.5M)
Cells touched     = 97635053 (97.6M)
Particle comms    = 0 (0K)
Boundary collides = 1126347 (1.13M)
Boundary exits    = 600841 (0.601M)
SurfColl checks   = 31556706 (31.6M)
SurfColl occurs   = 232595 (0.233M)
Surf reactions    = 0 (0K)
Collide attempts  = 0 (0K)
Collide occurs    = 0 (0K)
Gas reactions     = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 4.99792e+07
Particle-moves/step: 66452.8
Cell-touches/particle/step: 1.46924
Particle comm iterations/step: 1
Particle fraction communicated: 0
Particle fraction colliding with boundary: 0.0169496
Particle fraction exiting boundary: 0.00904161
Surface-checks/particle/step: 0.474874
Surface-collisions/particle/step: 0.00350015
Surface-reactions/particle/step: 0
Collision-attempts/particle/step: 0
Collisions/particle/step: 0
Gas-reactions/particle/step: 0

Particles: 72780 ave 72780 max 72780 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Cells:     8000 ave 8000 max 8000 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Surfs:     1200 ave 1200 max 1200 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
