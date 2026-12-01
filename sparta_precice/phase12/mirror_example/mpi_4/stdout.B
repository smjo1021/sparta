SPARTA (27 Aug 2026)
Running on 1 MPI task(s)
Created orthogonal box = (-0.2 0 -0.5) to (0.65 0.4 0.5)
Created 450 child grid cells
  CPU time = 0.000119 secs
  create/ghost percent = 73.1092 26.8908
Reading surface file ...
  50 lines
  0 0.3048 xlo xhi
  0 0.1524 ylo yhi
  0 0 zlo zhi
  0.00957368 min line length
  21 0 = cells overlapping surfs, overlap cells with unmarked corner pts
  390 39 21 = cells outside/inside/overlapping surfs
  21 = surf cells with 1,2,etc splits
  0.303541063193296 0.303541063193294 = cell-wise and global flow volume
  CPU time = 0.000189 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 26.9841 20.6349 1.0582 42.328 8.99471 13.7566 0
  surf2grid time = 8e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 26.25 22.5 15 5 6.25 20
Custom surf attributes set = 0
Custom surf attributes set = 50
(0) 17:52:35 [impl::ParticipantImpl]:184 in configure: [0mThis is preCICE version 3.5.0
(0) 17:52:35 [impl::ParticipantImpl]:185 in configure: [0mRevision info: no-info [git failed to run]
(0) 17:52:35 [impl::ParticipantImpl]:204 in configure: [0mBuild type: Release (without debug log)
(0) 17:52:35 [impl::ParticipantImpl]:206 in configure: [0mWorking directory "/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice/phase12/mirror_example/mpi_4"
(0) 17:52:35 [impl::ParticipantImpl]:210 in configure: [0mConfiguring preCICE with configuration "precice-config-mirror.xml"
(0) 17:52:35 [impl::ParticipantImpl]:211 in configure: [0mI am participant "SPARTA-B"
Fix precice: participant SPARTA-B, mesh Mesh-B, preCICE 3.5.0;no-info [git failed to run];PRECICE_FEATURE_MPI_COMMUNICATION=Y;PRECICE_FEATURE_PETSC_MAPPING=Y;PRECICE_FEATURE_GINKGO_MAPPING=Y;PRECICE_FEATURE_PYTHON_ACTIONS=Y;PRECICE_BINDINGS_C=Y;PRECICE_BINDINGS_FORTRAN=Y;CXX=AppleClang;CXXFLAGS= -O3 -DNDEBUG;LDFLAGS=
Creating particles ...
Created 18416 particles
  CPU time = 0.001086 secs
Fix precice: registered 50 vertices on mesh Mesh-B (2-d)
(0) 17:52:35 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(0) 17:52:35 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(0) 17:52:35 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(0) 17:52:35 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(0) 17:52:35 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(0) 17:52:35 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(0) 17:52:35 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(0) 17:52:35 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(0) 17:52:35 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(0) 17:52:35 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(0) 17:52:35 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 50
(0) 17:52:35 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 17:52:35 [impl::ParticipantImpl]:297 in initialize: [0mtime-window 1 (max: 8), t 0, Dt 1, max-dt 1
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 3.125 3.125 3.125
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.0896454 0.0896454 0.0896454
  total     (ave,min,max) = 4.73359 4.73359 4.73359
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel 
       0            0    18416        0        0        0      450        1 
(0) 17:52:35 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 17:52:35 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 17:52:35 [impl::ParticipantImpl]:458 in advance: [0mtime-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 250 window 1 iteration 1 complete
     250     0.054185    18062      146      100       18     1596        2 
(0) 17:52:35 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 17:52:35 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 17:52:35 [impl::ParticipantImpl]:458 in advance: [0mtime-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 500 window 2 iteration 1 complete
     500     0.112461    18675      179      126       12     2250        3 
(0) 17:52:35 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 17:52:35 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 17:52:35 [impl::ParticipantImpl]:458 in advance: [0mtime-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 750 window 3 iteration 1 complete
     750     0.180532    20483      207      152       18     2415        4 
(0) 17:52:36 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 17:52:36 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 17:52:36 [impl::ParticipantImpl]:458 in advance: [0mtime-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 1000 window 4 iteration 1 complete
    1000     0.255076    21912        0        0       20     2619        5 
(0) 17:52:36 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 17:52:36 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 17:52:36 [impl::ParticipantImpl]:458 in advance: [0mtime-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 1250 window 5 iteration 1 complete
    1250     0.336065    22965      267      187       21     3015        6 
(0) 17:52:36 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 17:52:36 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 17:52:36 [impl::ParticipantImpl]:458 in advance: [0mtime-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 1500 window 6 iteration 1 complete
    1500     0.424352    23902      303      232       14     3354        7 
(0) 17:52:36 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 17:52:36 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 17:52:36 [impl::ParticipantImpl]:458 in advance: [0mtime-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 1750 window 7 iteration 1 complete
    1750     0.517451    24597      296      210       20     3504        7 
(0) 17:52:36 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 17:52:36 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 17:52:36 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
Fix precice: step 2000 window 8 iteration 1 complete
(0) 17:52:36 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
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
Gas reactions     = 0 (0K)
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
Surface-reactions/particle/step: 0
Collision-attempts/particle/step: 0.0101795
Collisions/particle/step: 0.00741643
Gas-reactions/particle/step: 0

Particles: 25251 ave 25251 max 25251 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Cells:     3657 ave 3657 max 3657 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Surfs:     50 ave 50 max 50 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
