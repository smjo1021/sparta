SPARTA (27 Aug 2026)
Running on 1 MPI task(s)
Created orthogonal box = (-0.2 0 -0.5) to (0.65 0.4 0.5)
Created 450 child grid cells
  CPU time = 0.000157 secs
  create/ghost percent = 80.2548 19.7452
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
  CPU time = 0.000175 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 25.7143 23.4286 1.71429 39.4286 9.71429 13.1429 0
  surf2grid time = 6.9e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 31.8841 10.1449 15.942 4.34783 7.24638 23.1884
Custom surf attributes set = 0
Custom surf attributes set = 50
(0) 16:28:07 [impl::ParticipantImpl]:184 in configure: [0mThis is preCICE version 3.5.0
(0) 16:28:07 [impl::ParticipantImpl]:185 in configure: [0mRevision info: no-info [git failed to run]
(0) 16:28:07 [impl::ParticipantImpl]:204 in configure: [0mBuild type: Release (without debug log)
(0) 16:28:07 [impl::ParticipantImpl]:206 in configure: [0mWorking directory "/Users/ay807100/Documents/Codebase/sparta_new/sparta_precice/phase11/mirror/run_np1"
(0) 16:28:07 [impl::ParticipantImpl]:210 in configure: [0mConfiguring preCICE with configuration "precice-config.xml"
(0) 16:28:07 [impl::ParticipantImpl]:211 in configure: [0mI am participant "SPARTA-B"
Fix precice: participant SPARTA-B, mesh Mesh-B, preCICE 3.5.0;no-info [git failed to run];PRECICE_FEATURE_MPI_COMMUNICATION=Y;PRECICE_FEATURE_PETSC_MAPPING=Y;PRECICE_FEATURE_GINKGO_MAPPING=Y;PRECICE_FEATURE_PYTHON_ACTIONS=Y;PRECICE_BINDINGS_C=Y;PRECICE_BINDINGS_FORTRAN=Y;CXX=AppleClang;CXXFLAGS= -O3 -DNDEBUG;LDFLAGS=
Creating particles ...
Created 18416 particles
  CPU time = 0.001061 secs
Fix precice: registered 50 vertices on mesh Mesh-B (2-d)
(0) 16:28:07 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(0) 16:28:07 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(0) 16:28:07 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(0) 16:28:07 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(0) 16:28:07 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(0) 16:28:07 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(0) 16:28:07 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(0) 16:28:07 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(0) 16:28:07 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(0) 16:28:07 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(0) 16:28:07 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 50
(0) 16:28:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:28:07 [impl::ParticipantImpl]:297 in initialize: [0mtime-window 1 (max: 8), t 0, Dt 1, max-dt 1
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 3.125 3.125 3.125
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.0896454 0.0896454 0.0896454
  total     (ave,min,max) = 4.73359 4.73359 4.73359
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel 
       0 0    18416        0        0        0      450        1 
(0) 16:28:07 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:28:07 [impl::ParticipantImpl]:458 in advance: [0mtime-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 250 window 1 iteration 1 complete
     250 0.052102999999999997    18062      146      100       18     1596        2 
(0) 16:28:08 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:28:08 [impl::ParticipantImpl]:458 in advance: [0mtime-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 500 window 2 iteration 1 complete
     500 0.10766699999999998    18669      180      120       11     2226        3 
(0) 16:28:08 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:28:08 [impl::ParticipantImpl]:458 in advance: [0mtime-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 750 window 3 iteration 1 complete
     750 0.17983399999999999    20544      229      165       14     2439        4 
(0) 16:28:08 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:28:08 [impl::ParticipantImpl]:458 in advance: [0mtime-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 1000 window 4 iteration 1 complete
    1000 0.25219199999999997    21921        2        2       14     2604        5 
(0) 16:28:08 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:28:08 [impl::ParticipantImpl]:458 in advance: [0mtime-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 1250 window 5 iteration 1 complete
    1250 0.32896300000000001    22898      259      189       14     3018        6 
(0) 16:28:08 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:28:08 [impl::ParticipantImpl]:458 in advance: [0mtime-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 1500 window 6 iteration 1 complete
    1500 0.41209600000000002    23841      301      217       16     3249        7 
(0) 16:28:08 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:28:08 [impl::ParticipantImpl]:458 in advance: [0mtime-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 1750 window 7 iteration 1 complete
    1750 0.49880400000000003    24490      331      246       14     3414        8 
(0) 16:28:08 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:28:08 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
Fix precice: step 2000 window 8 iteration 1 complete
(0) 16:28:08 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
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
Gas reactions     = 0 (0K)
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
Surface-reactions/particle/step: 0
Collision-attempts/particle/step: 0.0101724
Collisions/particle/step: 0.00739815
Gas-reactions/particle/step: 0

Particles: 25144 ave 25144 max 25144 min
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
