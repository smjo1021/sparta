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
  CPU time = 0.000296 secs
  create/ghost percent = 62.5 37.5

species             ar.species Ar
variable            vs index 2634.1
mixture             all vstream ${vs} 0 0 temp 200.0
mixture             all vstream 1317.05 0 0 temp 200.0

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
  CPU time = 0.000284 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 34.1549 23.9437 1.05634 32.3944 8.4507 25.7042 0.352113
  surf2grid time = 9.2e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 23.913 13.0435 14.1304 9.78261 8.69565 19.5652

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
  CPU time = 0.000364 secs

compute             3 grid all all nrho
compute             4 thermal/grid all all temp
fix                 3 ave/grid all 1 250 250 c_3[*] c_4[*] ave one

compute             1b lambda/grid f_3[1] f_3[2] lambda knall

fix                 10 adapt 250 all refine coarsen value c_1b[2] 2.0 4.5                     combine min thresh less more cells 2 2 1

#dump                2 surf all 250 dump.circle.adjust id s_temperature f_1[*]

stats_style         step cpu np nattempt ncoll nscoll ngrid maxlevel f_2[2] f_2[3] f_2[4]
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
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel f_2[2] f_2[3] f_2[4] 
       0 0    18416        0        0        0      450        1 0 0 0 
Fix precice: step 250 window 1 iteration 2 repeat (re-sample)
     250 0.019427    18049       70       53        3     1638        2 0 1 1 
Fix precice: step 500 window 1 iteration 3 repeat (re-sample)
     500 0.04594899999999999    17717       69       56        6     2952        3 0 2 2 
Fix precice: step 750 window 1 iteration 4 repeat (re-sample)
     750 0.078001999999999988    17621       85       63        2     3570        4 0 3 3 
Fix precice: step 1000 window 1 iteration 5 repeat (re-sample)
    1000 0.11495599999999997    17985        0        0        6     3669        5 0 4 4 
Fix precice: step 1250 window 1 iteration 6 repeat (re-sample)
    1250 0.15730599999999997    18646      113       88        4     3615        6 0 5 5 
Fix precice: step 1500 window 1 iteration 7 repeat (re-sample)
    1500 0.20680699999999999    19314      112       87        5     3441        6 0 6 6 
Fix precice: step 1750 window 1 iteration 8 repeat (re-sample)
    1750 0.26239100000000004    19614      128       89        2     3378        6 0 7 7 
Fix precice: step 2000 window 1 iteration 9 repeat (re-sample)
    2000 0.31966899999999998    19986        0        0        4     3420        6 0 8 8 
Fix precice: step 2250 window 1 iteration 10 repeat (re-sample)
    2250 0.37269299999999994    20290      156      120        1     3498        6 0 9 9 
Fix precice: step 2500 window 1 iteration 1 complete
    2500 0.42797200000000002    20839      145      101        2     3558        6 1 0 10 
Fix precice: step 2750 window 2 iteration 2 repeat (re-sample)
    2750 0.48799099999999995    21304      169      132        3     3666        6 1 1 11 
Fix precice: step 3000 window 2 iteration 3 repeat (re-sample)
    3000 0.54713000000000001    21639        0        0        5     3762        7 1 2 12 
Fix precice: step 3250 window 2 iteration 4 repeat (re-sample)
    3250 0.60902199999999995    21887      176      146        4     3906        8 1 3 13 
Fix precice: step 3500 window 2 iteration 5 repeat (re-sample)
    3500 0.66898800000000003    22206      188      157        9     4023        7 1 4 14 
Fix precice: step 3750 window 2 iteration 6 repeat (re-sample)
    3750 0.72929899999999992    22394      164      134        5     4083        7 1 5 15 
Fix precice: step 4000 window 2 iteration 7 repeat (re-sample)
    4000 0.79098099999999993    22565        0        0        7     4149        6 1 6 16 
Fix precice: step 4250 window 2 iteration 8 repeat (re-sample)
    4250 0.85714499999999993    22774      163      127        4     4173        7 1 7 17 
