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
  CPU time = 0.000135 secs
  create/ghost percent = 71.1111 28.8889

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
  CPU time = 0.000184 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 26.087 25.5435 1.63043 36.9565 9.78261 15.2174 0
  surf2grid time = 6.8e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 33.8235 8.82353 16.1765 5.88235 7.35294 20.5882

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
  CPU time = 0.001078 secs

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
  particles (ave,min,max) = 3.125 3.125 3.125
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.0896454 0.0896454 0.0896454
  total     (ave,min,max) = 4.73359 4.73359 4.73359
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel f_2[2] f_2[3] f_2[4] 
       0 0    18416        0        0        0      450        1 0 0 0 
Fix precice: step 250 window 1 iteration 2 repeat (re-sample)
     250 0.053916999999999993    18111       54       42        0     1638        2 0 1 1 
Fix precice: step 500 window 1 iteration 3 repeat (re-sample)
     500 0.11107299999999998    17751       82       59        6     2946        3 0 2 2 
Fix precice: step 750 window 1 iteration 4 repeat (re-sample)
     750 0.17888499999999996    17640       95       71        6     3489        4 0 3 3 
Fix precice: step 1000 window 1 iteration 5 repeat (re-sample)
    1000 0.25248899999999996    18141        0        0        3     3504        5 0 4 4 
Fix precice: step 1250 window 1 iteration 6 repeat (re-sample)
    1250 0.33102599999999993    18828      107       95        8     3378        6 0 5 5 
Fix precice: step 1500 window 1 iteration 7 repeat (re-sample)
    1500 0.41749799999999992    19276      114       91        0     3297        6 0 6 6 
Fix precice: step 1750 window 1 iteration 8 repeat (re-sample)
    1750 0.51053999999999999    19660      128       94        4     3264        6 0 7 7 
Fix precice: step 2000 window 1 iteration 9 repeat (re-sample)
    2000 0.60810900000000001    19963        0        0        3     3309        7 0 8 8 
Fix precice: step 2250 window 1 iteration 10 repeat (re-sample)
    2250 0.70879099999999995    20281      142      113        3     3363        7 0 9 9 
Fix precice: step 2500 window 1 iteration 1 complete
    2500 0.81250899999999993    20753      153      112        5     3522        7 1 0 10 
Fix precice: step 2750 window 2 iteration 2 repeat (re-sample)
    2750 0.91828899999999991    21153      162      122        4     3636        6 1 1 11 
Fix precice: step 3000 window 2 iteration 3 repeat (re-sample)
    3000 1.027164    21731        0        0        3     3792        6 1 2 12 
Fix precice: step 3250 window 2 iteration 4 repeat (re-sample)
    3250 1.135284    22132      182      145        3     3963        6 1 3 13 
Fix precice: step 3500 window 2 iteration 5 repeat (re-sample)
    3500 1.26728    22413      172      130        4     4053        6 1 4 14 
Fix precice: step 3750 window 2 iteration 6 repeat (re-sample)
    3750 1.3795119999999998    22558      184      127        7     4167        6 1 5 15 
Fix precice: step 4000 window 2 iteration 7 repeat (re-sample)
    4000 1.491298    22844        0        0        6     4230        6 1 6 16 
Fix precice: step 4250 window 2 iteration 8 repeat (re-sample)
    4250 1.6020269999999999    23076      148      125        9     4248        7 1 7 17 
Fix precice: step 4500 window 2 iteration 9 repeat (re-sample)
    4500 1.71384    23203      187      149        7     4311        8 1 8 18 
Fix precice: step 4750 window 2 iteration 10 repeat (re-sample)
    4750 1.827861    23348      190      145        6     4389        7 1 9 19 
Fix precice: step 5000 window 2 iteration 1 complete
    5000 1.9424980000000001    23422        0        0        6     4437        6 2 0 20 
