SPARTA (27 Aug 2026)
Running on 1 MPI task(s)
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
  CPU time = 0.00012 secs
  create/ghost percent = 73.3333 26.6667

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
  CPU time = 0.000424 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 65.8019 8.49057 0.943396 19.1038 5.66038 5.42453 0
  surf2grid time = 8.1e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 35.8025 8.64198 17.284 6.17284 7.40741 16.0494

compute             1 surf all all etot
fix                 1 ave/surf all 1 250 250 c_1[1] ave one
fix                 2 surf/temp all 250 f_1 100 0.9 temperature

surf_collide        1 diffuse s_temperature 1.0
surf_modify         1 collide 1

fix                 in emit/face all xlo twopass
create_particles    all n 0 twopass
Created 18416 particles
  CPU time = 0.001008 secs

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
  particles (ave,min,max) = 3.125 3.125 3.125
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.0896454 0.0896454 0.0896454
  total     (ave,min,max) = 4.73359 4.73359 4.73359
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel 
       0            0    18416        0        0        0      450        1 
     250     0.053118    18062      146      100       18     1596        2 
     500     0.114778    18669      180      120       11     2226        3 
     750      0.17985    20544      229      165       14     2439        4 
    1000     0.250434    21921        2        2       14     2604        5 
    1250     0.325702    22898      259      189       14     3018        6 
    1500     0.405845    23841      301      217       16     3249        7 
    1750     0.489347    24490      331      246       14     3414        8 
    2000     0.576791    25144        0        0       14     3657        8 
Loop time of 0.576802 on 1 procs for 2000 steps with 25144 particles
Performance: 3467.394 timesteps/s, 87.184 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.21741    | 0.21741    | 0.21741    |   0.0 | 37.69
Coll    | 0.10374    | 0.10374    | 0.10374    |   0.0 | 17.98
Sort    | 0.046984   | 0.046984   | 0.046984   |   0.0 |  8.15
Comm    | 0.000365   | 0.000365   | 0.000365   |   0.0 |  0.06
Modify  | 0.20753    | 0.20753    | 0.20753    |   0.0 | 35.98
Output  | 0.00036    | 0.00036    | 0.00036    |   0.0 |  0.06
MPI Sync| 0.000108   | 0.000108   | 0.000108   |   0.0 |  0.02
Other   |            | 0.000305   |            |       |  0.05

Particle moves    = 43092113 (43.1M)
Cells touched     = 46178240 (46.2M)
Particle comms    = 0 (0K)
Boundary collides = 6414 (6.41K)
Boundary exits    = 37950 (38K)
SurfColl checks   = 2733797 (2.73M)
SurfColl occurs   = 27737 (27.7K)
Surf reactions    = 0 (0K)
Collide attempts  = 438349 (0.438M)
Collide occurs    = 318802 (0.319M)
Reactions         = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 7.47087e+07
Particle-moves/step: 21546.1
Cell-touches/particle/step: 1.07162
Particle comm iterations/step: 1
Particle fraction communicated: 0
Particle fraction colliding with boundary: 0.000148844
Particle fraction exiting boundary: 0.000880672
Surface-checks/particle/step: 0.0634408
Surface-collisions/particle/step: 0.000643668
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0.0101724
Collisions/particle/step: 0.00739815
Reactions/particle/step: 0

Particles: 25144 ave 25144 max 25144 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Cells:      3657 ave 3657 max 3657 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Surfs:    50 ave 50 max 50 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
