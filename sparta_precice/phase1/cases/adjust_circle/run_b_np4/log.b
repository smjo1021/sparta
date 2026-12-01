SPARTA (27 Aug 2026)
Running on 4 MPI task(s)
################################################################################
# hypersonic flow around a 2D circle
# non-reacting argon flow
# grid adptation
# diffuse surface with temperature adjustment
#
# Note:
#  - The "comm/sort” option to the “global” command is used to match MPI runs.
#  - The “twopass” option is used to match Kokkos runs.
# The "comm/sort" and "twopass" options should not be used for production runs.
################################################################################

seed	    	    12345
dimension   	    2
global		    nrho 4.247e19 fnum 7e14 gridcut 0.01                     comm/style all comm/sort yes
timestep            3.5e-7

boundary	    o ro p
create_box          -0.2 0.65 0.0 0.4 -0.5 0.5
Created orthogonal box = (-0.2 0 -0.5) to (0.65 0.4 0.5)
create_grid 	    30 15 1 block * * *
Created 450 child grid cells
  CPU time = 0.000222 secs
  create/ghost percent = 71.1712 28.8288

species             ar.species Ar
mixture             all vstream 2634.1 0 0 temp 200.0

collide             vss all ar.vss
collide_modify      vremax 1000 yes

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
  CPU time = 0.00029 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 51.7241 15.5172 0.689655 25.1724 6.89655 8.27586 0
  surf2grid time = 7.3e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 24.6575 17.8082 10.9589 8.21918 9.58904 15.0685

compute             1 surf all all etot
fix                 1 ave/surf all 1 250 250 c_1[1] ave one
fix                 2 surf/temp all 250 f_1 100 0.9 temperature

surf_collide        1 diffuse s_temperature 1.0
surf_modify         1 collide 1

fix                 in emit/face all xlo twopass
create_particles    all n 0 twopass
Created 18416 particles
  CPU time = 0.000339 secs

compute             3 grid all all nrho
compute             4 thermal/grid all all temp
fix                 3 ave/grid all 1 250 250 c_3[*] c_4[*] ave one

compute             1b lambda/grid f_3[1] f_3[2] lambda knall

fix                 10 adapt 250 all refine coarsen value c_1b[2] 2.0 4.5                     combine min thresh less more cells 2 2 1

#dump                2 surf all 250 dump.circle.adjust id s_temperature f_1[*]

stats_style         step cpu np nattempt ncoll nscoll ngrid maxlevel
stats_modify        flush yes
stats               250

dump                ds surf all 250 dump.surf.txt id f_1 s_temperature
run                 2000
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 1.5625 1.5625 1.5625
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.0224113 0.0209274 0.0238953
  total     (ave,min,max) = 3.10386 3.10237 3.10534
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel 
       0            0    18416        0        0        0      450        1 
     250     0.017621    18061      145       88       17     1596        2 
     500     0.038668    18693      173      123       12     2202        3 
     750     0.063229    20573      205      149       12     2424        4 
    1000     0.092008    22000        1        1        8     2598        5 
    1250     0.124141    22985      275      186       10     3033        6 
    1500     0.159613    23847      279      213       13     3291        7 
    1750     0.197417    24492      336      239       16     3450        8 
    2000     0.237178    25113        0        0       11     3636        8 
Loop time of 0.237191 on 4 procs for 2000 steps with 25113 particles
Performance: 8432.023 timesteps/s, 211.753 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.011101   | 0.054739   | 0.09289    |  12.8 | 23.08
Coll    | 0.004206   | 0.023923   | 0.044893   |   9.5 | 10.09
Sort    | 0.001873   | 0.0096982  | 0.015089   |   5.1 |  4.09
Comm    | 0.003535   | 0.0039318  | 0.004308   |   0.5 |  1.66
Modify  | 0.017813   | 0.050877   | 0.076617   |   9.7 | 21.45
Output  | 0.000288   | 0.00030925 | 0.000339   |   0.0 |  0.13
MPI Sync| 0.002716   | 0.093512   | 0.19819    |  23.4 | 39.42
Other   |            | 0.000201   |            |       |  0.08

Particle moves    = 43145899 (43.1M)
Cells touched     = 46243411 (46.2M)
Particle comms    = 50939 (50.9K)
Boundary collides = 6314 (6.31K)
Boundary exits    = 38122 (38.1K)
SurfColl checks   = 2731192 (2.73M)
SurfColl occurs   = 27828 (27.8K)
Surf reactions    = 0 (0K)
Collide attempts  = 438303 (0.438M)
Collide occurs    = 319544 (0.32M)
Reactions         = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 4.54759e+07
Particle-moves/step: 21572.9
Cell-touches/particle/step: 1.07179
Particle comm iterations/step: 1.001
Particle fraction communicated: 0.00118062
Particle fraction colliding with boundary: 0.000146341
Particle fraction exiting boundary: 0.00088356
Surface-checks/particle/step: 0.0633013
Surface-collisions/particle/step: 0.000644974
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0.0101586
Collisions/particle/step: 0.00740613
Reactions/particle/step: 0

Particles: 6278.25 ave 9215 max 1312 min
Histogram: 1 0 0 0 0 1 0 0 0 2
Cells:      909 ave 2523 max 129 min
Histogram: 2 0 1 0 0 0 0 0 0 1
GhostCell: 54.5 ave 83 max 27 min
Histogram: 1 1 0 0 0 0 0 0 1 1
EmptyCell: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
Surfs:    50 ave 50 max 50 min
Histogram: 4 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