Fix precice: step 4500 window 2 iteration 9 repeat (re-sample)
    4500 0.92128299999999996    22889      169      125        6     4173        7 1 8 18 
Fix precice: step 4750 window 2 iteration 10 repeat (re-sample)
    4750 0.98338099999999995    22970      198      149        8     4317        7 1 9 19 
Fix precice: step 5000 window 2 iteration 1 complete
    5000 1.04715    23243        0        0        1     4353        7 2 0 20 
Fix precice: step 5250 window 3 iteration 2 repeat (re-sample)
    5250 1.1171490000000002    23391      176      140        4     4332        7 2 1 21 
Fix precice: step 5500 window 3 iteration 3 repeat (re-sample)
    5500 1.1963270000000001    23486      186      152        7     4452        7 2 2 22 
Fix precice: step 5750 window 3 iteration 4 repeat (re-sample)
    5750 1.27335    23613      184      132       10     4461        7 2 3 23 
Fix precice: step 6000 window 3 iteration 5 repeat (re-sample)
    6000 1.335961    23705        0        0        4     4497        7 2 4 24 
Fix precice: step 6250 window 3 iteration 6 repeat (re-sample)
    6250 1.4009120000000002    23821      161      128        1     4548        7 2 5 25 
Fix precice: step 6500 window 3 iteration 7 repeat (re-sample)
    6500 1.468099    23761      191      149        8     4533        6 2 6 26 
Fix precice: step 6750 window 3 iteration 8 repeat (re-sample)
    6750 1.533212    23801      189      146        8     4476        7 2 7 27 
Fix precice: step 7000 window 3 iteration 9 repeat (re-sample)
    7000 1.603229    23793        0        0        5     4542        7 2 8 28 
Fix precice: step 7250 window 3 iteration 10 repeat (re-sample)
    7250 1.6647860000000001    23948      168      133        8     4629        7 2 9 29 
Fix precice: step 7500 window 3 iteration 1 complete
    7500 1.7318980000000002    23956      219      161        4     4632        7 3 0 30 
Fix precice: step 7750 window 4 iteration 2 repeat (re-sample)
    7750 1.8006490000000002    24109      202      139        4     4626        7 3 1 31 
Fix precice: step 8000 window 4 iteration 3 repeat (re-sample)
    8000 1.867453    24070        0        0        6     4578        6 3 2 32 
Fix precice: step 8250 window 4 iteration 4 repeat (re-sample)
    8250 1.9325440000000003    24014      188      148        5     4572        6 3 3 33 
Fix precice: step 8500 window 4 iteration 5 repeat (re-sample)
    8500 1.998572    23977      196      145        2     4593        7 3 4 34 
Fix precice: step 8750 window 4 iteration 6 repeat (re-sample)
    8750 2.0644749999999998    24000      183      134        7     4584        6 3 5 35 
Fix precice: step 9000 window 4 iteration 7 repeat (re-sample)
    9000 2.124959    24117        0        0        6     4527        6 3 6 36 
Fix precice: step 9250 window 4 iteration 8 repeat (re-sample)
    9250 2.1901979999999996    24123      181      150        3     4566        6 3 7 37 
Fix precice: step 9500 window 4 iteration 9 repeat (re-sample)
    9500 2.2590859999999999    24157      201      161        6     4608        7 3 8 38 
Fix precice: step 9750 window 4 iteration 10 repeat (re-sample)
    9750 2.3276479999999999    24224      215      160        5     4611        8 3 9 39 
Fix precice: step 10000 window 4 iteration 1 complete
   10000 2.3937499999999998    24294        0        0        4     4611        7 4 0 40 
Fix precice: step 10250 window 5 iteration 2 repeat (re-sample)
   10250 2.4583979999999999    24335      170      136        7     4611        6 4 1 41 
Fix precice: step 10500 window 5 iteration 3 repeat (re-sample)
   10500 2.5244689999999999    24403      193      154        8     4632        6 4 2 42 
Fix precice: step 10750 window 5 iteration 4 repeat (re-sample)
   10750 2.5879620000000001    24304      207      156        3     4617        6 4 3 43 