Fix precice: step 5250 window 3 iteration 2 repeat (re-sample)
    5250 2.056171    23454      190      142        5     4449        6 2 1 21 
Fix precice: step 5500 window 3 iteration 3 repeat (re-sample)
    5500 2.1706459999999996    23591      161      127        4     4512        7 2 2 22 
Fix precice: step 5750 window 3 iteration 4 repeat (re-sample)
    5750 2.2855559999999997    23595      183      124        9     4503        8 2 3 23 
Fix precice: step 6000 window 3 iteration 5 repeat (re-sample)
    6000 2.3997839999999995    23635        0        0        5     4452        7 2 4 24 
Fix precice: step 6250 window 3 iteration 6 repeat (re-sample)
    6250 2.5128019999999998    23714      179      137        9     4545        7 2 5 25 
Fix precice: step 6500 window 3 iteration 7 repeat (re-sample)
    6500 2.6279440000000003    23629      174      126        6     4587        7 2 6 26 
Fix precice: step 6750 window 3 iteration 8 repeat (re-sample)
    6750 2.7433209999999999    23692      194      146        8     4566        8 2 7 27 
Fix precice: step 7000 window 3 iteration 9 repeat (re-sample)
    7000 2.8581300000000001    23714        0        0        3     4596        7 2 8 28 
Fix precice: step 7250 window 3 iteration 10 repeat (re-sample)
    7250 2.9713240000000001    23872      176      143        7     4575        7 2 9 29 
Fix precice: step 7500 window 3 iteration 1 complete
    7500 3.0860880000000002    23890      176      131        6     4566        7 3 0 30 
Fix precice: step 7750 window 4 iteration 2 repeat (re-sample)
    7750 3.2017049999999996    23891      182      132        4     4488        7 3 1 31 
Fix precice: step 8000 window 4 iteration 3 repeat (re-sample)
    8000 3.3181269999999996    23868        0        0        4     4488        6 3 2 32 
Fix precice: step 8250 window 4 iteration 4 repeat (re-sample)
    8250 3.4330129999999999    24029      182      143        5     4542        7 3 3 33 
Fix precice: step 8500 window 4 iteration 5 repeat (re-sample)
    8500 3.5476580000000002    24092      179      135        3     4611        6 3 4 34 
Fix precice: step 8750 window 4 iteration 6 repeat (re-sample)
    8750 3.6625589999999999    24096      192      136        2     4677        7 3 5 35 
Fix precice: step 9000 window 4 iteration 7 repeat (re-sample)
    9000 3.7772220000000001    24122        0        0        7     4707        8 3 6 36 
Fix precice: step 9250 window 4 iteration 8 repeat (re-sample)
    9250 3.8911220000000002    24009      183      148        1     4632        7 3 7 37 
Fix precice: step 9500 window 4 iteration 9 repeat (re-sample)
    9500 4.0068459999999995    24066      171      120        7     4650        7 3 8 38 
Fix precice: step 9750 window 4 iteration 10 repeat (re-sample)
    9750 4.1220869999999996    24087      197      148        6     4677        7 3 9 39 
Fix precice: step 10000 window 4 iteration 1 complete
   10000 4.2389779999999995    24165        0        0        5     4641        6 4 0 40 
Fix precice: step 10250 window 5 iteration 2 repeat (re-sample)
   10250 4.3645420000000001    24138      166      134        7     4704        7 4 1 41 
Fix precice: step 10500 window 5 iteration 3 repeat (re-sample)
   10500 4.482723    24155      202      155        7     4716        7 4 2 42 
Fix precice: step 10750 window 5 iteration 4 repeat (re-sample)
   10750 4.6025779999999994    24160      200      155        9     4740        6 4 3 43 
Fix precice: step 11000 window 5 iteration 5 repeat (re-sample)
   11000 4.7217899999999995    24104        0        0        7     4707        6 4 4 44 
