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
  CPU time = 0.000245 secs
  create/ghost percent = 64.898 35.102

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
  CPU time = 0.000292 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 25.3425 25.3425 0.684932 40.411 8.21918 24.6575 0
  surf2grid time = 0.000118 secs
  map/comm1/comm2/comm3/comm4/split percent = 40.678 11.8644 8.47458 7.62712 7.62712 14.4068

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
  CPU time = 0.000387 secs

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
     250 0.019739000000000007    18049       70       53        3     1638        2 0 1 1 
Fix precice: step 500 window 1 iteration 3 repeat (re-sample)
     500 0.047214000000000006    17715       73       57        2     2931        3 0 2 2 
Fix precice: step 750 window 1 iteration 4 repeat (re-sample)
     750 0.080546000000000006    17619       91       73        2     3576        4 0 3 3 
Fix precice: step 1000 window 1 iteration 5 repeat (re-sample)
    1000 0.11946800000000002    17981        0        0        3     3609        5 0 4 4 
Fix precice: step 1250 window 1 iteration 6 repeat (re-sample)
    1250 0.16690000000000002    18632       91       63        7     3435        6 0 5 5 
Fix precice: step 1500 window 1 iteration 7 repeat (re-sample)
    1500 0.21813900000000006    19248      127       94        2     3321        6 0 6 6 
Fix precice: step 1750 window 1 iteration 8 repeat (re-sample)
    1750 0.27577700000000005    19614      139      110        5     3264        6 0 7 7 
Fix precice: step 2000 window 1 iteration 9 repeat (re-sample)
    2000 0.33630400000000005    19858        0        0        2     3273        6 0 8 8 
Fix precice: step 2250 window 1 iteration 10 repeat (re-sample)
    2250 0.40091900000000003    20274      127      101        6     3405        6 0 9 9 
Fix precice: step 2500 window 1 iteration 1 complete
    2500 0.47015200000000001    20668      146      111        3     3549        6 1 0 10 
Fix precice: step 2750 window 2 iteration 2 repeat (re-sample)
    2750 0.53951800000000005    21151      163      124        3     3642        6 1 1 11 
Fix precice: step 3000 window 2 iteration 3 repeat (re-sample)
    3000 0.60900200000000004    21541        0        0        5     3744        7 1 2 12 
Fix precice: step 3250 window 2 iteration 4 repeat (re-sample)
    3250 0.66952800000000001    21926      153      130        2     3849        6 1 3 13 
Fix precice: step 3500 window 2 iteration 5 repeat (re-sample)
    3500 0.734846    22260      164      122        7     3990        7 1 4 14 
Fix precice: step 3750 window 2 iteration 6 repeat (re-sample)
    3750 0.79616700000000007    22482      177      141        5     4083        6 1 5 15 
Fix precice: step 4000 window 2 iteration 7 repeat (re-sample)
    4000 0.85930800000000007    22604        0        0        8     4125        7 1 6 16 
Fix precice: step 4250 window 2 iteration 8 repeat (re-sample)
    4250 0.91929200000000011    22764      174      139        7     4188        8 1 7 17 
Fix precice: step 4500 window 2 iteration 9 repeat (re-sample)
    4500 0.98299100000000006    22915      199      156        7     4242        7 1 8 18 
Fix precice: step 4750 window 2 iteration 10 repeat (re-sample)
    4750 1.0461499999999999    23049      179      119        6     4317        7 1 9 19 
Fix precice: step 5000 window 2 iteration 1 complete
    5000 1.1119299999999999    23232        0        0        7     4371        8 2 0 20 
Fix precice: step 5250 window 3 iteration 2 repeat (re-sample)
    5250 1.201695    23349      164      129        6     4395        7 2 1 21 
Fix precice: step 5500 window 3 iteration 3 repeat (re-sample)
    5500 1.2770239999999999    23483      207      159       14     4443        7 2 2 22 
