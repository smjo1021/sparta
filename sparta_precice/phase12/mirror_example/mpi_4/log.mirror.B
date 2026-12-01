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

# SPARTA coupled to SPARTA through preCICE, no external code: two identical runs ("mirror twins"),
# each one's wall temperature computed from the OTHER one's heat flux with the fix surf/temp law.
# Participant A (the default) starts participant B itself. Both must reproduce examples/adjust_temp/in.circle.adjust.
# Usage:  mpirun -np N spa_mac_mpi -in in.circle.mirror [-var sparta /path/to/spa_mac_mpi -var mpirun /path/to/mpirun -var np N]
variable            who index A
variable            other index B
variable            spawn index yes
variable            sparta index spa_mac_mpi
variable            mpirun index mpirun
variable            np index 1
seed	    	    12345
dimension   	    2
global		    nrho 4.247e19 fnum 7e14 gridcut 0.01                     comm/style all comm/sort yes
timestep            3.5e-7

boundary	    o ro p
create_box          -0.2 0.65 0.0 0.4 -0.5 0.5
Created orthogonal box = (-0.2 0 -0.5) to (0.65 0.4 0.5)
create_grid 	    30 15 1 block * * *
Created 450 child grid cells
  CPU time = 0.000119 secs
  create/ghost percent = 73.1092 26.8908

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
  CPU time = 0.000189 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 26.9841 20.6349 1.0582 42.328 8.99471 13.7566 0
  surf2grid time = 8e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 26.25 22.5 15 5 6.25 20

compute             1 surf all all etot
fix                 1 ave/surf all 1 250 250 c_1[1] ave one
custom              surf create tsurf float 0
Custom surf attributes set = 0
variable            t0 equal 100
custom              surf set tsurf v_t0 all NULL
Custom surf attributes set = 50
# participant A launches participant B as an independent program (partner.sh strips the MPI job environment)
if "${spawn} == yes" then "shell sh partner.sh ${mpirun} -np ${np} ${sparta} -in in.circle.mirror -var who ${other} -var other ${who} -var spawn no -log log.mirror.${other} > stdout.${other} 2>&1 & :"
fix                 2 precice all 250 precice-config-mirror.xml SPARTA-${who} Mesh-${who} write HeatFlux${who} f_1 read HeatFlux${other} s_qin initread no
fix                 2 precice all 250 precice-config-mirror.xml SPARTA-B Mesh-${who} write HeatFlux${who} f_1 read HeatFlux${other} s_qin initread no
fix                 2 precice all 250 precice-config-mirror.xml SPARTA-B Mesh-B write HeatFlux${who} f_1 read HeatFlux${other} s_qin initread no
fix                 2 precice all 250 precice-config-mirror.xml SPARTA-B Mesh-B write HeatFluxB f_1 read HeatFlux${other} s_qin initread no
fix                 2 precice all 250 precice-config-mirror.xml SPARTA-B Mesh-B write HeatFluxB f_1 read HeatFluxA s_qin initread no
Fix precice: participant SPARTA-B, mesh Mesh-B, preCICE 3.5.0;no-info [git failed to run];PRECICE_FEATURE_MPI_COMMUNICATION=Y;PRECICE_FEATURE_PETSC_MAPPING=Y;PRECICE_FEATURE_GINKGO_MAPPING=Y;PRECICE_FEATURE_PYTHON_ACTIONS=Y;PRECICE_BINDINGS_C=Y;PRECICE_BINDINGS_FORTRAN=Y;CXX=AppleClang;CXXFLAGS= -O3 -DNDEBUG;LDFLAGS=
variable            tlaw surf (s_qin>1e-6)*(abs(s_qin)*(1.0/(0.9*5.670374419e-8)))^0.25+(s_qin<=1e-6)*100
fix                 tl custom 250 surf set tsurf v_tlaw all NULL

surf_collide        1 diffuse s_tsurf 1.0
surf_modify         1 collide 1

fix                 in emit/face all xlo twopass
create_particles    all n 0 twopass
Created 18416 particles
  CPU time = 0.001086 secs