Fix precice: step 11250 window 5 iteration 6 repeat (re-sample)
   11250 4.8401429999999994    24090      183      151        1     4719        7 4 5 45 
Fix precice: step 11500 window 5 iteration 7 repeat (re-sample)
   11500 4.9588919999999996    24126      229      178        8     4674        6 4 6 46 
Fix precice: step 11750 window 5 iteration 8 repeat (re-sample)
   11750 5.0781359999999998    24243      188      138        3     4650        6 4 7 47 
Fix precice: step 12000 window 5 iteration 9 repeat (re-sample)
   12000 5.1981999999999999    24114        0        0        3     4557        7 4 8 48 
Fix precice: step 12250 window 5 iteration 10 repeat (re-sample)
   12250 5.3155859999999997    24013      173      144        8     4497        6 4 9 49 
Fix precice: step 12500 window 5 iteration 1 complete
   12500 5.4327119999999995    23904      193      149        8     4476        6 5 0 50 
Fix precice: step 12750 window 6 iteration 2 repeat (re-sample)
   12750 5.5513940000000002    23907      194      142        5     4494        7 5 1 51 
Fix precice: step 13000 window 6 iteration 3 repeat (re-sample)
   13000 5.6708959999999999    23913        0        0        3     4509        7 5 2 52 
Fix precice: step 13250 window 6 iteration 4 repeat (re-sample)
   13250 5.7884069999999994    23963      163      130       10     4551        7 5 3 53 
Fix precice: step 13500 window 6 iteration 5 repeat (re-sample)
   13500 5.9066809999999998    24044      185      130        5     4521        6 5 4 54 
Fix precice: step 13750 window 6 iteration 6 repeat (re-sample)
   13750 6.0261819999999995    24131      211      160        3     4644        7 5 5 55 
Fix precice: step 14000 window 6 iteration 7 repeat (re-sample)
   14000 6.1468189999999998    24147        0        0        3     4653        7 5 6 56 
Fix precice: step 14250 window 6 iteration 8 repeat (re-sample)
   14250 6.264653    24208      182      146        5     4713        6 5 7 57 
Fix precice: step 14500 window 6 iteration 9 repeat (re-sample)
   14500 6.3839689999999996    24210      214      153        8     4647        6 5 8 58 
Fix precice: step 14750 window 6 iteration 10 repeat (re-sample)
   14750 6.5033789999999998    24111      194      137        4     4560        6 5 9 59 
Fix precice: step 15000 window 6 iteration 1 complete
   15000 6.6224509999999999    24002        0        0        2     4590        6 6 0 60 
Fix precice: step 15250 window 7 iteration 2 repeat (re-sample)
   15250 6.7399109999999993    24084      162      129        6     4581        6 6 1 61 
Fix precice: step 15500 window 7 iteration 3 repeat (re-sample)
   15500 6.8596360000000001    24176      171      115        5     4551        7 6 2 62 
Fix precice: step 15750 window 7 iteration 4 repeat (re-sample)
   15750 6.9792109999999994    24213      194      138        6     4545        7 6 3 63 
Fix precice: step 16000 window 7 iteration 5 repeat (re-sample)
   16000 7.0983549999999997    24188        0        0        7     4629        7 6 4 64 
Fix precice: step 16250 window 7 iteration 6 repeat (re-sample)
   16250 7.2150259999999999    24202      181      148        4     4689        8 6 5 65 
Fix precice: step 16500 window 7 iteration 7 repeat (re-sample)
   16500 7.3325059999999995    24262      216      163        3     4638        7 6 6 66 
Fix precice: step 16750 window 7 iteration 8 repeat (re-sample)
   16750 7.4496769999999994    24357      176      135        7     4677        6 6 7 67 
Fix precice: step 17000 window 7 iteration 9 repeat (re-sample)
   17000 7.5690939999999998    24397        0        0        5     4719        6 6 8 68 