Fix precice: step 5750 window 3 iteration 4 repeat (re-sample)
    5750 1.3379969999999999    23748      208      153        4     4431        7 2 3 23 
Fix precice: step 6000 window 3 iteration 5 repeat (re-sample)
    6000 1.4030449999999999    23800        0        0        3     4458        6 2 4 24 
Fix precice: step 6250 window 3 iteration 6 repeat (re-sample)
    6250 1.4722299999999999    23679      183      155        2     4518        6 2 5 25 
Fix precice: step 6500 window 3 iteration 7 repeat (re-sample)
    6500 1.5366839999999999    23789      205      172        8     4491        6 2 6 26 
Fix precice: step 6750 window 3 iteration 8 repeat (re-sample)
    6750 1.602622    23855      189      141        5     4512        7 2 7 27 
Fix precice: step 7000 window 3 iteration 9 repeat (re-sample)
    7000 1.6684859999999999    23885        0        0        5     4446        8 2 8 28 
Fix precice: step 7250 window 3 iteration 10 repeat (re-sample)
    7250 1.7300899999999999    23879      193      153        4     4461        7 2 9 29 
Fix precice: step 7500 window 3 iteration 1 complete
    7500 1.7909219999999999    23792      151      117        2     4536        7 3 0 30 
Fix precice: step 7750 window 4 iteration 2 repeat (re-sample)
    7750 1.853078    23963      212      168        5     4554        7 3 1 31 
Fix precice: step 8000 window 4 iteration 3 repeat (re-sample)
    8000 1.9181519999999999    23889        0        0        4     4587        7 3 2 32 
Fix precice: step 8250 window 4 iteration 4 repeat (re-sample)
    8250 1.982718    23886      185      150        5     4578        7 3 3 33 
Fix precice: step 8500 window 4 iteration 5 repeat (re-sample)
    8500 2.046783    23920      193      151        4     4599        6 3 4 34 
Fix precice: step 8750 window 4 iteration 6 repeat (re-sample)
    8750 2.1142470000000002    24005      201      147        6     4611        7 3 5 35 
Fix precice: step 9000 window 4 iteration 7 repeat (re-sample)
    9000 2.1798649999999999    24108        0        0        5     4707        7 3 6 36 
Fix precice: step 9250 window 4 iteration 8 repeat (re-sample)
    9250 2.2415690000000001    24179      194      154        7     4632        7 3 7 37 
Fix precice: step 9500 window 4 iteration 9 repeat (re-sample)
    9500 2.3047800000000001    24308      192      153        8     4659        7 3 8 38 
Fix precice: step 9750 window 4 iteration 10 repeat (re-sample)
    9750 2.3680410000000003    24371      196      144        4     4692        7 3 9 39 
Fix precice: step 10000 window 4 iteration 1 complete
   10000 2.4337120000000003    24297        0        0        6     4644        8 4 0 40 
Fix precice: step 10250 window 5 iteration 2 repeat (re-sample)
   10250 2.4958110000000002    24216      192      153        4     4701        7 4 1 41 
Fix precice: step 10500 window 5 iteration 3 repeat (re-sample)
   10500 2.560149    24245      191      144        6     4665        8 4 2 42 
Fix precice: step 10750 window 5 iteration 4 repeat (re-sample)
   10750 2.6228600000000002    24143      199      153        7     4632        7 4 3 43 
Fix precice: step 11000 window 5 iteration 5 repeat (re-sample)
   11000 2.6843620000000001    24151        0        0        6     4614        7 4 4 44 
Fix precice: step 11250 window 5 iteration 6 repeat (re-sample)
   11250 2.744008    24172      175      140        6     4623        7 4 5 45 
Fix precice: step 11500 window 5 iteration 7 repeat (re-sample)
   11500 2.8105230000000003    24183      203      151        3     4611        8 4 6 46 
