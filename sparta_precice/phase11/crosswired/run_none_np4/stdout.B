SPARTA (27 Aug 2026)
Running on 4 MPI task(s)
Created orthogonal box = (-0.2 0 -0.5) to (0.65 0.4 0.5)
Created 450 child grid cells
  CPU time = 0.000245 secs
  create/ghost percent = 64.898 35.102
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
  CPU time = 0.000292 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 25.3425 25.3425 0.684932 40.411 8.21918 24.6575 0
  surf2grid time = 0.000118 secs
  map/comm1/comm2/comm3/comm4/split percent = 40.678 11.8644 8.47458 7.62712 7.62712 14.4068
Custom surf attributes set = 0
Custom surf attributes set = 50
(0) 16:47:03 [impl::ParticipantImpl]:184 in configure: [0mThis is preCICE version 3.5.0
(0) 16:47:03 [impl::ParticipantImpl]:185 in configure: [0mRevision info: no-info [git failed to run]
(0) 16:47:03 [impl::ParticipantImpl]:204 in configure: [0mBuild type: Release (without debug log)
(0) 16:47:03 [impl::ParticipantImpl]:206 in configure: [0mWorking directory "/Users/ay807100/Documents/Codebase/sparta_new/sparta_precice/phase11/crosswired/run_none_np4"
(0) 16:47:03 [impl::ParticipantImpl]:210 in configure: [0mConfiguring preCICE with configuration "precice-config.xml"
(0) 16:47:03 [impl::ParticipantImpl]:211 in configure: [0mI am participant "SPARTA-B"
(2) 16:47:03 [com::Communication]:34 in connectIntraComm: [0mConnecting Secondary rank #1 to Primary rank
(3) 16:47:03 [com::Communication]:34 in connectIntraComm: [0mConnecting Secondary rank #2 to Primary rank
(1) 16:47:03 [com::Communication]:34 in connectIntraComm: [0mConnecting Secondary rank #0 to Primary rank
(0) 16:47:03 [com::Communication]:28 in connectIntraComm: [0mConnecting Primary rank to 3 Secondary ranks
Fix precice: participant SPARTA-B, mesh Mesh-B, preCICE 3.5.0;no-info [git failed to run];PRECICE_FEATURE_MPI_COMMUNICATION=Y;PRECICE_FEATURE_PETSC_MAPPING=Y;PRECICE_FEATURE_GINKGO_MAPPING=Y;PRECICE_FEATURE_PYTHON_ACTIONS=Y;PRECICE_BINDINGS_C=Y;PRECICE_BINDINGS_FORTRAN=Y;CXX=AppleClang;CXXFLAGS= -O3 -DNDEBUG;LDFLAGS=
Creating particles ...
Created 18416 particles
  CPU time = 0.000387 secs
Fix precice: registered 50 vertices on mesh Mesh-B (2-d)
(2) 16:47:03 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(3) 16:47:03 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(0) 16:47:03 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(1) 16:47:03 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(3) 16:47:03 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(0) 16:47:03 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(1) 16:47:03 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(3) 16:47:03 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(2) 16:47:03 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(0) 16:47:03 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(1) 16:47:03 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(3) 16:47:03 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(2) 16:47:03 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(2) 16:47:03 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(1) 16:47:03 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(0) 16:47:03 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(1) 16:47:03 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(0) 16:47:03 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(2) 16:47:03 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(3) 16:47:03 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(1) 16:47:03 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(0) 16:47:03 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(3) 16:47:03 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(2) 16:47:03 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(1) 16:47:03 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(3) 16:47:03 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(2) 16:47:03 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(0) 16:47:03 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(1) 16:47:03 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(2) 16:47:03 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(3) 16:47:03 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(0) 16:47:03 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(0) 16:47:03 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(2) 16:47:03 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(1) 16:47:03 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(3) 16:47:03 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(0) 16:47:03 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 13
(2) 16:47:03 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 12
(1) 16:47:03 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 13
(3) 16:47:03 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 12
(1) 16:47:03 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(2) 16:47:03 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(3) 16:47:03 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(0) 16:47:03 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(1) 16:47:03 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(3) 16:47:03 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(2) 16:47:03 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(0) 16:47:03 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(1) 16:47:03 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(3) 16:47:03 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(2) 16:47:03 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(0) 16:47:03 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(0) 16:47:03 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(2) 16:47:03 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(2) 16:47:03 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(2) 16:47:03 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 12
(1) 16:47:03 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(3) 16:47:03 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(3) 16:47:03 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(1) 16:47:03 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(1) 16:47:03 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 13
(3) 16:47:03 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 12
(0) 16:47:03 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(0) 16:47:03 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 13
(0) 16:47:03 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:47:03 [impl::ParticipantImpl]:297 in initialize: [0mit 1 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:03 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(3) 16:47:03 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(2) 16:47:03 [impl::ParticipantImpl]:297 in initialize: [0mit 1 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(3) 16:47:03 [impl::ParticipantImpl]:297 in initialize: [0mit 1 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(1) 16:47:03 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(1) 16:47:03 [impl::ParticipantImpl]:297 in initialize: [0mit 1 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 1.5625 1.5625 1.5625
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.0224113 0.0209274 0.0238953
  total     (ave,min,max) = 3.10386 3.10237 3.10534
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel f_2[2] f_2[3] f_2[4] 
       0 0    18416        0        0        0      450        1 0 0 0 
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.00e+00, limit = 1.50e-01, normalization = 8.49e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.00e+00, limit = 1.50e-01, normalization = 8.49e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.00e+00, limit = 1.50e-01, normalization = 8.49e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 1.00e+00, limit = 1.50e-01, normalization = 1.16e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.00e+00, limit = 1.50e-01, normalization = 8.49e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 1.00e+00, limit = 1.50e-01, normalization = 1.16e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 1.00e+00, limit = 1.50e-01, normalization = 1.16e+04, conv = false
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 1.00e+00, limit = 1.50e-01, normalization = 1.16e+04, conv = false
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 250 window 1 iteration 2 repeat (re-sample)
     250 0.019739000000000007    18049       70       53        3     1638        2 0 1 1 
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 4.92e-01, limit = 1.50e-01, normalization = 5.94e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 4.92e-01, limit = 1.50e-01, normalization = 5.94e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 4.92e-01, limit = 1.50e-01, normalization = 5.94e+04, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 4.92e-01, limit = 1.50e-01, normalization = 5.94e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 1.53e+00, limit = 1.50e-01, normalization = 4.71e+03, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 1.53e+00, limit = 1.50e-01, normalization = 4.71e+03, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 1.53e+00, limit = 1.50e-01, normalization = 4.71e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 1.53e+00, limit = 1.50e-01, normalization = 4.71e+03, conv = false
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 500 window 1 iteration 3 repeat (re-sample)
     500 0.047214000000000006    17715       73       57        2     2931        3 0 2 2 
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.01e-01, limit = 1.50e-01, normalization = 5.16e+04, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.01e-01, limit = 1.50e-01, normalization = 5.16e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.01e-01, limit = 1.50e-01, normalization = 5.16e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.02e-01, limit = 1.50e-01, normalization = 4.44e+03, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.01e-01, limit = 1.50e-01, normalization = 5.16e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.02e-01, limit = 1.50e-01, normalization = 4.44e+03, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.02e-01, limit = 1.50e-01, normalization = 4.44e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.02e-01, limit = 1.50e-01, normalization = 4.44e+03, conv = false
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 750 window 1 iteration 4 repeat (re-sample)
     750 0.080546000000000006    17619       91       73        2     3576        4 0 3 3 
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.68e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.68e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.68e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.47e-01, limit = 1.50e-01, normalization = 4.69e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.68e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.47e-01, limit = 1.50e-01, normalization = 4.69e+03, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.47e-01, limit = 1.50e-01, normalization = 4.69e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.47e-01, limit = 1.50e-01, normalization = 4.69e+03, conv = false
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 1000 window 1 iteration 5 repeat (re-sample)
    1000 0.11946800000000002    17981        0        0        3     3609        5 0 4 4 
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.38e-01, limit = 1.50e-01, normalization = 4.79e+04, conv = true
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.38e-01, limit = 1.50e-01, normalization = 4.79e+04, conv = true
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.38e-01, limit = 1.50e-01, normalization = 4.79e+04, conv = true
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.38e-01, limit = 1.50e-01, normalization = 4.79e+04, conv = true
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.58e-01, limit = 1.50e-01, normalization = 4.23e+03, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.58e-01, limit = 1.50e-01, normalization = 4.23e+03, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.58e-01, limit = 1.50e-01, normalization = 4.23e+03, conv = false
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.58e-01, limit = 1.50e-01, normalization = 4.23e+03, conv = false
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 1250 window 1 iteration 6 repeat (re-sample)
    1250 0.16690000000000002    18632       91       63        7     3435        6 0 5 5 
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.73e-01, limit = 1.50e-01, normalization = 4.34e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.61e-01, limit = 1.50e-01, normalization = 3.72e+03, conv = false
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.73e-01, limit = 1.50e-01, normalization = 4.34e+04, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.61e-01, limit = 1.50e-01, normalization = 3.72e+03, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.73e-01, limit = 1.50e-01, normalization = 4.34e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.61e-01, limit = 1.50e-01, normalization = 3.72e+03, conv = false
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.73e-01, limit = 1.50e-01, normalization = 4.34e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.61e-01, limit = 1.50e-01, normalization = 3.72e+03, conv = false
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 1500 window 1 iteration 7 repeat (re-sample)
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
    1500 0.21813900000000006    19248      127       94        2     3321        6 0 6 6 
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.96e-01, limit = 1.50e-01, normalization = 4.32e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.96e-01, limit = 1.50e-01, normalization = 4.32e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.23e-01, limit = 1.50e-01, normalization = 3.52e+03, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.96e-01, limit = 1.50e-01, normalization = 4.32e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.23e-01, limit = 1.50e-01, normalization = 3.52e+03, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.96e-01, limit = 1.50e-01, normalization = 4.32e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.23e-01, limit = 1.50e-01, normalization = 3.52e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.23e-01, limit = 1.50e-01, normalization = 3.52e+03, conv = false
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 1750 window 1 iteration 8 repeat (re-sample)
    1750 0.27577700000000005    19614      139      110        5     3264        6 0 7 7 
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.87e-01, limit = 1.50e-01, normalization = 4.37e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.87e-01, limit = 1.50e-01, normalization = 4.37e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.60e-01, limit = 1.50e-01, normalization = 3.89e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.87e-01, limit = 1.50e-01, normalization = 4.37e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.60e-01, limit = 1.50e-01, normalization = 3.89e+03, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.87e-01, limit = 1.50e-01, normalization = 4.37e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.60e-01, limit = 1.50e-01, normalization = 3.89e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.60e-01, limit = 1.50e-01, normalization = 3.89e+03, conv = false
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 2000 window 1 iteration 9 repeat (re-sample)
    2000 0.33630400000000005    19858        0        0        2     3273        6 0 8 8 
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.58e-01, limit = 1.50e-01, normalization = 4.18e+03, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.58e-01, limit = 1.50e-01, normalization = 4.18e+03, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.58e-01, limit = 1.50e-01, normalization = 4.18e+03, conv = false
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.58e-01, limit = 1.50e-01, normalization = 4.18e+03, conv = false
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 2250 window 1 iteration 10 repeat (re-sample)
    2250 0.40091900000000003    20274      127      101        6     3405        6 0 9 9 
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.74e-01, limit = 1.50e-01, normalization = 4.30e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.74e-01, limit = 1.50e-01, normalization = 4.30e+04, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.74e-01, limit = 1.50e-01, normalization = 4.30e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.74e-01, limit = 1.50e-01, normalization = 4.30e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.67e-01, limit = 1.50e-01, normalization = 3.54e+03, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.67e-01, limit = 1.50e-01, normalization = 3.54e+03, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.67e-01, limit = 1.50e-01, normalization = 3.54e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.67e-01, limit = 1.50e-01, normalization = 3.54e+03, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 2500 window 1 iteration 1 complete
    2500 0.47015200000000001    20668      146      111        3     3549        6 1 0 10 
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.21e-01, limit = 1.50e-01, normalization = 3.11e+03, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.21e-01, limit = 1.50e-01, normalization = 3.11e+03, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.21e-01, limit = 1.50e-01, normalization = 3.11e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.21e-01, limit = 1.50e-01, normalization = 3.11e+03, conv = false
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 2750 window 2 iteration 2 repeat (re-sample)
    2750 0.53951800000000005    21151      163      124        3     3642        6 1 1 11 
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.67e-01, limit = 1.50e-01, normalization = 4.27e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.67e-01, limit = 1.50e-01, normalization = 4.27e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.64e-01, limit = 1.50e-01, normalization = 4.17e+03, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.67e-01, limit = 1.50e-01, normalization = 4.27e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.67e-01, limit = 1.50e-01, normalization = 4.27e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.64e-01, limit = 1.50e-01, normalization = 4.17e+03, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.64e-01, limit = 1.50e-01, normalization = 4.17e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.64e-01, limit = 1.50e-01, normalization = 4.17e+03, conv = false
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 3000 window 2 iteration 3 repeat (re-sample)
    3000 0.60900200000000004    21541        0        0        5     3744        7 1 2 12 
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 4.53e+04, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 4.53e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.65e-01, limit = 1.50e-01, normalization = 3.66e+03, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 4.53e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.65e-01, limit = 1.50e-01, normalization = 3.66e+03, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 4.53e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.65e-01, limit = 1.50e-01, normalization = 3.66e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.65e-01, limit = 1.50e-01, normalization = 3.66e+03, conv = false
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 3250 window 2 iteration 4 repeat (re-sample)
    3250 0.66952800000000001    21926      153      130        2     3849        6 1 3 13 
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.08e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.08e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.08e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.74e-01, limit = 1.50e-01, normalization = 3.60e+03, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.08e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.74e-01, limit = 1.50e-01, normalization = 3.60e+03, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.74e-01, limit = 1.50e-01, normalization = 3.60e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.74e-01, limit = 1.50e-01, normalization = 3.60e+03, conv = false
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 3500 window 2 iteration 5 repeat (re-sample)
    3500 0.734846    22260      164      122        7     3990        7 1 4 14 
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.88e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.88e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.22e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.88e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.22e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.88e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.22e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.22e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 3750 window 2 iteration 6 repeat (re-sample)
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
    3750 0.79616700000000007    22482      177      141        5     4083        6 1 5 15 
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.01e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.01e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.01e+04, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.01e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.19e-01, limit = 1.50e-01, normalization = 3.73e+03, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.19e-01, limit = 1.50e-01, normalization = 3.73e+03, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.19e-01, limit = 1.50e-01, normalization = 3.73e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.19e-01, limit = 1.50e-01, normalization = 3.73e+03, conv = false
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 4000 window 2 iteration 7 repeat (re-sample)
    4000 0.85930800000000007    22604        0        0        8     4125        7 1 6 16 
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.42e+04, conv = true
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.42e+04, conv = true
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.42e+04, conv = true
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.15e-01, limit = 1.50e-01, normalization = 3.85e+03, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.15e-01, limit = 1.50e-01, normalization = 3.85e+03, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.42e+04, conv = true
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.15e-01, limit = 1.50e-01, normalization = 3.85e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.15e-01, limit = 1.50e-01, normalization = 3.85e+03, conv = false
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 4250 window 2 iteration 8 repeat (re-sample)
    4250 0.91929200000000011    22764      174      139        7     4188        8 1 7 17 
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.40e-01, limit = 1.50e-01, normalization = 3.97e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.40e-01, limit = 1.50e-01, normalization = 3.97e+04, conv = false
(2) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.79e-01, limit = 1.50e-01, normalization = 3.44e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.40e-01, limit = 1.50e-01, normalization = 3.97e+04, conv = false
(1) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.79e-01, limit = 1.50e-01, normalization = 3.44e+03, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.40e-01, limit = 1.50e-01, normalization = 3.97e+04, conv = false
(3) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.79e-01, limit = 1.50e-01, normalization = 3.44e+03, conv = false
(0) 16:47:04 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.79e-01, limit = 1.50e-01, normalization = 3.44e+03, conv = false
(2) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(1) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:04 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 4500 window 2 iteration 9 repeat (re-sample)
(3) 16:47:04 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
    4500 0.98299100000000006    22915      199      156        7     4242        7 1 8 18 
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.26e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.26e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.26e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.76e-01, limit = 1.50e-01, normalization = 3.70e+03, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.76e-01, limit = 1.50e-01, normalization = 3.70e+03, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.26e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.76e-01, limit = 1.50e-01, normalization = 3.70e+03, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.76e-01, limit = 1.50e-01, normalization = 3.70e+03, conv = false
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 4750 window 2 iteration 10 repeat (re-sample)
    4750 1.0461499999999999    23049      179      119        6     4317        7 1 9 19 
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.97e-01, limit = 1.50e-01, normalization = 3.93e+04, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.97e-01, limit = 1.50e-01, normalization = 3.93e+04, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.97e-01, limit = 1.50e-01, normalization = 3.93e+04, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.97e-01, limit = 1.50e-01, normalization = 3.93e+04, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.36e-01, limit = 1.50e-01, normalization = 3.16e+03, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.36e-01, limit = 1.50e-01, normalization = 3.16e+03, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.36e-01, limit = 1.50e-01, normalization = 3.16e+03, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.36e-01, limit = 1.50e-01, normalization = 3.16e+03, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 5000 window 2 iteration 1 complete
    5000 1.1119299999999999    23232        0        0        7     4371        8 2 0 20 
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.81e-01, limit = 1.50e-01, normalization = 4.36e+04, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.35e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.81e-01, limit = 1.50e-01, normalization = 4.36e+04, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.81e-01, limit = 1.50e-01, normalization = 4.36e+04, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.35e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.81e-01, limit = 1.50e-01, normalization = 4.36e+04, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.35e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.35e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 5250 window 3 iteration 2 repeat (re-sample)
    5250 1.201695    23349      164      129        6     4395        7 2 1 21 
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.55e-01, limit = 1.50e-01, normalization = 4.24e+04, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.55e-01, limit = 1.50e-01, normalization = 4.24e+04, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.14e-01, limit = 1.50e-01, normalization = 3.43e+03, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.55e-01, limit = 1.50e-01, normalization = 4.24e+04, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.14e-01, limit = 1.50e-01, normalization = 3.43e+03, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.55e-01, limit = 1.50e-01, normalization = 4.24e+04, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.14e-01, limit = 1.50e-01, normalization = 3.43e+03, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.14e-01, limit = 1.50e-01, normalization = 3.43e+03, conv = false
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 5500 window 3 iteration 3 repeat (re-sample)
    5500 1.2770239999999999    23483      207      159       14     4443        7 2 2 22 
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.31e-01, limit = 1.50e-01, normalization = 4.15e+04, conv = true
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.31e-01, limit = 1.50e-01, normalization = 4.15e+04, conv = true
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.31e-01, limit = 1.50e-01, normalization = 4.15e+04, conv = true
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.31e-01, limit = 1.50e-01, normalization = 4.15e+04, conv = true
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.69e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.69e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.69e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.69e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 5750 window 3 iteration 4 repeat (re-sample)
    5750 1.3379969999999999    23748      208      153        4     4431        7 2 3 23 
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.63e-01, limit = 1.50e-01, normalization = 4.29e+04, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.63e-01, limit = 1.50e-01, normalization = 4.29e+04, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.63e-01, limit = 1.50e-01, normalization = 4.29e+04, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.63e-01, limit = 1.50e-01, normalization = 4.29e+04, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.73e-01, limit = 1.50e-01, normalization = 3.46e+03, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.73e-01, limit = 1.50e-01, normalization = 3.46e+03, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.73e-01, limit = 1.50e-01, normalization = 3.46e+03, conv = false
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.73e-01, limit = 1.50e-01, normalization = 3.46e+03, conv = false
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 6000 window 3 iteration 5 repeat (re-sample)
    6000 1.4030449999999999    23800        0        0        3     4458        6 2 4 24 
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.49e-01, limit = 1.50e-01, normalization = 4.38e+04, conv = true
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.49e-01, limit = 1.50e-01, normalization = 4.38e+04, conv = true
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.51e-01, limit = 1.50e-01, normalization = 3.38e+03, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.49e-01, limit = 1.50e-01, normalization = 4.38e+04, conv = true
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.51e-01, limit = 1.50e-01, normalization = 3.38e+03, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.49e-01, limit = 1.50e-01, normalization = 4.38e+04, conv = true
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.51e-01, limit = 1.50e-01, normalization = 3.38e+03, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.51e-01, limit = 1.50e-01, normalization = 3.38e+03, conv = false
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 6250 window 3 iteration 6 repeat (re-sample)
    6250 1.4722299999999999    23679      183      155        2     4518        6 2 5 25 
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.15e+04, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.15e+04, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.15e+04, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.16e-01, limit = 1.50e-01, normalization = 3.63e+03, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.15e+04, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.16e-01, limit = 1.50e-01, normalization = 3.63e+03, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.16e-01, limit = 1.50e-01, normalization = 3.63e+03, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.16e-01, limit = 1.50e-01, normalization = 3.63e+03, conv = false
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 6500 window 3 iteration 7 repeat (re-sample)
    6500 1.5366839999999999    23789      205      172        8     4491        6 2 6 26 
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.43e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = true
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.43e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = true
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.36e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.43e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = true
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.36e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.43e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = true
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.36e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.36e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 6750 window 3 iteration 8 repeat (re-sample)
    6750 1.602622    23855      189      141        5     4512        7 2 7 27 
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.53e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.53e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.53e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.53e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 7000 window 3 iteration 9 repeat (re-sample)
    7000 1.6684859999999999    23885        0        0        5     4446        8 2 8 28 
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.57e-01, limit = 1.50e-01, normalization = 4.36e+04, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.83e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.57e-01, limit = 1.50e-01, normalization = 4.36e+04, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.83e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.57e-01, limit = 1.50e-01, normalization = 4.36e+04, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.83e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.57e-01, limit = 1.50e-01, normalization = 4.36e+04, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.83e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 7250 window 3 iteration 10 repeat (re-sample)
    7250 1.7300899999999999    23879      193      153        4     4461        7 2 9 29 
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.04e-01, limit = 1.50e-01, normalization = 4.19e+04, conv = true
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.04e-01, limit = 1.50e-01, normalization = 4.19e+04, conv = true
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.04e-01, limit = 1.50e-01, normalization = 4.19e+04, conv = true
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.31e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.04e-01, limit = 1.50e-01, normalization = 4.19e+04, conv = true
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.31e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.31e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.31e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 7500 window 3 iteration 1 complete
    7500 1.7909219999999999    23792      151      117        2     4536        7 3 0 30 
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.58e-01, limit = 1.50e-01, normalization = 4.18e+04, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.58e-01, limit = 1.50e-01, normalization = 4.18e+04, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.58e-01, limit = 1.50e-01, normalization = 4.18e+04, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.00e-01, limit = 1.50e-01, normalization = 3.09e+03, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.00e-01, limit = 1.50e-01, normalization = 3.09e+03, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.58e-01, limit = 1.50e-01, normalization = 4.18e+04, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.00e-01, limit = 1.50e-01, normalization = 3.09e+03, conv = false
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.00e-01, limit = 1.50e-01, normalization = 3.09e+03, conv = false
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 7750 window 4 iteration 2 repeat (re-sample)
    7750 1.853078    23963      212      168        5     4554        7 3 1 31 
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.83e-01, limit = 1.50e-01, normalization = 3.59e+03, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.83e-01, limit = 1.50e-01, normalization = 3.59e+03, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.83e-01, limit = 1.50e-01, normalization = 3.59e+03, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.83e-01, limit = 1.50e-01, normalization = 3.59e+03, conv = false
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 8000 window 4 iteration 3 repeat (re-sample)
    8000 1.9181519999999999    23889        0        0        4     4587        7 3 2 32 
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.87e-01, limit = 1.50e-01, normalization = 4.41e+04, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.87e-01, limit = 1.50e-01, normalization = 4.41e+04, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.87e-01, limit = 1.50e-01, normalization = 4.41e+04, conv = false
(2) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.51e-01, limit = 1.50e-01, normalization = 3.70e+03, conv = false
(1) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.51e-01, limit = 1.50e-01, normalization = 3.70e+03, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.87e-01, limit = 1.50e-01, normalization = 4.41e+04, conv = false
(3) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.51e-01, limit = 1.50e-01, normalization = 3.70e+03, conv = false
(0) 16:47:05 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.51e-01, limit = 1.50e-01, normalization = 3.70e+03, conv = false
(2) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(1) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:05 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:05 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 8250 window 4 iteration 4 repeat (re-sample)
    8250 1.982718    23886      185      150        5     4578        7 3 3 33 
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.86e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.86e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.86e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.86e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 8500 window 4 iteration 5 repeat (re-sample)
    8500 2.046783    23920      193      151        4     4599        6 3 4 34 
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.69e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.69e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.69e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.69e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.86e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.86e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.86e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.86e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 8750 window 4 iteration 6 repeat (re-sample)
    8750 2.1142470000000002    24005      201      147        6     4611        7 3 5 35 
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.29e-01, limit = 1.50e-01, normalization = 3.13e+03, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.29e-01, limit = 1.50e-01, normalization = 3.13e+03, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.29e-01, limit = 1.50e-01, normalization = 3.13e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.29e-01, limit = 1.50e-01, normalization = 3.13e+03, conv = false
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 9000 window 4 iteration 7 repeat (re-sample)
    9000 2.1798649999999999    24108        0        0        5     4707        7 3 6 36 
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.84e-01, limit = 1.50e-01, normalization = 4.47e+04, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.84e-01, limit = 1.50e-01, normalization = 4.47e+04, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.84e-01, limit = 1.50e-01, normalization = 4.47e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.84e-01, limit = 1.50e-01, normalization = 4.47e+04, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.27e-01, limit = 1.50e-01, normalization = 3.66e+03, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.27e-01, limit = 1.50e-01, normalization = 3.66e+03, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.27e-01, limit = 1.50e-01, normalization = 3.66e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.27e-01, limit = 1.50e-01, normalization = 3.66e+03, conv = false
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 9250 window 4 iteration 8 repeat (re-sample)
    9250 2.2415690000000001    24179      194      154        7     4632        7 3 7 37 
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.22e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.22e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.22e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.08e-01, limit = 1.50e-01, normalization = 3.41e+03, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.22e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.08e-01, limit = 1.50e-01, normalization = 3.41e+03, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.08e-01, limit = 1.50e-01, normalization = 3.41e+03, conv = false
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.08e-01, limit = 1.50e-01, normalization = 3.41e+03, conv = false
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 9500 window 4 iteration 9 repeat (re-sample)
    9500 2.3047800000000001    24308      192      153        8     4659        7 3 8 38 
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.64e-01, limit = 1.50e-01, normalization = 4.09e+04, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.86e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.64e-01, limit = 1.50e-01, normalization = 4.09e+04, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.86e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.64e-01, limit = 1.50e-01, normalization = 4.09e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.64e-01, limit = 1.50e-01, normalization = 4.09e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.86e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.86e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 9750 window 4 iteration 10 repeat (re-sample)
    9750 2.3680410000000003    24371      196      144        4     4692        7 3 9 39 
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.01e-01, limit = 1.50e-01, normalization = 3.90e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.01e-01, limit = 1.50e-01, normalization = 3.90e+04, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.01e-01, limit = 1.50e-01, normalization = 3.90e+04, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.01e-01, limit = 1.50e-01, normalization = 3.90e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.45e-01, limit = 1.50e-01, normalization = 3.19e+03, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.45e-01, limit = 1.50e-01, normalization = 3.19e+03, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.45e-01, limit = 1.50e-01, normalization = 3.19e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.45e-01, limit = 1.50e-01, normalization = 3.19e+03, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 10000 window 4 iteration 1 complete
   10000 2.4337120000000003    24297        0        0        6     4644        8 4 0 40 
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.15e-01, limit = 1.50e-01, normalization = 4.66e+04, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.15e-01, limit = 1.50e-01, normalization = 4.66e+04, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.15e-01, limit = 1.50e-01, normalization = 4.66e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.15e-01, limit = 1.50e-01, normalization = 4.66e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.05e-01, limit = 1.50e-01, normalization = 3.68e+03, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.05e-01, limit = 1.50e-01, normalization = 3.68e+03, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.05e-01, limit = 1.50e-01, normalization = 3.68e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.05e-01, limit = 1.50e-01, normalization = 3.68e+03, conv = false
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 10250 window 5 iteration 2 repeat (re-sample)
   10250 2.4958110000000002    24216      192      153        4     4701        7 4 1 41 
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.22e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.22e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.22e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.22e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.77e-01, limit = 1.50e-01, normalization = 3.24e+03, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.77e-01, limit = 1.50e-01, normalization = 3.24e+03, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.77e-01, limit = 1.50e-01, normalization = 3.24e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.77e-01, limit = 1.50e-01, normalization = 3.24e+03, conv = false
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 10500 window 5 iteration 3 repeat (re-sample)
   10500 2.560149    24245      191      144        6     4665        8 4 2 42 
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.31e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.31e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.31e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.31e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 10750 window 5 iteration 4 repeat (re-sample)
   10750 2.6228600000000002    24143      199      153        7     4632        7 4 3 43 
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.11e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = true
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.11e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = true
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.11e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = true
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.41e-01, limit = 1.50e-01, normalization = 3.74e+03, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.41e-01, limit = 1.50e-01, normalization = 3.74e+03, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.11e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = true
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.41e-01, limit = 1.50e-01, normalization = 3.74e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.41e-01, limit = 1.50e-01, normalization = 3.74e+03, conv = false
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 11000 window 5 iteration 5 repeat (re-sample)
   11000 2.6843620000000001    24151        0        0        6     4614        7 4 4 44 
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.75e-01, limit = 1.50e-01, normalization = 4.52e+04, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.75e-01, limit = 1.50e-01, normalization = 4.52e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.75e-01, limit = 1.50e-01, normalization = 4.52e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.10e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.75e-01, limit = 1.50e-01, normalization = 4.52e+04, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.10e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.10e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.10e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 11250 window 5 iteration 6 repeat (re-sample)
   11250 2.744008    24172      175      140        6     4623        7 4 5 45 
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.90e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.90e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.90e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.99e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.99e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.90e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.99e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.99e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 11500 window 5 iteration 7 repeat (re-sample)
   11500 2.8105230000000003    24183      203      151        3     4611        8 4 6 46 
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.49e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = true
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.49e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = true
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.49e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = true
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.49e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = true
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.01e-01, limit = 1.50e-01, normalization = 3.13e+03, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.01e-01, limit = 1.50e-01, normalization = 3.13e+03, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.01e-01, limit = 1.50e-01, normalization = 3.13e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.01e-01, limit = 1.50e-01, normalization = 3.13e+03, conv = false
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 11750 window 5 iteration 8 repeat (re-sample)
   11750 2.8751570000000002    24027      199      149        6     4554        7 4 7 47 
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.45e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = true
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.45e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = true
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.45e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = true
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.94e-01, limit = 1.50e-01, normalization = 3.54e+03, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.45e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = true
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.94e-01, limit = 1.50e-01, normalization = 3.54e+03, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.94e-01, limit = 1.50e-01, normalization = 3.54e+03, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.94e-01, limit = 1.50e-01, normalization = 3.54e+03, conv = false
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 12000 window 5 iteration 9 repeat (re-sample)
   12000 2.9411020000000003    24106        0        0        8     4566        7 4 8 48 
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.56e-01, limit = 1.50e-01, normalization = 4.52e+04, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.56e-01, limit = 1.50e-01, normalization = 4.52e+04, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.56e-01, limit = 1.50e-01, normalization = 4.52e+04, conv = false
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.56e-01, limit = 1.50e-01, normalization = 4.52e+04, conv = false
(3) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.62e-01, limit = 1.50e-01, normalization = 3.20e+03, conv = false
(1) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.62e-01, limit = 1.50e-01, normalization = 3.20e+03, conv = false
(2) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.62e-01, limit = 1.50e-01, normalization = 3.20e+03, conv = false
(3) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.62e-01, limit = 1.50e-01, normalization = 3.20e+03, conv = false
(2) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(3) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:06 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:06 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 12250 window 5 iteration 10 repeat (re-sample)
   12250 3.005471    24139      166      133        1     4551        7 4 9 49 
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.68e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.68e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.68e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.68e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.41e-01, limit = 1.50e-01, normalization = 3.48e+03, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.41e-01, limit = 1.50e-01, normalization = 3.48e+03, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.41e-01, limit = 1.50e-01, normalization = 3.48e+03, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.41e-01, limit = 1.50e-01, normalization = 3.48e+03, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 12500 window 5 iteration 1 complete
   12500 3.0754280000000001    24220      198      140        0     4530        7 5 0 50 
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.14e-01, limit = 1.50e-01, normalization = 3.97e+04, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.14e-01, limit = 1.50e-01, normalization = 3.97e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.14e-01, limit = 1.50e-01, normalization = 3.97e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.14e-01, limit = 1.50e-01, normalization = 3.97e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.36e-01, limit = 1.50e-01, normalization = 3.59e+03, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.36e-01, limit = 1.50e-01, normalization = 3.59e+03, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.36e-01, limit = 1.50e-01, normalization = 3.59e+03, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.36e-01, limit = 1.50e-01, normalization = 3.59e+03, conv = false
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 12750 window 6 iteration 2 repeat (re-sample)
   12750 3.1402940000000004    24279      219      143        2     4593        6 5 1 51 
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.84e-01, limit = 1.50e-01, normalization = 4.09e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.84e-01, limit = 1.50e-01, normalization = 4.09e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.84e-01, limit = 1.50e-01, normalization = 4.09e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.84e-01, limit = 1.50e-01, normalization = 4.09e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.78e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.78e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.78e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.78e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 13000 window 6 iteration 3 repeat (re-sample)
   13000 3.2064970000000002    24342        0        0        4     4635        7 5 2 52 
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.60e-01, limit = 1.50e-01, normalization = 4.55e+04, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.60e-01, limit = 1.50e-01, normalization = 4.55e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.60e-01, limit = 1.50e-01, normalization = 4.55e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.60e-01, limit = 1.50e-01, normalization = 4.55e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.37e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.37e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.37e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.37e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 13250 window 6 iteration 4 repeat (re-sample)
   13250 3.2706440000000003    24350      217      171        2     4659        6 5 3 53 
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.96e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.96e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.96e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.96e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.32e-01, limit = 1.50e-01, normalization = 3.81e+03, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.32e-01, limit = 1.50e-01, normalization = 3.81e+03, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.32e-01, limit = 1.50e-01, normalization = 3.81e+03, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.32e-01, limit = 1.50e-01, normalization = 3.81e+03, conv = false
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 13500 window 6 iteration 5 repeat (re-sample)
   13500 3.333793    24449      181      129        4     4785        6 5 4 54 
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.52e-01, limit = 1.50e-01, normalization = 4.22e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.52e-01, limit = 1.50e-01, normalization = 4.22e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.33e-01, limit = 1.50e-01, normalization = 3.13e+03, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.52e-01, limit = 1.50e-01, normalization = 4.22e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.33e-01, limit = 1.50e-01, normalization = 3.13e+03, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.52e-01, limit = 1.50e-01, normalization = 4.22e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.33e-01, limit = 1.50e-01, normalization = 3.13e+03, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.33e-01, limit = 1.50e-01, normalization = 3.13e+03, conv = false
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 13750 window 6 iteration 6 repeat (re-sample)
   13750 3.3970750000000001    24425      184      126        3     4800        6 5 5 55 
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.12e-01, limit = 1.50e-01, normalization = 3.16e+03, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.12e-01, limit = 1.50e-01, normalization = 3.16e+03, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.12e-01, limit = 1.50e-01, normalization = 3.16e+03, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.12e-01, limit = 1.50e-01, normalization = 3.16e+03, conv = false
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 14000 window 6 iteration 7 repeat (re-sample)
   14000 3.4584960000000002    24419        0        0        5     4746        7 5 6 56 
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.61e-01, limit = 1.50e-01, normalization = 4.58e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.61e-01, limit = 1.50e-01, normalization = 4.58e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.61e-01, limit = 1.50e-01, normalization = 4.58e+04, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.61e-01, limit = 1.50e-01, normalization = 4.58e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.32e-01, limit = 1.50e-01, normalization = 3.78e+03, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.32e-01, limit = 1.50e-01, normalization = 3.78e+03, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.32e-01, limit = 1.50e-01, normalization = 3.78e+03, conv = false
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.32e-01, limit = 1.50e-01, normalization = 3.78e+03, conv = false
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 14250 window 6 iteration 8 repeat (re-sample)
   14250 3.5228100000000002    24408      199      165        5     4776        7 5 7 57 
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.37e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.37e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.37e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.37e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.90e-01, limit = 1.50e-01, normalization = 3.32e+03, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.90e-01, limit = 1.50e-01, normalization = 3.32e+03, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.90e-01, limit = 1.50e-01, normalization = 3.32e+03, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.90e-01, limit = 1.50e-01, normalization = 3.32e+03, conv = false
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 14500 window 6 iteration 9 repeat (re-sample)
   14500 3.5898280000000002    24308      189      132        3     4755        6 5 8 58 
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.60e-01, limit = 1.50e-01, normalization = 3.78e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.60e-01, limit = 1.50e-01, normalization = 3.78e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.60e-01, limit = 1.50e-01, normalization = 3.78e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.90e-01, limit = 1.50e-01, normalization = 3.33e+03, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.90e-01, limit = 1.50e-01, normalization = 3.33e+03, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.60e-01, limit = 1.50e-01, normalization = 3.78e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.90e-01, limit = 1.50e-01, normalization = 3.33e+03, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.90e-01, limit = 1.50e-01, normalization = 3.33e+03, conv = false
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 14750 window 6 iteration 10 repeat (re-sample)
   14750 3.6530870000000002    24445      200      160        5     4755        6 5 9 59 
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.68e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.68e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.68e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.68e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.22e-01, limit = 1.50e-01, normalization = 3.18e+03, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.22e-01, limit = 1.50e-01, normalization = 3.18e+03, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.22e-01, limit = 1.50e-01, normalization = 3.18e+03, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.22e-01, limit = 1.50e-01, normalization = 3.18e+03, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 15000 window 6 iteration 1 complete
   15000 3.71943    24444        0        0        1     4659        6 6 0 60 
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.83e-01, limit = 1.50e-01, normalization = 4.50e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.83e-01, limit = 1.50e-01, normalization = 4.50e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.83e-01, limit = 1.50e-01, normalization = 4.50e+04, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.83e-01, limit = 1.50e-01, normalization = 4.50e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.64e-01, limit = 1.50e-01, normalization = 3.81e+03, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.64e-01, limit = 1.50e-01, normalization = 3.81e+03, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.64e-01, limit = 1.50e-01, normalization = 3.81e+03, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.64e-01, limit = 1.50e-01, normalization = 3.81e+03, conv = false
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 15250 window 7 iteration 2 repeat (re-sample)
   15250 3.7823260000000003    24478      185      150        8     4665        6 6 1 61 
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.67e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.67e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.59e-01, limit = 1.50e-01, normalization = 3.51e+03, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.67e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.67e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.59e-01, limit = 1.50e-01, normalization = 3.51e+03, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.59e-01, limit = 1.50e-01, normalization = 3.51e+03, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.59e-01, limit = 1.50e-01, normalization = 3.51e+03, conv = false
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 15500 window 7 iteration 3 repeat (re-sample)
   15500 3.8435350000000001    24449      193      139        2     4704        7 6 2 62 
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 3.89e+04, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 3.89e+04, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 3.89e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 3.89e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.13e-01, limit = 1.50e-01, normalization = 3.35e+03, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.13e-01, limit = 1.50e-01, normalization = 3.35e+03, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.13e-01, limit = 1.50e-01, normalization = 3.35e+03, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.13e-01, limit = 1.50e-01, normalization = 3.35e+03, conv = false
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 15750 window 7 iteration 4 repeat (re-sample)
   15750 3.9081490000000003    24545      194      141        5     4665        7 6 3 63 
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.75e-01, limit = 1.50e-01, normalization = 4.05e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.75e-01, limit = 1.50e-01, normalization = 4.05e+04, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.75e-01, limit = 1.50e-01, normalization = 4.05e+04, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.75e-01, limit = 1.50e-01, normalization = 4.05e+04, conv = false
(1) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.87e-01, limit = 1.50e-01, normalization = 3.56e+03, conv = false
(2) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.87e-01, limit = 1.50e-01, normalization = 3.56e+03, conv = false
(3) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.87e-01, limit = 1.50e-01, normalization = 3.56e+03, conv = false
(0) 16:47:07 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.87e-01, limit = 1.50e-01, normalization = 3.56e+03, conv = false
(1) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(2) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 16000 window 7 iteration 5 repeat (re-sample)
(3) 16:47:07 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(3) 16:47:07 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
   16000 3.9735830000000001    24477        0        0        2     4773        6 6 4 64 
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.49e+04, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.49e+04, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.49e+04, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.49e+04, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.71e-01, limit = 1.50e-01, normalization = 3.86e+03, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.71e-01, limit = 1.50e-01, normalization = 3.86e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.71e-01, limit = 1.50e-01, normalization = 3.86e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.71e-01, limit = 1.50e-01, normalization = 3.86e+03, conv = false
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 16250 window 7 iteration 6 repeat (re-sample)
   16250 4.0372519999999996    24475      209      166        4     4788        7 6 5 65 
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.76e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.76e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.76e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.76e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 16500 window 7 iteration 7 repeat (re-sample)
   16500 4.1007239999999996    24438      213      159        5     4746        7 6 6 66 
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.60e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.60e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.60e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.93e-01, limit = 1.50e-01, normalization = 3.48e+03, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.93e-01, limit = 1.50e-01, normalization = 3.48e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.93e-01, limit = 1.50e-01, normalization = 3.48e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.60e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = false
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.93e-01, limit = 1.50e-01, normalization = 3.48e+03, conv = false
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 16750 window 7 iteration 8 repeat (re-sample)
   16750 4.1673589999999994    24465      184      136        6     4818        7 6 7 67 
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.30e-01, limit = 1.50e-01, normalization = 4.06e+04, conv = true
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.30e-01, limit = 1.50e-01, normalization = 4.06e+04, conv = true
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.30e-01, limit = 1.50e-01, normalization = 4.06e+04, conv = true
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.30e-01, limit = 1.50e-01, normalization = 4.06e+04, conv = true
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.49e-01, limit = 1.50e-01, normalization = 3.28e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.49e-01, limit = 1.50e-01, normalization = 3.28e+03, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.49e-01, limit = 1.50e-01, normalization = 3.28e+03, conv = false
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.49e-01, limit = 1.50e-01, normalization = 3.28e+03, conv = false
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 17000 window 7 iteration 9 repeat (re-sample)
   17000 4.2331529999999997    24297        0        0        3     4779        8 6 8 68 
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.59e-01, limit = 1.50e-01, normalization = 4.37e+04, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.59e-01, limit = 1.50e-01, normalization = 4.37e+04, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.59e-01, limit = 1.50e-01, normalization = 4.37e+04, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.59e-01, limit = 1.50e-01, normalization = 4.37e+04, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.98e-01, limit = 1.50e-01, normalization = 3.50e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.98e-01, limit = 1.50e-01, normalization = 3.50e+03, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.98e-01, limit = 1.50e-01, normalization = 3.50e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.98e-01, limit = 1.50e-01, normalization = 3.50e+03, conv = false
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 17250 window 7 iteration 10 repeat (re-sample)
   17250 4.2956240000000001    24254      208      169        6     4767        7 6 9 69 
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.51e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.51e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.51e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.51e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.83e-01, limit = 1.50e-01, normalization = 3.43e+03, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.83e-01, limit = 1.50e-01, normalization = 3.43e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.83e-01, limit = 1.50e-01, normalization = 3.43e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.83e-01, limit = 1.50e-01, normalization = 3.43e+03, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 17500 window 7 iteration 1 complete
   17500 4.360093    24320      164      122        1     4773        6 7 0 70 
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.81e-01, limit = 1.50e-01, normalization = 3.12e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.81e-01, limit = 1.50e-01, normalization = 3.12e+03, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.81e-01, limit = 1.50e-01, normalization = 3.12e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.81e-01, limit = 1.50e-01, normalization = 3.12e+03, conv = false
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 17750 window 8 iteration 2 repeat (re-sample)
   17750 4.425376    24335      183      136        5     4713        7 7 1 71 
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.44e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = true
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.44e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = true
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.44e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = true
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.63e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.63e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.44e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = true
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.63e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.63e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 18000 window 8 iteration 3 repeat (re-sample)
   18000 4.4876139999999998    24250        0        0        4     4683        6 7 2 72 
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.36e-01, limit = 1.50e-01, normalization = 4.44e+04, conv = true
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.36e-01, limit = 1.50e-01, normalization = 4.44e+04, conv = true
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.40e-01, limit = 1.50e-01, normalization = 3.64e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.36e-01, limit = 1.50e-01, normalization = 4.44e+04, conv = true
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.36e-01, limit = 1.50e-01, normalization = 4.44e+04, conv = true
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.40e-01, limit = 1.50e-01, normalization = 3.64e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.40e-01, limit = 1.50e-01, normalization = 3.64e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.40e-01, limit = 1.50e-01, normalization = 3.64e+03, conv = false
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 18250 window 8 iteration 4 repeat (re-sample)
   18250 4.5517059999999994    24187      177      135        4     4656        6 7 3 73 
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.99e-01, limit = 1.50e-01, normalization = 4.02e+04, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.99e-01, limit = 1.50e-01, normalization = 4.02e+04, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.66e-01, limit = 1.50e-01, normalization = 3.69e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.99e-01, limit = 1.50e-01, normalization = 4.02e+04, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.66e-01, limit = 1.50e-01, normalization = 3.69e+03, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.99e-01, limit = 1.50e-01, normalization = 4.02e+04, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.66e-01, limit = 1.50e-01, normalization = 3.69e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.66e-01, limit = 1.50e-01, normalization = 3.69e+03, conv = false
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 18500 window 8 iteration 5 repeat (re-sample)
   18500 4.6198920000000001    24331      206      161        8     4671        7 7 4 74 
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.79e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.79e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.44e-01, limit = 1.50e-01, normalization = 3.17e+03, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.79e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.44e-01, limit = 1.50e-01, normalization = 3.17e+03, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.79e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.44e-01, limit = 1.50e-01, normalization = 3.17e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.44e-01, limit = 1.50e-01, normalization = 3.17e+03, conv = false
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 18750 window 8 iteration 6 repeat (re-sample)
   18750 4.6840729999999997    24317      222      175        2     4698        6 7 5 75 
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.38e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = true
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.38e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = true
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.38e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = true
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.41e-01, limit = 1.50e-01, normalization = 3.22e+03, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.41e-01, limit = 1.50e-01, normalization = 3.22e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.38e-01, limit = 1.50e-01, normalization = 4.17e+04, conv = true
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.41e-01, limit = 1.50e-01, normalization = 3.22e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.41e-01, limit = 1.50e-01, normalization = 3.22e+03, conv = false
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 19000 window 8 iteration 7 repeat (re-sample)
   19000 4.7452860000000001    24456        0        0        6     4638        7 7 6 76 
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.74e-01, limit = 1.50e-01, normalization = 4.50e+04, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.74e-01, limit = 1.50e-01, normalization = 4.50e+04, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.74e-01, limit = 1.50e-01, normalization = 4.50e+04, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.74e-01, limit = 1.50e-01, normalization = 4.50e+04, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.32e-01, limit = 1.50e-01, normalization = 3.94e+03, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.32e-01, limit = 1.50e-01, normalization = 3.94e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.32e-01, limit = 1.50e-01, normalization = 3.94e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.32e-01, limit = 1.50e-01, normalization = 3.94e+03, conv = false
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 19250 window 8 iteration 8 repeat (re-sample)
   19250 4.8082669999999998    24516      205      165        7     4695        7 7 7 77 
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.52e-01, limit = 1.50e-01, normalization = 4.03e+04, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.52e-01, limit = 1.50e-01, normalization = 4.03e+04, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.52e-01, limit = 1.50e-01, normalization = 4.03e+04, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.16e-01, limit = 1.50e-01, normalization = 3.57e+03, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.16e-01, limit = 1.50e-01, normalization = 3.57e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.52e-01, limit = 1.50e-01, normalization = 4.03e+04, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.16e-01, limit = 1.50e-01, normalization = 3.57e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.16e-01, limit = 1.50e-01, normalization = 3.57e+03, conv = false
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 19500 window 8 iteration 9 repeat (re-sample)
   19500 4.8718759999999994    24511      193      142        6     4689        6 7 8 78 
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.57e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.57e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.57e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.57e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.47e-01, limit = 1.50e-01, normalization = 3.14e+03, conv = false
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.47e-01, limit = 1.50e-01, normalization = 3.14e+03, conv = false
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.47e-01, limit = 1.50e-01, normalization = 3.14e+03, conv = false
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.47e-01, limit = 1.50e-01, normalization = 3.14e+03, conv = false
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 19750 window 8 iteration 10 repeat (re-sample)
   19750 4.9383019999999993    24481      216      164        1     4698        6 7 9 79 
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.43e-01, limit = 1.50e-01, normalization = 3.90e+04, conv = true
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.95e-01, limit = 1.50e-01, normalization = 2.97e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.43e-01, limit = 1.50e-01, normalization = 3.90e+04, conv = true
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.95e-01, limit = 1.50e-01, normalization = 2.97e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.43e-01, limit = 1.50e-01, normalization = 3.90e+04, conv = true
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.43e-01, limit = 1.50e-01, normalization = 3.90e+04, conv = true
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.95e-01, limit = 1.50e-01, normalization = 2.97e+03, conv = false
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.95e-01, limit = 1.50e-01, normalization = 2.97e+03, conv = false
(3) 16:47:08 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:08 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(1) 16:47:08 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(1) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
(3) 16:47:08 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
(2) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
(2) 16:47:08 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
(1) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
(1) 16:47:08 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
(0) 16:47:08 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:08 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:08 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
Fix precice: step 20000 window 8 iteration 1 complete
(0) 16:47:08 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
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
Gas reactions     = 0 (0K)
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
Surface-reactions/particle/step: 0
Collision-attempts/particle/step: 0.00738214
Collisions/particle/step: 0.0057366
Gas-reactions/particle/step: 0

Particles: 6126.75 ave 10008 max 1554 min
Histogram: 1 0 0 1 0 0 0 0 1 1
Cells:     1181.25 ave 2610 max 138 min
Histogram: 1 1 0 0 0 1 0 0 0 1
GhostCell: 102.75 ave 185 max 32 min
Histogram: 1 0 1 0 0 1 0 0 0 1
EmptyCell: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
Surfs:     50 ave 50 max 50 min
Histogram: 4 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
