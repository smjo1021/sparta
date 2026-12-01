SPARTA (27 Aug 2026)
Running on 1 MPI task(s)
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
Created 8000 child grid cells
  CPU time = 0.000608 secs
  create/ghost percent = 28.9474 71.0526

balance_grid        rcb cell
Balance grid migrated 0 cells
  CPU time = 0.000477 secs
  reassign/sort/migrate/ghost percent = 20.9644 1.46751 7.75681 69.8113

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
  CPU time = 0.006855 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 5.51422 6.8709 0.598104 51.5536 35.4632 2.83005 0
  surf2grid time = 0.003534 secs
  map/comm1/comm2/comm3/comm4/split percent = 13.0447 1.35823 5.06508 1.10357 4.41426 72.9202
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
Reactions         = 0 (0K)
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
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0
Collisions/particle/step: 0
Reactions/particle/step: 0

Particles: 72780 ave 72780 max 72780 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Cells:      8000 ave 8000 max 8000 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Surfs:    1200 ave 1200 max 1200 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