Fix precice: step 11750 window 5 iteration 8 repeat (re-sample)
   11750 2.8751570000000002    24027      199      149        6     4554        7 4 7 47 
Fix precice: step 12000 window 5 iteration 9 repeat (re-sample)
   12000 2.9411020000000003    24106        0        0        8     4566        7 4 8 48 
Fix precice: step 12250 window 5 iteration 10 repeat (re-sample)
   12250 3.005471    24139      166      133        1     4551        7 4 9 49 
Fix precice: step 12500 window 5 iteration 1 complete
   12500 3.0754280000000001    24220      198      140        0     4530        7 5 0 50 
Fix precice: step 12750 window 6 iteration 2 repeat (re-sample)
   12750 3.1402940000000004    24279      219      143        2     4593        6 5 1 51 
Fix precice: step 13000 window 6 iteration 3 repeat (re-sample)
   13000 3.2064970000000002    24342        0        0        4     4635        7 5 2 52 
Fix precice: step 13250 window 6 iteration 4 repeat (re-sample)
   13250 3.2706440000000003    24350      217      171        2     4659        6 5 3 53 
Fix precice: step 13500 window 6 iteration 5 repeat (re-sample)
   13500 3.333793    24449      181      129        4     4785        6 5 4 54 
Fix precice: step 13750 window 6 iteration 6 repeat (re-sample)
   13750 3.3970750000000001    24425      184      126        3     4800        6 5 5 55 
Fix precice: step 14000 window 6 iteration 7 repeat (re-sample)
   14000 3.4584960000000002    24419        0        0        5     4746        7 5 6 56 
Fix precice: step 14250 window 6 iteration 8 repeat (re-sample)
   14250 3.5228100000000002    24408      199      165        5     4776        7 5 7 57 
Fix precice: step 14500 window 6 iteration 9 repeat (re-sample)
   14500 3.5898280000000002    24308      189      132        3     4755        6 5 8 58 
Fix precice: step 14750 window 6 iteration 10 repeat (re-sample)
   14750 3.6530870000000002    24445      200      160        5     4755        6 5 9 59 
Fix precice: step 15000 window 6 iteration 1 complete
   15000 3.71943    24444        0        0        1     4659        6 6 0 60 
Fix precice: step 15250 window 7 iteration 2 repeat (re-sample)
   15250 3.7823260000000003    24478      185      150        8     4665        6 6 1 61 
Fix precice: step 15500 window 7 iteration 3 repeat (re-sample)
   15500 3.8435350000000001    24449      193      139        2     4704        7 6 2 62 
Fix precice: step 15750 window 7 iteration 4 repeat (re-sample)
   15750 3.9081490000000003    24545      194      141        5     4665        7 6 3 63 
Fix precice: step 16000 window 7 iteration 5 repeat (re-sample)
   16000 3.9735830000000001    24477        0        0        2     4773        6 6 4 64 
Fix precice: step 16250 window 7 iteration 6 repeat (re-sample)
   16250 4.0372519999999996    24475      209      166        4     4788        7 6 5 65 
Fix precice: step 16500 window 7 iteration 7 repeat (re-sample)
   16500 4.1007239999999996    24438      213      159        5     4746        7 6 6 66 
Fix precice: step 16750 window 7 iteration 8 repeat (re-sample)
   16750 4.1673589999999994    24465      184      136        6     4818        7 6 7 67 
Fix precice: step 17000 window 7 iteration 9 repeat (re-sample)
   17000 4.2331529999999997    24297        0        0        3     4779        8 6 8 68 
Fix precice: step 17250 window 7 iteration 10 repeat (re-sample)
   17250 4.2956240000000001    24254      208      169        6     4767        7 6 9 69 
Fix precice: step 17500 window 7 iteration 1 complete
   17500 4.360093    24320      164      122        1     4773        6 7 0 70 
