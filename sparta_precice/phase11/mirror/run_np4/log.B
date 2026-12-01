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
  CPU time = 0.000275 secs
  create/ghost percent = 54.9091 45.0909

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
  CPU time = 0.000342 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 22.807 24.269 1.16959 42.3977 9.35673 17.5439 0.292398
  surf2grid time = 0.000145 secs
  map/comm1/comm2/comm3/comm4/split percent = 15.8621 11.7241 21.3793 19.3103 8.27586 15.8621

compute             1 surf all all etot
fix                 1 ave/surf all 1 250 250 c_1[1] ave one
custom              surf create tsurf float 0
Custom surf attributes set = 0
variable            t0 equal 100
custom              surf set tsurf v_t0 all NULL
Custom surf attributes set = 50
fix                 2 precice all 250 precice-config.xml SPARTA-${who} Mesh-${who} write HeatFlux${who} f_1 read HeatFlux${other} s_qin initread no meshfile mesh${who}
fix                 2 precice all 250 precice-config.xml SPARTA-B Mesh-${who} write HeatFlux${who} f_1 read HeatFlux${other} s_qin initread no meshfile mesh${who}
fix                 2 precice all 250 precice-config.xml SPARTA-B Mesh-B write HeatFlux${who} f_1 read HeatFlux${other} s_qin initread no meshfile mesh${who}
fix                 2 precice all 250 precice-config.xml SPARTA-B Mesh-B write HeatFluxB f_1 read HeatFlux${other} s_qin initread no meshfile mesh${who}
fix                 2 precice all 250 precice-config.xml SPARTA-B Mesh-B write HeatFluxB f_1 read HeatFluxA s_qin initread no meshfile mesh${who}
fix                 2 precice all 250 precice-config.xml SPARTA-B Mesh-B write HeatFluxB f_1 read HeatFluxA s_qin initread no meshfile meshB
Fix precice: participant SPARTA-B, mesh Mesh-B, preCICE 3.5.0;no-info [git failed to run];PRECICE_FEATURE_MPI_COMMUNICATION=Y;PRECICE_FEATURE_PETSC_MAPPING=Y;PRECICE_FEATURE_GINKGO_MAPPING=Y;PRECICE_FEATURE_PYTHON_ACTIONS=Y;PRECICE_BINDINGS_C=Y;PRECICE_BINDINGS_FORTRAN=Y;CXX=AppleClang;CXXFLAGS= -O3 -DNDEBUG;LDFLAGS=
variable            tlaw surf (s_qin>1e-6)*(abs(s_qin)*(1.0/(0.9*5.670374419e-8)))^0.25+(s_qin<=1e-6)*100
fix                 tl custom 250 surf set tsurf v_tlaw all NULL

surf_collide        1 diffuse s_tsurf 1.0
surf_modify         1 collide 1

fix                 in emit/face all xlo twopass
create_particles    all n 0 twopass
Created 18416 particles
  CPU time = 0.000401 secs

compute             3 grid all all nrho
compute             4 thermal/grid all all temp
fix                 3 ave/grid all 1 250 250 c_3[*] c_4[*] ave one

compute             1b lambda/grid f_3[1] f_3[2] lambda knall

fix                 10 adapt 250 all refine coarsen value c_1b[2] 2.0 4.5                     combine min thresh less more cells 2 2 1

#dump                2 surf all 250 dump.circle.adjust id s_temperature f_1[*]

stats_style         step cpu np nattempt ncoll nscoll ngrid maxlevel
stats_modify        flush yes format float %.17g
stats               250

dump                ds surf all 250 dump.${who}.txt id f_1 s_tsurf s_qin
dump                ds surf all 250 dump.B.txt id f_1 s_tsurf s_qin
dump_modify         ds format float %.17g
run                 100000
Fix precice: registered 50 vertices on mesh Mesh-B (2-d)
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 1.5625 1.5625 1.5625
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.0224113 0.0209274 0.0238953
  total     (ave,min,max) = 3.10386 3.10237 3.10534
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel 
       0 0    18416        0        0        0      450        1 
Fix precice: step 250 window 1 iteration 1 complete
     250 0.018947999999999965    18061      145       88       17     1596        2 
Fix precice: step 500 window 2 iteration 1 complete
     500 0.043826999999999949    18693      173      123       12     2202        3 
Fix precice: step 750 window 3 iteration 1 complete
     750 0.074926000000000048    20573      205      149       12     2424        4 
Fix precice: step 1000 window 4 iteration 1 complete
    1000 0.11067400000000005    22000        1        1        8     2598        5 
Fix precice: step 1250 window 5 iteration 1 complete
    1250 0.15227000000000002    22985      275      186       10     3033        6 
Fix precice: step 1500 window 6 iteration 1 complete
    1500 0.19789599999999996    23847      279      213       13     3291        7 
Fix precice: step 1750 window 7 iteration 1 complete
    1750 0.24784600000000001    24492      336      239       16     3450        8 
Fix precice: step 2000 window 8 iteration 1 complete
Fix precice: coupling finished at step 2000, stopping run
    2000 0.30208800000000002    25113        0        0       11     3636        8 
Loop time of 0.302113 on 4 procs for 2000 steps with 25113 particles
Performance: 6620.040 timesteps/s, 166.249 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.012183   | 0.060964   | 0.10491    |  13.7 | 20.18
Coll    | 0.004709   | 0.027822   | 0.052602   |  10.4 |  9.21
Sort    | 0.002383   | 0.011543   | 0.017303   |   5.3 |  3.82
Comm    | 0.006403   | 0.0089225  | 0.011237   |   2.3 |  2.95
Modify  | 0.034634   | 0.077587   | 0.10929    |  10.0 | 25.68
Output  | 0.00041    | 0.0004455  | 0.000504   |   0.0 |  0.15
MPI Sync| 0.00585    | 0.11453    | 0.24111    |  25.5 | 37.91
Other   |            | 0.0003027  |            |       |  0.10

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

Particle-moves/CPUsec/proc: 3.57034e+07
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