compute             3 grid all all nrho
compute             4 thermal/grid all all temp
fix                 3 ave/grid all 1 250 250 c_3[*] c_4[*] ave one

compute             1b lambda/grid f_3[1] f_3[2] lambda knall

fix                 10 adapt 250 all refine coarsen value c_1b[2] 2.0 4.5                     combine min thresh less more cells 2 2 1

#dump                2 surf all 250 dump.circle.adjust id s_temperature f_1[*]

stats_style         step cpu np nattempt ncoll nscoll ngrid maxlevel
stats_modify        flush yes
stats               250

dump                ds surf all 250 dump.mirror.${who}.txt id f_1 s_tsurf s_qin
dump                ds surf all 250 dump.mirror.B.txt id f_1 s_tsurf s_qin
run                 100000          # the coupling scheme (8 windows) ends the run at step 2000
Fix precice: registered 50 vertices on mesh Mesh-B (2-d)
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 3.125 3.125 3.125
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.0896454 0.0896454 0.0896454
  total     (ave,min,max) = 4.73359 4.73359 4.73359
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel 
       0            0    18416        0        0        0      450        1 
Fix precice: step 250 window 1 iteration 1 complete
     250     0.054185    18062      146      100       18     1596        2 
Fix precice: step 500 window 2 iteration 1 complete
     500     0.112461    18675      179      126       12     2250        3 
Fix precice: step 750 window 3 iteration 1 complete
     750     0.180532    20483      207      152       18     2415        4 
Fix precice: step 1000 window 4 iteration 1 complete
    1000     0.255076    21912        0        0       20     2619        5 
Fix precice: step 1250 window 5 iteration 1 complete
    1250     0.336065    22965      267      187       21     3015        6 
Fix precice: step 1500 window 6 iteration 1 complete
    1500     0.424352    23902      303      232       14     3354        7 
Fix precice: step 1750 window 7 iteration 1 complete
    1750     0.517451    24597      296      210       20     3504        7 
Fix precice: step 2000 window 8 iteration 1 complete
Fix precice: coupling finished at step 2000, stopping run
    2000     0.619845    25251        0        0       18     3657        8 
Loop time of 0.619859 on 1 procs for 2000 steps with 25251 particles
Performance: 3226.540 timesteps/s, 81.473 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.22635    | 0.22635    | 0.22635    |   0.0 | 36.52
Coll    | 0.11415    | 0.11415    | 0.11415    |   0.0 | 18.42
Sort    | 0.050348   | 0.050348   | 0.050348   |   0.0 |  8.12
Comm    | 0.000539   | 0.000539   | 0.000539   |   0.0 |  0.09
Modify  | 0.2275     | 0.2275     | 0.2275     |   0.0 | 36.70
Output  | 0.000345   | 0.000345   | 0.000345   |   0.0 |  0.06
MPI Sync| 0.000134   | 0.000134   | 0.000134   |   0.0 |  0.02
Other   |            | 0.000496   |            |       |  0.08

Particle moves    = 43124111 (43.1M)
Cells touched     = 46223260 (46.2M)
Particle comms    = 0 (0K)
Boundary collides = 6320 (6.32K)
Boundary exits    = 37922 (37.9K)
SurfColl checks   = 2752284 (2.75M)
SurfColl occurs   = 27643 (27.6K)
Surf reactions    = 0 (0K)
Collide attempts  = 438980 (0.439M)
Collide occurs    = 319827 (0.32M)
Reactions         = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 6.95708e+07
Particle-moves/step: 21562.1
Cell-touches/particle/step: 1.07187
Particle comm iterations/step: 1
Particle fraction communicated: 0
Particle fraction colliding with boundary: 0.000146554
Particle fraction exiting boundary: 0.000879369
Surface-checks/particle/step: 0.0638224
Surface-collisions/particle/step: 0.00064101
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0.0101795
Collisions/particle/step: 0.00741643
Reactions/particle/step: 0

Particles: 25251 ave 25251 max 25251 min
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
