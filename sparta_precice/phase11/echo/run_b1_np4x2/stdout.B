SPARTA (27 Aug 2026)
Running on 2 MPI task(s)
Created orthogonal box = (-0.2 0 -0.5) to (0.65 0.4 0.5)
Created 450 child grid cells
  CPU time = 0.000196 secs
  create/ghost percent = 53.0612 46.9388
Reading surface file ...
  50 lines
  0 0.3048 xlo xhi
  0 0.1524 ylo yhi
  0 0 zlo zhi
  0.00957368 min line length
  21 0 = cells overlapping surfs, overlap cells with unmarked corner pts
  390 39 21 = cells outside/inside/overlapping surfs
  21 = surf cells with 1,2,etc splits
  0.303541063193294 0.303541063193294 = cell-wise and global flow volume
  CPU time = 0.000223 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 25.1121 21.5247 0.896861 44.3946 8.07175 15.2466 0.44843
  surf2grid time = 9.9e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 33.3333 12.1212 23.2323 5.05051 5.05051 15.1515
Reading custom file file.tagB ...
Custom surf attributes set = 50
Reading custom file file.cxyB ...
Custom surf attributes set = 100
(0) 16:16:55 [impl::ParticipantImpl]:184 in configure: [0mThis is preCICE version 3.5.0
(0) 16:16:55 [impl::ParticipantImpl]:185 in configure: [0mRevision info: no-info [git failed to run]
(0) 16:16:55 [impl::ParticipantImpl]:204 in configure: [0mBuild type: Release (without debug log)
(0) 16:16:55 [impl::ParticipantImpl]:206 in configure: [0mWorking directory "/Users/ay807100/Documents/Codebase/sparta_new/sparta_precice/phase11/echo/run_b1_np4x2"
(0) 16:16:55 [impl::ParticipantImpl]:210 in configure: [0mConfiguring preCICE with configuration "precice-config.xml"
(0) 16:16:55 [impl::ParticipantImpl]:211 in configure: [0mI am participant "SPARTA-B"
(0) 16:16:55 [com::Communication]:28 in connectIntraComm: [0mConnecting Primary rank to 1 Secondary ranks
(1) 16:16:55 [com::Communication]:34 in connectIntraComm: [0mConnecting Secondary rank #0 to Primary rank
Fix precice: participant SPARTA-B, mesh Mesh-B, preCICE 3.5.0;no-info [git failed to run];PRECICE_FEATURE_MPI_COMMUNICATION=Y;PRECICE_FEATURE_PETSC_MAPPING=Y;PRECICE_FEATURE_GINKGO_MAPPING=Y;PRECICE_FEATURE_PYTHON_ACTIONS=Y;PRECICE_BINDINGS_C=Y;PRECICE_BINDINGS_FORTRAN=Y;CXX=AppleClang;CXXFLAGS= -O3 -DNDEBUG;LDFLAGS=
Creating particles ...
Created 18416 particles
  CPU time = 0.000575 secs
Fix precice: registered 50 vertices on mesh Mesh-B (2-d)
(0) 16:16:55 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(1) 16:16:55 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(1) 16:16:55 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(0) 16:16:55 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(1) 16:16:55 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(1) 16:16:55 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(0) 16:16:55 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(0) 16:16:55 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(0) 16:16:55 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(1) 16:16:55 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(1) 16:16:55 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(0) 16:16:55 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(1) 16:16:55 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(0) 16:16:55 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(1) 16:16:55 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(0) 16:16:55 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(0) 16:16:55 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(1) 16:16:55 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(1) 16:16:55 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 25
(0) 16:16:55 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 25
(0) 16:16:55 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(0) 16:16:55 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(1) 16:16:55 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(1) 16:16:55 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(1) 16:16:55 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(0) 16:16:55 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(1) 16:16:55 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(1) 16:16:55 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(1) 16:16:55 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 25
(0) 16:16:55 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(0) 16:16:55 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(0) 16:16:55 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 25
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:16:55 [impl::ParticipantImpl]:297 in initialize: [0mtime-window 1 (max: 4), t 0, Dt 1, max-dt 1
(1) 16:16:55 [impl::ParticipantImpl]:297 in initialize: [0mtime-window 1 (max: 4), t 0, Dt 1, max-dt 1
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 1.5625 1.5625 1.5625
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.000190735 0.000190735 0.000190735
  total     (ave,min,max) = 3.08163 3.08163 3.08163
Step CPU Np Natt Ncoll Nscoll 
       0            0    18416        0        0        0 
(0) 16:16:55 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:16:55 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:16:55 [impl::ParticipantImpl]:458 in advance: [0mtime-window 2 (max: 4), t 1, Dt 1, max-dt 1
Fix precice: step 250 window 1 iteration 1 complete
(1) 16:16:55 [impl::ParticipantImpl]:458 in advance: [0mtime-window 2 (max: 4), t 1, Dt 1, max-dt 1
     250     0.021552    18071      121       91       17 
(1) 16:16:55 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:16:55 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:16:55 [impl::ParticipantImpl]:458 in advance: [0mtime-window 3 (max: 4), t 2, Dt 1, max-dt 1
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:16:55 [impl::ParticipantImpl]:458 in advance: [0mtime-window 3 (max: 4), t 2, Dt 1, max-dt 1
Fix precice: step 500 window 2 iteration 1 complete
     500     0.050744    18599      193      115       24 
(0) 16:16:55 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:16:55 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:16:55 [impl::ParticipantImpl]:458 in advance: [0mtime-window 4 (max: 4), t 3, Dt 1, max-dt 1
(1) 16:16:55 [impl::ParticipantImpl]:458 in advance: [0mtime-window 4 (max: 4), t 3, Dt 1, max-dt 1
Fix precice: step 750 window 3 iteration 1 complete
     750     0.085869    20430      261      181       21 
(1) 16:16:55 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:16:55 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:16:55 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 4, final time: 4
(1) 16:16:55 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:16:55 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 4, final time: 4
Fix precice: step 1000 window 4 iteration 1 complete
(1) 16:16:55 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
(0) 16:16:55 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
Fix precice: coupling finished at step 1000, stopping run
    1000     0.125764    22008       79       66       17 
Loop time of 0.125774 on 2 procs for 1000 steps with 22008 particles
Performance: 7950.769 timesteps/s, 174.981 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.027987   | 0.054277   | 0.080568   |  11.3 | 43.15
Coll    | 0.010047   | 0.017824   | 0.0256     |   5.8 | 14.17
Sort    | 0.006545   | 0.009307   | 0.012069   |   2.9 |  7.40
Comm    | 0.002068   | 0.002354   | 0.00264    |   0.6 |  1.87
Modify  | 0.001415   | 0.0024045  | 0.003394   |   2.0 |  1.91
Output  | 0.000379   | 0.00039    | 0.000401   |   0.0 |  0.31
MPI Sync| 0.000957   | 0.039105   | 0.077252   |  19.3 | 31.09
Other   |            | 0.000113   |            |       |  0.09

Particle moves    = 19287885 (19.3M)
Cells touched     = 19863046 (19.9M)
Particle comms    = 13807 (13.8K)
Boundary collides = 2099 (2.1K)
Boundary exits    = 18714 (18.7K)
SurfColl checks   = 5910712 (5.91M)
SurfColl occurs   = 14711 (14.7K)
Surf reactions    = 0 (0K)
Collide attempts  = 185644 (0.186M)
Collide occurs    = 122008 (0.122M)
Gas reactions     = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 7.66768e+07
Particle-moves/step: 19287.9
Cell-touches/particle/step: 1.02982
Particle comm iterations/step: 1
Particle fraction communicated: 0.000715838
Particle fraction colliding with boundary: 0.000108825
Particle fraction exiting boundary: 0.000970246
Surface-checks/particle/step: 0.306447
Surface-collisions/particle/step: 0.000762707
Surface-reactions/particle/step: 0
Collision-attempts/particle/step: 0.0096249
Collisions/particle/step: 0.00632563
Gas-reactions/particle/step: 0

Particles: 11004 ave 15987 max 6021 min
Histogram: 1 0 0 0 0 0 0 0 0 1
Cells:     225 ave 225 max 225 min
Histogram: 2 0 0 0 0 0 0 0 0 0
GhostCell: 15 ave 15 max 15 min
Histogram: 2 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 2 0 0 0 0 0 0 0 0 0
Surfs:     50 ave 50 max 50 min
Histogram: 2 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 2 0 0 0 0 0 0 0 0 0
