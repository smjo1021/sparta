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
  CPU time = 0.000157 secs
  create/ghost percent = 80.2548 19.7452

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
  CPU time = 0.000175 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 25.7143 23.4286 1.71429 39.4286 9.71429 13.1429 0
  surf2grid time = 6.9e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 31.8841 10.1449 15.942 4.34783 7.24638 23.1884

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
  CPU time = 0.001061 secs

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
  particles (ave,min,max) = 3.125 3.125 3.125
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.0896454 0.0896454 0.0896454
  total     (ave,min,max) = 4.73359 4.73359 4.73359
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel 
       0 0    18416        0        0        0      450        1 
Fix precice: step 250 window 1 iteration 1 complete
     250 0.052102999999999997    18062      146      100       18     1596        2 
Fix precice: step 500 window 2 iteration 1 complete
     500 0.10766699999999998    18669      180      120       11     2226        3 
Fix precice: step 750 window 3 iteration 1 complete
     750 0.17983399999999999    20544      229      165       14     2439        4 
Fix precice: step 1000 window 4 iteration 1 complete
    1000 0.25219199999999997    21921        2        2       14     2604        5 
Fix precice: step 1250 window 5 iteration 1 complete
    1250 0.32896300000000001    22898      259      189       14     3018        6 
Fix precice: step 1500 window 6 iteration 1 complete
    1500 0.41209600000000002    23841      301      217       16     3249        7 
Fix precice: step 1750 window 7 iteration 1 complete
    1750 0.49880400000000003    24490      331      246       14     3414        8 
Fix precice: step 2000 window 8 iteration 1 complete
Fix precice: coupling finished at step 2000, stopping run
    2000 0.58970499999999992    25144        0        0       14     3657        8 
Loop time of 0.589722 on 1 procs for 2000 steps with 25144 particles
Performance: 3391.429 timesteps/s, 85.274 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.21422    | 0.21422    | 0.21422    |   0.0 | 36.32
Coll    | 0.10818    | 0.10818    | 0.10818    |   0.0 | 18.34
Sort    | 0.048568   | 0.048568   | 0.048568   |   0.0 |  8.24
Comm    | 0.001276   | 0.001276   | 0.001276   |   0.0 |  0.22
Modify  | 0.21652    | 0.21652    | 0.21652    |   0.0 | 36.72
Output  | 0.000515   | 0.000515   | 0.000515   |   0.0 |  0.09
MPI Sync| 0.000129   | 0.000129   | 0.000129   |   0.0 |  0.02
Other   |            | 0.000317   |            |       |  0.05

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

Particle-moves/CPUsec/proc: 7.30719e+07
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