Fix precice: step 17750 window 8 iteration 2 repeat (re-sample)
   17750 4.425376    24335      183      136        5     4713        7 7 1 71 
Fix precice: step 18000 window 8 iteration 3 repeat (re-sample)
   18000 4.4876139999999998    24250        0        0        4     4683        6 7 2 72 
Fix precice: step 18250 window 8 iteration 4 repeat (re-sample)
   18250 4.5517059999999994    24187      177      135        4     4656        6 7 3 73 
Fix precice: step 18500 window 8 iteration 5 repeat (re-sample)
   18500 4.6198920000000001    24331      206      161        8     4671        7 7 4 74 
Fix precice: step 18750 window 8 iteration 6 repeat (re-sample)
   18750 4.6840729999999997    24317      222      175        2     4698        6 7 5 75 
Fix precice: step 19000 window 8 iteration 7 repeat (re-sample)
   19000 4.7452860000000001    24456        0        0        6     4638        7 7 6 76 
Fix precice: step 19250 window 8 iteration 8 repeat (re-sample)
   19250 4.8082669999999998    24516      205      165        7     4695        7 7 7 77 
Fix precice: step 19500 window 8 iteration 9 repeat (re-sample)
   19500 4.8718759999999994    24511      193      142        6     4689        6 7 8 78 
Fix precice: step 19750 window 8 iteration 10 repeat (re-sample)
   19750 4.9383019999999993    24481      216      164        1     4698        6 7 9 79 
Fix precice: step 20000 window 8 iteration 1 complete
Fix precice: coupling finished at step 20000, stopping run
   20000 5.0050739999999996    24507        1        1        1     4725        6 8 0 80 
Loop time of 5.00509 on 4 procs for 20000 steps with 24507 particles
Performance: 3995.933 timesteps/s, 97.928 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.13264    | 0.61588    | 0.98186    |  46.2 | 12.31
Coll    | 0.051892   | 0.35837    | 0.65454    |  40.7 |  7.16
Sort    | 0.025074   | 0.14425    | 0.23265    |  23.7 |  2.88
Comm    | 0.059379   | 0.072958   | 0.083657   |   3.6 |  1.46
Modify  | 1.7769     | 2.3507     | 2.8249     |  28.8 | 46.97
Output  | 0.003683   | 0.00414    | 0.004517   |   0.5 |  0.08
MPI Sync| 0.21944    | 1.4559     | 2.9523     |  94.9 | 29.09
Other   |            | 0.00289    |            |       |  0.06

Particle moves    = 465810414 (466M)
Cells touched     = 491299610 (491M)
Particle comms    = 302727 (0.303M)
Boundary collides = 54938 (54.9K)
Boundary exits    = 218189 (0.218M)
SurfColl checks   = 8211931 (8.21M)
SurfColl occurs   = 100008 (0.1M)
Surf reactions    = 0 (0K)
Collide attempts  = 3438678 (3.44M)
Collide occurs    = 2672167 (2.67M)
Reactions         = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 2.32668e+07
Particle-moves/step: 23290.5
Cell-touches/particle/step: 1.05472
Particle comm iterations/step: 1.00025
Particle fraction communicated: 0.000649893
Particle fraction colliding with boundary: 0.000117941
Particle fraction exiting boundary: 0.000468407
Surface-checks/particle/step: 0.0176293
Surface-collisions/particle/step: 0.000214697
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0.00738214
Collisions/particle/step: 0.0057366
Reactions/particle/step: 0

Particles: 6126.75 ave 10008 max 1554 min
Histogram: 1 0 0 1 0 0 0 0 1 1
Cells:      1181.25 ave 2610 max 138 min
Histogram: 1 1 0 0 0 1 0 0 0 1
GhostCell: 102.75 ave 185 max 32 min
Histogram: 1 0 1 0 0 1 0 0 0 1
EmptyCell: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
Surfs:    50 ave 50 max 50 min
Histogram: 4 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
