SPARTA (27 Aug 2026)
Running on 1 MPI task(s)
###############################################################################
# hypersonic flow around a 3D sphere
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
dimension   	    3
global		    nrho 4.247e19 fnum 2e14 gridcut 0.01 comm/sort yes
timestep            3.5e-7

boundary	    o ro ro
create_box          -0.2 0.65 0.0 0.4 0.0 0.4
Created orthogonal box = (-0.2 0 0) to (0.65 0.4 0.4)
create_grid 	    30 15 15 block * * *
Created 6750 child grid cells
  CPU time = 0.00053 secs
  create/ghost percent = 29.2453 70.7547

species             ar.species Ar
mixture             all vstream 2634.1 0 0 temp 200.0

collide             vss all ar.vss
collide_modify      vremax 1000 yes

read_surf	    sphere.surf type clip group 1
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
  0.132337 0.132337 = cell-wise and global flow volume
  CPU time = 0.002454 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 15.1182 5.17522 1.67074 54.1972 23.8386 6.56072 0
  surf2grid time = 0.00133 secs
  map/comm1/comm2/comm3/comm4/split percent = 22.0301 0.902256 11.6541 1.42857 1.8797 56.9173

compute             1 surf all all etot
fix                 1 ave/surf all 1 250 250 c_1[*] ave one
fix                 2 surf/temp all 250 f_1[*] 100 0.9 temperature

surf_collide        1 diffuse s_temperature 1.0
surf_modify         1 collide 1

fix                 in emit/face all xlo twopass
create_particles    all n 0 twopass
WARNING: Created unexpected # of particles: 28099 versus 28101 (/Users/ay807100/Documents/Codebase/sparta_new/sparta/src/create_particles.cpp:445)
Created 28099 particles
  CPU time = 0.001853 secs

compute             3 grid all all nrho
compute             4 thermal/grid all all temp
fix                 3 ave/grid all 1 250 250 c_3[*] c_4[*] ave one

compute             1b lambda/grid f_3[1] f_3[2] lambda knall

fix                 10 adapt 250 all refine coarsen value c_1b[2] 2.0 4.5                     combine min thresh less more cells 2 2 2 maxlevel 3

#dump                2 surf all 500 dump.sphere.adjust id s_temperature f_1[*]

stats_style         step cpu np nattempt ncoll nscoll ngrid maxlevel
stats_modify        flush yes
stats               250

dump                ds surf all 250 dump.surf.txt id f_1 s_temperature
run                 2000
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 3.125 3.125 3.125
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.0377655 0.0377655 0.0377655
  modify    (ave,min,max) = 1.34125 1.34125 1.34125
  total     (ave,min,max) = 6.01781 6.01781 6.01781
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel 
       0            0    28099        0        0        0     6750        1 
     250     0.118834    27136       89       66        8    52250        2 
     500      0.42653    26942       32       22        3   198914        3 
     750     1.258791    27486       47       36        4   263510        3 
    1000     2.363569    27954        0        0        6   294030        3 
    1250      3.60667    28330       28       25        9   309836        3 
    1500     4.833785    28669       43       39        3   321512        3 
    1750     6.093581    28796       44       41        7   328617        3 
    2000     7.363696    28975        0        0        2   332215        3 
Loop time of 7.36371 on 1 procs for 2000 steps with 28975 particles
Performance: 271.602 timesteps/s, 7.870 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 1.265      | 1.265      | 1.265      |   0.0 | 17.18
Coll    | 0.5815     | 0.5815     | 0.5815     |   0.0 |  7.90
Sort    | 0.47632    | 0.47632    | 0.47632    |   0.0 |  6.47
Comm    | 0.000965   | 0.000965   | 0.000965   |   0.0 |  0.01
Modify  | 5.0372     | 5.0372     | 5.0372     |   0.0 | 68.41
Output  | 0.000909   | 0.000909   | 0.000909   |   0.0 |  0.01
MPI Sync| 0.000447   | 0.000447   | 0.000447   |   0.0 |  0.01
Other   |            | 0.00132    |            |       |  0.02

Particle moves    = 56020026 (56M)
Cells touched     = 61786472 (61.8M)
Particle comms    = 0 (0K)
Boundary collides = 11280 (11.3K)
Boundary exits    = 61839 (61.8K)
SurfColl checks   = 3075109 (3.08M)
SurfColl occurs   = 9096 (9.1K)
Surf reactions    = 0 (0K)
Collide attempts  = 76930 (76.9K)
Collide occurs    = 65165 (65.2K)
Reactions         = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 7.60758e+06
Particle-moves/step: 28010
Cell-touches/particle/step: 1.10294
Particle comm iterations/step: 1
Particle fraction communicated: 0
Particle fraction colliding with boundary: 0.000201357
Particle fraction exiting boundary: 0.00110387
Surface-checks/particle/step: 0.054893
Surface-collisions/particle/step: 0.000162371
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0.00137326
Collisions/particle/step: 0.00116324
Reactions/particle/step: 0

Particles: 28975 ave 28975 max 28975 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Cells:      332215 ave 332215 max 332215 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Surfs:    300 ave 300 max 300 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
