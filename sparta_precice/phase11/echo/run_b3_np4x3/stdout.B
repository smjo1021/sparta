SPARTA (27 Aug 2026)
Running on 3 MPI task(s)
Created orthogonal box = (-0.2 0 -0.5) to (0.65 0.4 0.5)
Created 450 child grid cells
  CPU time = 0.000151 secs
  create/ghost percent = 63.5762 36.4238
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
  CPU time = 0.000224 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 25.4464 25.4464 0.892857 40.1786 8.03571 16.0714 0
  surf2grid time = 9e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 28.8889 12.2222 10 13.3333 6.66667 21.1111
Reading custom file file.tagB ...
Custom surf attributes set = 50
Reading custom file file.cxyB ...
Custom surf attributes set = 100
(0) 16:29:05 [impl::ParticipantImpl]:184 in configure: [0mThis is preCICE version 3.5.0
(0) 16:29:05 [impl::ParticipantImpl]:185 in configure: [0mRevision info: no-info [git failed to run]
(0) 16:29:05 [impl::ParticipantImpl]:204 in configure: [0mBuild type: Release (without debug log)
(0) 16:29:05 [impl::ParticipantImpl]:206 in configure: [0mWorking directory "/Users/ay807100/Documents/Codebase/sparta_new/sparta_precice/phase11/echo/run_b3_np4x3"
(0) 16:29:05 [impl::ParticipantImpl]:210 in configure: [0mConfiguring preCICE with configuration "precice-config.xml"
(0) 16:29:05 [impl::ParticipantImpl]:211 in configure: [0mI am participant "SPARTA-B"
(1) 16:29:05 [com::Communication]:34 in connectIntraComm: [0mConnecting Secondary rank #0 to Primary rank
(2) 16:29:05 [com::Communication]:34 in connectIntraComm: [0mConnecting Secondary rank #1 to Primary rank
(0) 16:29:05 [com::Communication]:28 in connectIntraComm: [0mConnecting Primary rank to 2 Secondary ranks
Fix precice: participant SPARTA-B, mesh Mesh-B, preCICE 3.5.0;no-info [git failed to run];PRECICE_FEATURE_MPI_COMMUNICATION=Y;PRECICE_FEATURE_PETSC_MAPPING=Y;PRECICE_FEATURE_GINKGO_MAPPING=Y;PRECICE_FEATURE_PYTHON_ACTIONS=Y;PRECICE_BINDINGS_C=Y;PRECICE_BINDINGS_FORTRAN=Y;CXX=AppleClang;CXXFLAGS= -O3 -DNDEBUG;LDFLAGS=
Creating particles ...
Created 18416 particles
  CPU time = 0.000512 secs
Fix precice: registered 50 vertices on mesh Mesh-B (2-d)
(1) 16:29:05 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(0) 16:29:05 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(2) 16:29:05 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(1) 16:29:05 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(2) 16:29:05 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(2) 16:29:05 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(2) 16:29:05 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(1) 16:29:05 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(1) 16:29:05 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(0) 16:29:05 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(0) 16:29:05 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(0) 16:29:05 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(1) 16:29:05 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(2) 16:29:05 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(0) 16:29:05 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(2) 16:29:05 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(1) 16:29:05 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(0) 16:29:05 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(2) 16:29:05 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(2) 16:29:05 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(1) 16:29:05 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(1) 16:29:05 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(0) 16:29:05 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(0) 16:29:05 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(2) 16:29:05 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(1) 16:29:05 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(0) 16:29:05 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(2) 16:29:05 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 16
(1) 16:29:05 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 17
(0) 16:29:05 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 17
(2) 16:29:05 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(0) 16:29:05 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(0) 16:29:05 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(2) 16:29:05 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(1) 16:29:05 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(1) 16:29:05 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(2) 16:29:05 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(1) 16:29:05 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(0) 16:29:05 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(0) 16:29:05 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(1) 16:29:05 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(1) 16:29:05 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(1) 16:29:05 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 17
(2) 16:29:05 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(2) 16:29:05 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(2) 16:29:05 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 16
(0) 16:29:05 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(0) 16:29:05 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 17
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(1) 16:29:05 [impl::ParticipantImpl]:297 in initialize: [0mtime-window 1 (max: 4), t 0, Dt 1, max-dt 1
(0) 16:29:05 [impl::ParticipantImpl]:297 in initialize: [0mtime-window 1 (max: 4), t 0, Dt 1, max-dt 1
(2) 16:29:05 [impl::ParticipantImpl]:297 in initialize: [0mtime-window 1 (max: 4), t 0, Dt 1, max-dt 1
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 1.5625 1.5625 1.5625
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.000127157 0.00012207 0.0001297
  total     (ave,min,max) = 3.08157 3.08157 3.08157
Step CPU Np Natt Ncoll Nscoll 
       0            0    18416        0        0        0 
(2) 16:29:05 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:05 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:29:05 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:29:05 [impl::ParticipantImpl]:458 in advance: [0mtime-window 2 (max: 4), t 1, Dt 1, max-dt 1
(0) 16:29:05 [impl::ParticipantImpl]:458 in advance: [0mtime-window 2 (max: 4), t 1, Dt 1, max-dt 1
Fix precice: step 250 window 1 iteration 1 complete
(1) 16:29:05 [impl::ParticipantImpl]:458 in advance: [0mtime-window 2 (max: 4), t 1, Dt 1, max-dt 1
     250      0.01668    18067      116       82       16 
(1) 16:29:05 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:05 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:29:05 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:29:05 [impl::ParticipantImpl]:458 in advance: [0mtime-window 3 (max: 4), t 2, Dt 1, max-dt 1
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:29:05 [impl::ParticipantImpl]:458 in advance: [0mtime-window 3 (max: 4), t 2, Dt 1, max-dt 1
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:29:05 [impl::ParticipantImpl]:458 in advance: [0mtime-window 3 (max: 4), t 2, Dt 1, max-dt 1
Fix precice: step 500 window 2 iteration 1 complete
     500     0.039461    18569      199      135       22 
(1) 16:29:05 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:29:05 [impl::ParticipantImpl]:458 in advance: [0mtime-window 4 (max: 4), t 3, Dt 1, max-dt 1
(0) 16:29:05 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:29:05 [impl::ParticipantImpl]:458 in advance: [0mtime-window 4 (max: 4), t 3, Dt 1, max-dt 1
Fix precice: step 750 window 3 iteration 1 complete
(2) 16:29:05 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:29:05 [impl::ParticipantImpl]:458 in advance: [0mtime-window 4 (max: 4), t 3, Dt 1, max-dt 1
     750      0.06471    20498      254      178       14 
(2) 16:29:05 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:29:05 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:05 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:29:05 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 4, final time: 4
(2) 16:29:05 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:29:05 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 4, final time: 4
(0) 16:29:05 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:29:05 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
(0) 16:29:05 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 4, final time: 4
Fix precice: step 1000 window 4 iteration 1 complete
(0) 16:29:05 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
Fix precice: coupling finished at step 1000, stopping run
    1000     0.094562    22078       82       72       16 
Loop time of 0.0945787 on 3 procs for 1000 steps with 22078 particles
Performance: 10573.209 timesteps/s, 233.435 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.017673   | 0.034038   | 0.060735   |  10.3 | 35.99
Coll    | 0.00644    | 0.010856   | 0.018536   |   5.2 | 11.48
Sort    | 0.003986   | 0.0055043  | 0.008309   |   2.7 |  5.82
Comm    | 0.002328   | 0.0026337  | 0.002803   |   0.4 |  2.78
Modify  | 0.001191   | 0.0017997  | 0.002973   |   2.0 |  1.90
Output  | 0.000269   | 0.00030367 | 0.000347   |   0.0 |  0.32
MPI Sync| 0.00088    | 0.039383   | 0.062588   |  13.8 | 41.64
Other   |            | 6.067e-05  |            |       |  0.06

Particle moves    = 19313790 (19.3M)
Cells touched     = 19890250 (19.9M)
Particle comms    = 30357 (30.4K)
Boundary collides = 2137 (2.14K)
Boundary exits    = 18644 (18.6K)
SurfColl checks   = 5945595 (5.95M)
SurfColl occurs   = 14681 (14.7K)
Surf reactions    = 0 (0K)
Collide attempts  = 186722 (0.187M)
Collide occurs    = 122443 (0.122M)
Gas reactions     = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 6.80696e+07
Particle-moves/step: 19313.8
Cell-touches/particle/step: 1.02985
Particle comm iterations/step: 1
Particle fraction communicated: 0.00157178
Particle fraction colliding with boundary: 0.000110646
Particle fraction exiting boundary: 0.000965321
Surface-checks/particle/step: 0.307842
Surface-collisions/particle/step: 0.00076013
Surface-reactions/particle/step: 0
Collision-attempts/particle/step: 0.00966781
Collisions/particle/step: 0.00633967
Gas-reactions/particle/step: 0

Particles: 7359.33 ave 11989 max 3618 min
Histogram: 1 0 0 1 0 0 0 0 0 1
Cells:     150 ave 150 max 150 min
Histogram: 3 0 0 0 0 0 0 0 0 0
GhostCell: 20 ave 30 max 15 min
Histogram: 2 0 0 0 0 0 0 0 0 1
EmptyCell: 0 ave 0 max 0 min
Histogram: 3 0 0 0 0 0 0 0 0 0
Surfs:     50 ave 50 max 50 min
Histogram: 3 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 3 0 0 0 0 0 0 0 0 0