Fix precice: step 17250 window 7 iteration 10 repeat (re-sample)
   17250 7.6853239999999996    24326      180      142        5     4665        6 6 9 69 
Fix precice: step 17500 window 7 iteration 1 complete
   17500 7.8033139999999994    24304      206      169        3     4641        7 7 0 70 
Fix precice: step 17750 window 8 iteration 2 repeat (re-sample)
   17750 7.9212559999999996    24417      183      133        8     4626        6 7 1 71 
Fix precice: step 18000 window 8 iteration 3 repeat (re-sample)
   18000 8.0409389999999998    24338        0        0        7     4707        7 7 2 72 
Fix precice: step 18250 window 8 iteration 4 repeat (re-sample)
   18250 8.1592409999999997    24449      199      160        4     4776        7 7 3 73 
Fix precice: step 18500 window 8 iteration 5 repeat (re-sample)
   18500 8.2794519999999991    24457      180      126        5     4755        6 7 4 74 
Fix precice: step 18750 window 8 iteration 6 repeat (re-sample)
   18750 8.4012370000000001    24518      207      165        5     4713        7 7 5 75 
Fix precice: step 19000 window 8 iteration 7 repeat (re-sample)
   19000 8.5220129999999994    24384        0        0        4     4743        6 7 6 76 
Fix precice: step 19250 window 8 iteration 8 repeat (re-sample)
   19250 8.6406320000000001    24362      184      148        7     4767        7 7 7 77 
Fix precice: step 19500 window 8 iteration 9 repeat (re-sample)
   19500 8.7606229999999989    24286      174      129        7     4782        7 7 8 78 
Fix precice: step 19750 window 8 iteration 10 repeat (re-sample)
   19750 8.8789350000000002    24201      214      162        9     4800        8 7 9 79 
Fix precice: step 20000 window 8 iteration 1 complete
Fix precice: coupling finished at step 20000, stopping run
   20000 8.9967649999999999    24201        0        0        7     4752        7 8 0 80 
Loop time of 8.99678 on 1 procs for 20000 steps with 24201 particles
Performance: 2223.018 timesteps/s, 53.799 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 2.2105     | 2.2105     | 2.2105     |   0.0 | 24.57
Coll    | 1.443      | 1.443      | 1.443      |   0.0 | 16.04
Sort    | 0.60278    | 0.60278    | 0.60278    |   0.0 |  6.70
Comm    | 0.004154   | 0.004154   | 0.004154   |   0.0 |  0.05
Modify  | 4.7273     | 4.7273     | 4.7273     |   0.0 | 52.54
Output  | 0.005372   | 0.005372   | 0.005372   |   0.0 |  0.06
MPI Sync| 0.000989   | 0.000989   | 0.000989   |   0.0 |  0.01
Other   |            | 0.002691   |            |       |  0.03

Particle moves    = 464769789 (465M)
Cells touched     = 490116298 (490M)
Particle comms    = 0 (0K)
Boundary collides = 54199 (54.2K)
Boundary exits    = 217858 (0.218M)
SurfColl checks   = 8134716 (8.13M)
SurfColl occurs   = 99304 (99.3K)
Surf reactions    = 0 (0K)
Collide attempts  = 3392738 (3.39M)
Collide occurs    = 2638557 (2.64M)
Reactions         = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 5.16596e+07
Particle-moves/step: 23238.5
Cell-touches/particle/step: 1.05454
Particle comm iterations/step: 1
Particle fraction communicated: 0
Particle fraction colliding with boundary: 0.000116615
Particle fraction exiting boundary: 0.000468744
Surface-checks/particle/step: 0.0175027
Surface-collisions/particle/step: 0.000213663
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0.00729982
Collisions/particle/step: 0.00567713
Reactions/particle/step: 0

Particles: 24201 ave 24201 max 24201 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Cells:      4752 ave 4752 max 4752 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Surfs:    50 ave 50 max 50 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