Fix precice: step 11000 window 5 iteration 5 repeat (re-sample)
   11000 2.6567799999999999    24346        0        0        8     4656        6 4 4 44 
Fix precice: step 11250 window 5 iteration 6 repeat (re-sample)
   11250 2.7237739999999997    24259      194      152        3     4647        6 4 5 45 
Fix precice: step 11500 window 5 iteration 7 repeat (re-sample)
   11500 2.7929169999999996    24160      182      142        0     4629        6 4 6 46 
Fix precice: step 11750 window 5 iteration 8 repeat (re-sample)
   11750 2.8588100000000001    24203      217      157        6     4560        7 4 7 47 
Fix precice: step 12000 window 5 iteration 9 repeat (re-sample)
   12000 2.9243899999999998    24323        0        0        6     4521        7 4 8 48 
Fix precice: step 12250 window 5 iteration 10 repeat (re-sample)
   12250 2.9889399999999999    24274      183      147        3     4545        6 4 9 49 
Fix precice: step 12500 window 5 iteration 1 complete
   12500 3.0562769999999997    24287      190      144        5     4617        7 5 0 50 
Fix precice: step 12750 window 6 iteration 2 repeat (re-sample)
   12750 3.1174309999999998    24454      182      131        5     4614        7 5 1 51 
Fix precice: step 13000 window 6 iteration 3 repeat (re-sample)
   13000 3.1813309999999997    24399        0        0       12     4593        6 5 2 52 
Fix precice: step 13250 window 6 iteration 4 repeat (re-sample)
   13250 3.2435459999999998    24384      184      142        5     4596        6 5 3 53 
Fix precice: step 13500 window 6 iteration 5 repeat (re-sample)
   13500 3.308875    24452      190      141        3     4632        6 5 4 54 
Fix precice: step 13750 window 6 iteration 6 repeat (re-sample)
   13750 3.376477    24581      209      152        6     4656        6 5 5 55 
Fix precice: step 14000 window 6 iteration 7 repeat (re-sample)
   14000 3.4403229999999998    24460        0        0        2     4650        6 5 6 56 
Fix precice: step 14250 window 6 iteration 8 repeat (re-sample)
   14250 3.503536    24450      193      155        2     4698        6 5 7 57 
Fix precice: step 14500 window 6 iteration 9 repeat (re-sample)
   14500 3.565337    24525      207      161        7     4704        6 5 8 58 
Fix precice: step 14750 window 6 iteration 10 repeat (re-sample)
   14750 3.6327509999999998    24526      199      156        3     4722        6 5 9 59 
Fix precice: step 15000 window 6 iteration 1 complete
   15000 3.695122    24591        0        0        1     4665        7 6 0 60 
Fix precice: step 15250 window 7 iteration 2 repeat (re-sample)
   15250 3.761136    24527      177      129        5     4710        6 6 1 61 
Fix precice: step 15500 window 7 iteration 3 repeat (re-sample)
   15500 3.825361    24551      209      146        4     4755        6 6 2 62 
Fix precice: step 15750 window 7 iteration 4 repeat (re-sample)
   15750 3.8894459999999995    24706      198      149        4     4827        6 6 3 63 
Fix precice: step 16000 window 7 iteration 5 repeat (re-sample)
   16000 3.9535869999999997    24608        0        0        8     4872        7 6 4 64 
Fix precice: step 16250 window 7 iteration 6 repeat (re-sample)
   16250 4.0167349999999997    24564      191      152        5     4908        8 6 5 65 
Fix precice: step 16500 window 7 iteration 7 repeat (re-sample)
   16500 4.0820289999999995    24469      178      132       10     4896        8 6 6 66 
Fix precice: step 16750 window 7 iteration 8 repeat (re-sample)
   16750 4.1465519999999998    24567      202      152        4     4779        7 6 7 67 
Fix precice: step 17000 window 7 iteration 9 repeat (re-sample)
   17000 4.2169689999999997    24505        0        0        6     4809        6 6 8 68 
Fix precice: step 17250 window 7 iteration 10 repeat (re-sample)
   17250 4.283423    24475      196      161        4     4827        7 6 9 69 
