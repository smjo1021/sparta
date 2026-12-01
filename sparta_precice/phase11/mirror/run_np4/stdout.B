SPARTA (27 Aug 2026)
Running on 4 MPI task(s)
Created orthogonal box = (-0.2 0 -0.5) to (0.65 0.4 0.5)
Created 450 child grid cells
  CPU time = 0.000275 secs
  create/ghost percent = 54.9091 45.0909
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
  CPU time = 0.000342 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 22.807 24.269 1.16959 42.3977 9.35673 17.5439 0.292398
  surf2grid time = 0.000145 secs
  map/comm1/comm2/comm3/comm4/split percent = 15.8621 11.7241 21.3793 19.3103 8.27586 15.8621
Custom surf attributes set = 0
Custom surf attributes set = 50
(0) 16:28:10 [impl::ParticipantImpl]:184 in configure: [0mThis is preCICE version 3.5.0
(0) 16:28:10 [impl::ParticipantImpl]:185 in configure: [0mRevision info: no-info [git failed to run]
(0) 16:28:10 [impl::ParticipantImpl]:204 in configure: [0mBuild type: Release (without debug log)
(0) 16:28:10 [impl::ParticipantImpl]:206 in configure: [0mWorking directory "/Users/ay807100/Documents/Codebase/sparta_new/sparta_precice/phase11/mirror/run_np4"
(0) 16:28:10 [impl::ParticipantImpl]:210 in configure: [0mConfiguring preCICE with configuration "precice-config.xml"
(0) 16:28:10 [impl::ParticipantImpl]:211 in configure: [0mI am participant "SPARTA-B"
(1) 16:28:10 [com::Communication]:34 in connectIntraComm: [0mConnecting Secondary rank #0 to Primary rank
(2) 16:28:10 [com::Communication]:34 in connectIntraComm: [0mConnecting Secondary rank #1 to Primary rank
(3) 16:28:10 [com::Communication]:34 in connectIntraComm: [0mConnecting Secondary rank #2 to Primary rank
(0) 16:28:10 [com::Communication]:28 in connectIntraComm: [0mConnecting Primary rank to 3 Secondary ranks
Fix precice: participant SPARTA-B, mesh Mesh-B, preCICE 3.5.0;no-info [git failed to run];PRECICE_FEATURE_MPI_COMMUNICATION=Y;PRECICE_FEATURE_PETSC_MAPPING=Y;PRECICE_FEATURE_GINKGO_MAPPING=Y;PRECICE_FEATURE_PYTHON_ACTIONS=Y;PRECICE_BINDINGS_C=Y;PRECICE_BINDINGS_FORTRAN=Y;CXX=AppleClang;CXXFLAGS= -O3 -DNDEBUG;LDFLAGS=
Creating particles ...
Created 18416 particles
  CPU time = 0.000401 secs
Fix precice: registered 50 vertices on mesh Mesh-B (2-d)
(1) 16:28:10 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(2) 16:28:10 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(3) 16:28:10 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(0) 16:28:10 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(1) 16:28:10 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(2) 16:28:10 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(2) 16:28:10 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(3) 16:28:10 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(3) 16:28:10 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(1) 16:28:10 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(1) 16:28:10 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(2) 16:28:10 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(0) 16:28:10 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(3) 16:28:10 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(0) 16:28:10 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(0) 16:28:10 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(1) 16:28:10 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(2) 16:28:10 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(3) 16:28:10 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(0) 16:28:10 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(2) 16:28:10 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(1) 16:28:10 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(3) 16:28:10 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(0) 16:28:10 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(3) 16:28:10 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(2) 16:28:10 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(1) 16:28:10 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(3) 16:28:10 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(2) 16:28:10 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(1) 16:28:10 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(0) 16:28:10 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(0) 16:28:10 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(0) 16:28:10 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(1) 16:28:10 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(3) 16:28:10 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(2) 16:28:10 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(3) 16:28:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 12
(0) 16:28:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 13
(1) 16:28:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 13
(2) 16:28:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 12
(0) 16:28:10 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(1) 16:28:10 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(3) 16:28:10 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(2) 16:28:10 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(0) 16:28:10 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(1) 16:28:10 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(3) 16:28:10 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(2) 16:28:10 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(0) 16:28:10 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(3) 16:28:10 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(1) 16:28:10 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(2) 16:28:10 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(0) 16:28:10 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(3) 16:28:10 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(2) 16:28:10 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(1) 16:28:10 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(1) 16:28:10 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(1) 16:28:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 13
(3) 16:28:10 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(3) 16:28:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 12
(2) 16:28:10 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(2) 16:28:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 12
(0) 16:28:10 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(0) 16:28:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 13
(0) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(3) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(2) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(2) 16:28:10 [impl::ParticipantImpl]:297 in initialize: [0mtime-window 1 (max: 8), t 0, Dt 1, max-dt 1
(3) 16:28:10 [impl::ParticipantImpl]:297 in initialize: [0mtime-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:28:10 [impl::ParticipantImpl]:297 in initialize: [0mtime-window 1 (max: 8), t 0, Dt 1, max-dt 1
(1) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(1) 16:28:10 [impl::ParticipantImpl]:297 in initialize: [0mtime-window 1 (max: 8), t 0, Dt 1, max-dt 1
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 1.5625 1.5625 1.5625
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.0224113 0.0209274 0.0238953
  total     (ave,min,max) = 3.10386 3.10237 3.10534
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel 
       0 0    18416        0        0        0      450        1 
(0) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(2) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 2 (max: 8), t 1, Dt 1, max-dt 1
(1) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(3) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 250 window 1 iteration 1 complete
     250 0.018947999999999965    18061      145       88       17     1596        2 
(2) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(2) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(2) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 500 window 2 iteration 1 complete
(3) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 3 (max: 8), t 2, Dt 1, max-dt 1
     500 0.043826999999999949    18693      173      123       12     2202        3 
(0) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(3) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(3) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(2) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 4 (max: 8), t 3, Dt 1, max-dt 1
(1) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 750 window 3 iteration 1 complete
(3) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 4 (max: 8), t 3, Dt 1, max-dt 1
     750 0.074926000000000048    20573      205      149       12     2424        4 
(2) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(2) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 5 (max: 8), t 4, Dt 1, max-dt 1
(3) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(3) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 1000 window 4 iteration 1 complete
    1000 0.11067400000000005    22000        1        1        8     2598        5 
(2) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(2) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(3) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 1250 window 5 iteration 1 complete
(2) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 6 (max: 8), t 5, Dt 1, max-dt 1
    1250 0.15227000000000002    22985      275      186       10     3033        6 
(3) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(3) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(2) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 7 (max: 8), t 6, Dt 1, max-dt 1
(3) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 1500 window 6 iteration 1 complete
(1) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 7 (max: 8), t 6, Dt 1, max-dt 1
    1500 0.19789599999999996    23847      279      213       13     3291        7 
(3) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(3) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 8 (max: 8), t 7, Dt 1, max-dt 1
(3) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 1750 window 7 iteration 1 complete
(2) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(2) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mtime-window 8 (max: 8), t 7, Dt 1, max-dt 1
    1750 0.24784600000000001    24492      336      239       16     3450        8 
(2) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(2) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
(3) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(3) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
(0) 16:28:10 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:28:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
Fix precice: step 2000 window 8 iteration 1 complete
(2) 16:28:10 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
(2) 16:28:10 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
(1) 16:28:10 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
(3) 16:28:10 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
(0) 16:28:10 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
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
Gas reactions     = 0 (0K)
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
Surface-reactions/particle/step: 0
Collision-attempts/particle/step: 0.0101586
Collisions/particle/step: 0.00740613
Gas-reactions/particle/step: 0

Particles: 6278.25 ave 9215 max 1312 min
Histogram: 1 0 0 0 0 1 0 0 0 2
Cells:     909 ave 2523 max 129 min
Histogram: 2 0 1 0 0 0 0 0 0 1
GhostCell: 54.5 ave 83 max 27 min
Histogram: 1 1 0 0 0 0 0 0 1 1
EmptyCell: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
Surfs:     50 ave 50 max 50 min
Histogram: 4 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