Fix precice: step 17500 window 7 iteration 1 complete
   17500 4.3509389999999994    24365      166      125        2     4797        6 7 0 70 
Fix precice: step 17750 window 8 iteration 2 repeat (re-sample)
   17750 4.4216069999999998    24391      171      130        4     4803        7 7 1 71 
Fix precice: step 18000 window 8 iteration 3 repeat (re-sample)
   18000 4.4940579999999999    24357        0        0        4     4776        7 7 2 72 
Fix precice: step 18250 window 8 iteration 4 repeat (re-sample)
   18250 4.5617339999999995    24395      196      163        5     4749        6 7 3 73 
Fix precice: step 18500 window 8 iteration 5 repeat (re-sample)
   18500 4.6329500000000001    24373      200      154        3     4761        7 7 4 74 
Fix precice: step 18750 window 8 iteration 6 repeat (re-sample)
   18750 4.7027169999999998    24437      221      165        8     4725        6 7 5 75 
Fix precice: step 19000 window 8 iteration 7 repeat (re-sample)
   19000 4.772526    24466        0        0        7     4770        7 7 6 76 
Fix precice: step 19250 window 8 iteration 8 repeat (re-sample)
   19250 4.8404220000000002    24509      197      158        3     4770        6 7 7 77 
Fix precice: step 19500 window 8 iteration 9 repeat (re-sample)
   19500 4.9075420000000003    24363      212      164        3     4758        7 7 8 78 
Fix precice: step 19750 window 8 iteration 10 repeat (re-sample)
   19750 4.9742939999999995    24418      189      150        2     4710        6 7 9 79 
Fix precice: step 20000 window 8 iteration 1 complete
Fix precice: coupling finished at step 20000, stopping run
   20000 5.0411989999999998    24411        0        0        3     4755        7 8 0 80 
Loop time of 5.04122 on 4 procs for 20000 steps with 24411 particles
Performance: 3967.297 timesteps/s, 96.846 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.13756    | 0.63039    | 1.0092     |  46.5 | 12.50
Coll    | 0.050502   | 0.36515    | 0.66226    |  40.7 |  7.24
Sort    | 0.028424   | 0.14869    | 0.23807    |  23.5 |  2.95
Comm    | 0.05918    | 0.070756   | 0.079505   |   3.2 |  1.40
Modify  | 1.7758     | 2.358      | 2.8344     |  28.9 | 46.77
Output  | 0.003904   | 0.0043468  | 0.004737   |   0.5 |  0.09
MPI Sync| 0.20537    | 1.4589     | 2.9828     |  95.9 | 28.94
Other   |            | 0.005      |            |       |  0.10

Particle moves    = 466937075 (467M)
Cells touched     = 492525900 (493M)
Particle comms    = 303062 (0.303M)
Boundary collides = 54986 (55K)
Boundary exits    = 218139 (0.218M)
SurfColl checks   = 8275815 (8.28M)
SurfColl occurs   = 100132 (0.1M)
Surf reactions    = 0 (0K)
Collide attempts  = 3442512 (3.44M)
Collide occurs    = 2675307 (2.68M)
Reactions         = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 2.3156e+07
Particle-moves/step: 23346.9
Cell-touches/particle/step: 1.0548
Particle comm iterations/step: 1.00005
Particle fraction communicated: 0.000649042
Particle fraction colliding with boundary: 0.000117759
Particle fraction exiting boundary: 0.00046717
Surface-checks/particle/step: 0.0177236
Surface-collisions/particle/step: 0.000214444
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0.00737254
Collisions/particle/step: 0.00572948
Reactions/particle/step: 0

Particles: 6102.75 ave 9798 max 1578 min
Histogram: 1 0 0 1 0 0 0 0 1 1
Cells:      1188.75 ave 2589 max 195 min
Histogram: 1 1 0 0 0 1 0 0 0 1
GhostCell: 112.25 ave 202 max 33 min
Histogram: 1 0 1 0 0 0 1 0 0 1
EmptyCell: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
Surfs:    50 ave 50 max 50 min
Histogram: 4 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
