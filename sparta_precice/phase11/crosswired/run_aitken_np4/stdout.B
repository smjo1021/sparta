SPARTA (27 Aug 2026)
Running on 4 MPI task(s)
Created orthogonal box = (-0.2 0 -0.5) to (0.65 0.4 0.5)
Created 450 child grid cells
  CPU time = 0.000296 secs
  create/ghost percent = 62.5 37.5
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
  CPU time = 0.000284 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 34.1549 23.9437 1.05634 32.3944 8.4507 25.7042 0.352113
  surf2grid time = 9.2e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 23.913 13.0435 14.1304 9.78261 8.69565 19.5652
Custom surf attributes set = 0
Custom surf attributes set = 50
(2) 16:47:10 [cplscheme::CouplingSchemeConfiguration]:1215 in setParallelAcceleration: [36mWARNING: ][0mYou configured participant "SPARTA-B" in a parallel-implicit coupling scheme with "Aitken" acceleration, which is known to perform bad in parallel coupling schemes. See https://precice.org/configuration-acceleration.html#dynamic-aitken-under-relaxation for details. Consider switching to a serial-implicit coupling scheme or changing the acceleration method.
(1) 16:47:10 [cplscheme::CouplingSchemeConfiguration]:1215 in setParallelAcceleration: [36mWARNING: ][0mYou configured participant "SPARTA-B" in a parallel-implicit coupling scheme with "Aitken" acceleration, which is known to perform bad in parallel coupling schemes. See https://precice.org/configuration-acceleration.html#dynamic-aitken-under-relaxation for details. Consider switching to a serial-implicit coupling scheme or changing the acceleration method.
(1) 16:47:10 [cplscheme::CouplingSchemeConfiguration]:1215 in setParallelAcceleration: [36mWARNING: ][0mYou configured participant "SPARTA-B" in a parallel-implicit coupling scheme with "Aitken" acceleration, which is known to perform bad in parallel coupling schemes. See https://precice.org/configuration-acceleration.html#dynamic-aitken-under-relaxation for details. Consider switching to a serial-implicit coupling scheme or changing the acceleration method.
(3) 16:47:10 [cplscheme::CouplingSchemeConfiguration]:1215 in setParallelAcceleration: [36mWARNING: ][0mYou configured participant "SPARTA-B" in a parallel-implicit coupling scheme with "Aitken" acceleration, which is known to perform bad in parallel coupling schemes. See https://precice.org/configuration-acceleration.html#dynamic-aitken-under-relaxation for details. Consider switching to a serial-implicit coupling scheme or changing the acceleration method.
(3) 16:47:10 [cplscheme::CouplingSchemeConfiguration]:1215 in setParallelAcceleration: [36mWARNING: ][0mYou configured participant "SPARTA-B" in a parallel-implicit coupling scheme with "Aitken" acceleration, which is known to perform bad in parallel coupling schemes. See https://precice.org/configuration-acceleration.html#dynamic-aitken-under-relaxation for details. Consider switching to a serial-implicit coupling scheme or changing the acceleration method.
(2) 16:47:10 [cplscheme::CouplingSchemeConfiguration]:1215 in setParallelAcceleration: [36mWARNING: ][0mYou configured participant "SPARTA-B" in a parallel-implicit coupling scheme with "Aitken" acceleration, which is known to perform bad in parallel coupling schemes. See https://precice.org/configuration-acceleration.html#dynamic-aitken-under-relaxation for details. Consider switching to a serial-implicit coupling scheme or changing the acceleration method.
(0) 16:47:10 [cplscheme::CouplingSchemeConfiguration]:1215 in setParallelAcceleration: [36mWARNING: ][0mYou configured participant "SPARTA-B" in a parallel-implicit coupling scheme with "Aitken" acceleration, which is known to perform bad in parallel coupling schemes. See https://precice.org/configuration-acceleration.html#dynamic-aitken-under-relaxation for details. Consider switching to a serial-implicit coupling scheme or changing the acceleration method.
(0) 16:47:10 [cplscheme::CouplingSchemeConfiguration]:1215 in setParallelAcceleration: [36mWARNING: ][0mYou configured participant "SPARTA-B" in a parallel-implicit coupling scheme with "Aitken" acceleration, which is known to perform bad in parallel coupling schemes. See https://precice.org/configuration-acceleration.html#dynamic-aitken-under-relaxation for details. Consider switching to a serial-implicit coupling scheme or changing the acceleration method.
(0) 16:47:10 [impl::ParticipantImpl]:184 in configure: [0mThis is preCICE version 3.5.0
(0) 16:47:10 [impl::ParticipantImpl]:185 in configure: [0mRevision info: no-info [git failed to run]
(0) 16:47:10 [impl::ParticipantImpl]:204 in configure: [0mBuild type: Release (without debug log)
(0) 16:47:10 [impl::ParticipantImpl]:206 in configure: [0mWorking directory "/Users/ay807100/Documents/Codebase/sparta_new/sparta_precice/phase11/crosswired/run_aitken_np4"
(0) 16:47:10 [impl::ParticipantImpl]:210 in configure: [0mConfiguring preCICE with configuration "precice-config.xml"
(0) 16:47:10 [impl::ParticipantImpl]:211 in configure: [0mI am participant "SPARTA-B"
(1) 16:47:10 [com::Communication]:34 in connectIntraComm: [0mConnecting Secondary rank #0 to Primary rank
(3) 16:47:10 [com::Communication]:34 in connectIntraComm: [0mConnecting Secondary rank #2 to Primary rank
(2) 16:47:10 [com::Communication]:34 in connectIntraComm: [0mConnecting Secondary rank #1 to Primary rank
(0) 16:47:10 [com::Communication]:28 in connectIntraComm: [0mConnecting Primary rank to 3 Secondary ranks
Fix precice: participant SPARTA-B, mesh Mesh-B, preCICE 3.5.0;no-info [git failed to run];PRECICE_FEATURE_MPI_COMMUNICATION=Y;PRECICE_FEATURE_PETSC_MAPPING=Y;PRECICE_FEATURE_GINKGO_MAPPING=Y;PRECICE_FEATURE_PYTHON_ACTIONS=Y;PRECICE_BINDINGS_C=Y;PRECICE_BINDINGS_FORTRAN=Y;CXX=AppleClang;CXXFLAGS= -O3 -DNDEBUG;LDFLAGS=
Creating particles ...
Created 18416 particles
  CPU time = 0.000364 secs
Fix precice: registered 50 vertices on mesh Mesh-B (2-d)
(2) 16:47:10 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(1) 16:47:10 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(0) 16:47:10 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(3) 16:47:10 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(3) 16:47:10 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(1) 16:47:10 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(2) 16:47:10 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(0) 16:47:10 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(1) 16:47:10 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(1) 16:47:10 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(0) 16:47:10 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(2) 16:47:10 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(2) 16:47:10 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(3) 16:47:10 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(3) 16:47:10 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(0) 16:47:10 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(3) 16:47:10 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(1) 16:47:10 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(2) 16:47:10 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(0) 16:47:10 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(3) 16:47:10 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(1) 16:47:10 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(0) 16:47:10 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(2) 16:47:10 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(3) 16:47:10 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(1) 16:47:10 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(2) 16:47:10 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(0) 16:47:10 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(3) 16:47:10 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(1) 16:47:10 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(2) 16:47:10 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(0) 16:47:10 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(3) 16:47:10 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(0) 16:47:10 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(1) 16:47:10 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(2) 16:47:10 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(3) 16:47:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 12
(0) 16:47:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 13
(1) 16:47:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 13
(2) 16:47:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 12
(1) 16:47:10 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(0) 16:47:10 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(3) 16:47:10 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(2) 16:47:10 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(1) 16:47:10 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(0) 16:47:10 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(0) 16:47:10 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(3) 16:47:10 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(3) 16:47:10 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(2) 16:47:10 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(1) 16:47:10 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(2) 16:47:10 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(3) 16:47:10 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(3) 16:47:10 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(3) 16:47:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 12
(0) 16:47:10 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(1) 16:47:10 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(1) 16:47:10 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(1) 16:47:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 13
(2) 16:47:10 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(2) 16:47:10 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(2) 16:47:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 12
(0) 16:47:10 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(0) 16:47:10 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 13
(0) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:47:10 [impl::ParticipantImpl]:297 in initialize: [0mit 1 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(3) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(2) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(1) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(1) 16:47:10 [impl::ParticipantImpl]:297 in initialize: [0mit 1 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:10 [impl::ParticipantImpl]:297 in initialize: [0mit 1 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(3) 16:47:10 [impl::ParticipantImpl]:297 in initialize: [0mit 1 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 1.5625 1.5625 1.5625
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.0224113 0.0209274 0.0238953
  total     (ave,min,max) = 3.10386 3.10237 3.10534
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel f_2[2] f_2[3] f_2[4] 
       0 0    18416        0        0        0      450        1 0 0 0 
(2) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.00e+00, limit = 1.50e-01, normalization = 8.49e+04, conv = false
(0) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.00e+00, limit = 1.50e-01, normalization = 8.49e+04, conv = false
(1) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.00e+00, limit = 1.50e-01, normalization = 8.49e+04, conv = false
(3) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.00e+00, limit = 1.50e-01, normalization = 8.49e+04, conv = false
(2) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 1.00e+00, limit = 1.50e-01, normalization = 1.16e+04, conv = false
(1) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 1.00e+00, limit = 1.50e-01, normalization = 1.16e+04, conv = false
(3) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 1.00e+00, limit = 1.50e-01, normalization = 1.16e+04, conv = false
(0) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 1.00e+00, limit = 1.50e-01, normalization = 1.16e+04, conv = false
(3) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(1) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 250 window 1 iteration 2 repeat (re-sample)
     250 0.019427    18049       70       53        3     1638        2 0 1 1 
(1) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 3.36e-01, limit = 1.50e-01, normalization = 6.00e+04, conv = false
(3) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 3.36e-01, limit = 1.50e-01, normalization = 6.00e+04, conv = false
(2) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 3.36e-01, limit = 1.50e-01, normalization = 6.00e+04, conv = false
(0) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 3.36e-01, limit = 1.50e-01, normalization = 6.00e+04, conv = false
(3) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.79e-01, limit = 1.50e-01, normalization = 5.52e+03, conv = false
(2) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.79e-01, limit = 1.50e-01, normalization = 5.52e+03, conv = false
(1) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.79e-01, limit = 1.50e-01, normalization = 5.52e+03, conv = false
(0) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.79e-01, limit = 1.50e-01, normalization = 5.52e+03, conv = false
(1) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(1) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(3) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 500 window 1 iteration 3 repeat (re-sample)
     500 0.04594899999999999    17717       69       56        6     2952        3 0 2 2 
(1) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.75e-01, limit = 1.50e-01, normalization = 5.14e+04, conv = false
(3) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.75e-01, limit = 1.50e-01, normalization = 5.14e+04, conv = false
(0) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.75e-01, limit = 1.50e-01, normalization = 5.14e+04, conv = false
(2) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.75e-01, limit = 1.50e-01, normalization = 5.14e+04, conv = false
(1) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.08e-01, limit = 1.50e-01, normalization = 4.02e+03, conv = false
(3) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.08e-01, limit = 1.50e-01, normalization = 4.02e+03, conv = false
(2) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.08e-01, limit = 1.50e-01, normalization = 4.02e+03, conv = false
(0) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.08e-01, limit = 1.50e-01, normalization = 4.02e+03, conv = false
(1) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(1) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 750 window 1 iteration 4 repeat (re-sample)
     750 0.078001999999999988    17621       85       63        2     3570        4 0 3 3 
(3) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.08e-01, limit = 1.50e-01, normalization = 4.54e+04, conv = false
(0) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.08e-01, limit = 1.50e-01, normalization = 4.54e+04, conv = false
(1) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.08e-01, limit = 1.50e-01, normalization = 4.54e+04, conv = false
(2) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.08e-01, limit = 1.50e-01, normalization = 4.54e+04, conv = false
(2) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.81e-01, limit = 1.50e-01, normalization = 4.51e+03, conv = false
(1) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.81e-01, limit = 1.50e-01, normalization = 4.51e+03, conv = false
(3) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.81e-01, limit = 1.50e-01, normalization = 4.51e+03, conv = false
(0) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.81e-01, limit = 1.50e-01, normalization = 4.51e+03, conv = false
(3) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(1) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 1000 window 1 iteration 5 repeat (re-sample)
    1000 0.11495599999999997    17985        0        0        6     3669        5 0 4 4 
(1) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.58e+04, conv = false
(2) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.58e+04, conv = false
(1) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.18e-01, limit = 1.50e-01, normalization = 4.44e+03, conv = false
(2) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.18e-01, limit = 1.50e-01, normalization = 4.44e+03, conv = false
(0) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.58e+04, conv = false
(3) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.58e+04, conv = false
(3) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.18e-01, limit = 1.50e-01, normalization = 4.44e+03, conv = false
(0) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.18e-01, limit = 1.50e-01, normalization = 4.44e+03, conv = false
(1) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(3) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 1250 window 1 iteration 6 repeat (re-sample)
    1250 0.15730599999999997    18646      113       88        4     3615        6 0 5 5 
(2) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.54e-01, limit = 1.50e-01, normalization = 4.46e+04, conv = false
(0) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.54e-01, limit = 1.50e-01, normalization = 4.46e+04, conv = false
(3) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.54e-01, limit = 1.50e-01, normalization = 4.46e+04, conv = false
(3) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.65e-01, limit = 1.50e-01, normalization = 3.57e+03, conv = false
(1) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.54e-01, limit = 1.50e-01, normalization = 4.46e+04, conv = false
(1) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.65e-01, limit = 1.50e-01, normalization = 3.57e+03, conv = false
(2) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.65e-01, limit = 1.50e-01, normalization = 3.57e+03, conv = false
(0) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.65e-01, limit = 1.50e-01, normalization = 3.57e+03, conv = false
(3) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 1500 window 1 iteration 7 repeat (re-sample)
(3) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
    1500 0.20680699999999999    19314      112       87        5     3441        6 0 6 6 
(1) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = false
(3) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = false
(3) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.84e-01, limit = 1.50e-01, normalization = 3.80e+03, conv = false
(2) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = false
(2) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.84e-01, limit = 1.50e-01, normalization = 3.80e+03, conv = false
(0) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = false
(1) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.84e-01, limit = 1.50e-01, normalization = 3.80e+03, conv = false
(0) 16:47:10 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.84e-01, limit = 1.50e-01, normalization = 3.80e+03, conv = false
(1) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(3) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:10 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:10 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 1750 window 1 iteration 8 repeat (re-sample)
    1750 0.26239100000000004    19614      128       89        2     3378        6 0 7 7 
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.28e+04, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.28e+04, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.49e-01, limit = 1.50e-01, normalization = 3.52e+03, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.49e-01, limit = 1.50e-01, normalization = 3.52e+03, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.28e+04, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.49e-01, limit = 1.50e-01, normalization = 3.52e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.28e+04, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.49e-01, limit = 1.50e-01, normalization = 3.52e+03, conv = false
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 2000 window 1 iteration 9 repeat (re-sample)
    2000 0.31966899999999998    19986        0        0        4     3420        6 0 8 8 
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.41e-01, limit = 1.50e-01, normalization = 4.45e+04, conv = true
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.41e-01, limit = 1.50e-01, normalization = 4.45e+04, conv = true
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.41e-01, limit = 1.50e-01, normalization = 4.45e+04, conv = true
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.41e-01, limit = 1.50e-01, normalization = 4.45e+04, conv = true
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.03e-01, limit = 1.50e-01, normalization = 4.25e+03, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.03e-01, limit = 1.50e-01, normalization = 4.25e+03, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.03e-01, limit = 1.50e-01, normalization = 4.25e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.03e-01, limit = 1.50e-01, normalization = 4.25e+03, conv = false
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 2250 window 1 iteration 10 repeat (re-sample)
    2250 0.37269299999999994    20290      156      120        1     3498        6 0 9 9 
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.35e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.35e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.06e-01, limit = 1.50e-01, normalization = 3.63e+03, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.35e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.06e-01, limit = 1.50e-01, normalization = 3.63e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.35e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.06e-01, limit = 1.50e-01, normalization = 3.63e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.06e-01, limit = 1.50e-01, normalization = 3.63e+03, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 2500 window 1 iteration 1 complete
    2500 0.42797200000000002    20839      145      101        2     3558        6 1 0 10 
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.59e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.59e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.59e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.59e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.68e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.68e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.68e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.68e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
Fix precice: step 2750 window 2 iteration 2 repeat (re-sample)
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
    2750 0.48799099999999995    21304      169      132        3     3666        6 1 1 11 
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.98e-01, limit = 1.50e-01, normalization = 4.30e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.98e-01, limit = 1.50e-01, normalization = 4.30e+04, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.98e-01, limit = 1.50e-01, normalization = 4.30e+04, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.98e-01, limit = 1.50e-01, normalization = 4.30e+04, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.18e-01, limit = 1.50e-01, normalization = 4.11e+03, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.18e-01, limit = 1.50e-01, normalization = 4.11e+03, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.18e-01, limit = 1.50e-01, normalization = 4.11e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.18e-01, limit = 1.50e-01, normalization = 4.11e+03, conv = false
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 3000 window 2 iteration 3 repeat (re-sample)
    3000 0.54713000000000001    21639        0        0        5     3762        7 1 2 12 
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.03e-01, limit = 1.50e-01, normalization = 4.51e+04, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.03e-01, limit = 1.50e-01, normalization = 4.51e+04, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.03e-01, limit = 1.50e-01, normalization = 4.51e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.03e-01, limit = 1.50e-01, normalization = 4.51e+04, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.48e-01, limit = 1.50e-01, normalization = 3.97e+03, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.48e-01, limit = 1.50e-01, normalization = 3.97e+03, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.48e-01, limit = 1.50e-01, normalization = 3.97e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.48e-01, limit = 1.50e-01, normalization = 3.97e+03, conv = false
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 3250 window 2 iteration 4 repeat (re-sample)
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
    3250 0.60902199999999995    21887      176      146        4     3906        8 1 3 13 
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.50e-01, limit = 1.50e-01, normalization = 3.54e+03, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.50e-01, limit = 1.50e-01, normalization = 3.54e+03, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.50e-01, limit = 1.50e-01, normalization = 3.54e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.50e-01, limit = 1.50e-01, normalization = 3.54e+03, conv = false
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 3500 window 2 iteration 5 repeat (re-sample)
    3500 0.66898800000000003    22206      188      157        9     4023        7 1 4 14 
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.91e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.88e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.88e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.88e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.88e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 3750 window 2 iteration 6 repeat (re-sample)
    3750 0.72929899999999992    22394      164      134        5     4083        7 1 5 15 
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.10e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.10e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.10e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.10e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.47e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.47e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.47e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.47e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 4000 window 2 iteration 7 repeat (re-sample)
    4000 0.79098099999999993    22565        0        0        7     4149        6 1 6 16 
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 4.43e+04, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 4.43e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 4.43e+04, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 4.43e+04, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.89e-01, limit = 1.50e-01, normalization = 3.65e+03, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.89e-01, limit = 1.50e-01, normalization = 3.65e+03, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.89e-01, limit = 1.50e-01, normalization = 3.65e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.89e-01, limit = 1.50e-01, normalization = 3.65e+03, conv = false
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 4250 window 2 iteration 8 repeat (re-sample)
    4250 0.85714499999999993    22774      163      127        4     4173        7 1 7 17 
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.97e-01, limit = 1.50e-01, normalization = 4.20e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.97e-01, limit = 1.50e-01, normalization = 4.20e+04, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.97e-01, limit = 1.50e-01, normalization = 4.20e+04, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.97e-01, limit = 1.50e-01, normalization = 4.20e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.42e-01, limit = 1.50e-01, normalization = 3.84e+03, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.42e-01, limit = 1.50e-01, normalization = 3.84e+03, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.42e-01, limit = 1.50e-01, normalization = 3.84e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.42e-01, limit = 1.50e-01, normalization = 3.84e+03, conv = false
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 4500 window 2 iteration 9 repeat (re-sample)
    4500 0.92128299999999996    22889      169      125        6     4173        7 1 8 18 
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 4.19e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 4.19e+04, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 4.19e+04, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 4.19e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.56e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.56e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.56e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.56e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 4750 window 2 iteration 10 repeat (re-sample)
    4750 0.98338099999999995    22970      198      149        8     4317        7 1 9 19 
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.96e-01, limit = 1.50e-01, normalization = 3.82e+04, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.96e-01, limit = 1.50e-01, normalization = 3.82e+04, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.96e-01, limit = 1.50e-01, normalization = 3.82e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.96e-01, limit = 1.50e-01, normalization = 3.82e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.14e-01, limit = 1.50e-01, normalization = 3.05e+03, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.14e-01, limit = 1.50e-01, normalization = 3.05e+03, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.14e-01, limit = 1.50e-01, normalization = 3.05e+03, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.14e-01, limit = 1.50e-01, normalization = 3.05e+03, conv = false
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 5000 window 2 iteration 1 complete
    5000 1.04715    23243        0        0        1     4353        7 2 0 20 
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.50e+04, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.25e-01, limit = 1.50e-01, normalization = 3.88e+03, conv = false
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.50e+04, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.25e-01, limit = 1.50e-01, normalization = 3.88e+03, conv = false
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.50e+04, conv = false
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.25e-01, limit = 1.50e-01, normalization = 3.88e+03, conv = false
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.50e+04, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.25e-01, limit = 1.50e-01, normalization = 3.88e+03, conv = false
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 5250 window 3 iteration 2 repeat (re-sample)
    5250 1.1171490000000002    23391      176      140        4     4332        7 2 1 21 
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.29e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.29e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.29e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.57e-01, limit = 1.50e-01, normalization = 3.71e+03, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.57e-01, limit = 1.50e-01, normalization = 3.71e+03, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.57e-01, limit = 1.50e-01, normalization = 3.71e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.29e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.57e-01, limit = 1.50e-01, normalization = 3.71e+03, conv = false
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 5500 window 3 iteration 3 repeat (re-sample)
    5500 1.1963270000000001    23486      186      152        7     4452        7 2 2 22 
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.35e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = true
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.35e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = true
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.35e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = true
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.35e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = true
(2) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.62e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(1) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.62e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(3) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.62e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(0) 16:47:11 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.62e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(2) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(2) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 5750 window 3 iteration 4 repeat (re-sample)
(3) 16:47:11 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:11 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
    5750 1.27335    23613      184      132       10     4461        7 2 3 23 
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.77e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.77e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.77e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.68e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.68e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.77e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.68e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.68e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 6000 window 3 iteration 5 repeat (re-sample)
    6000 1.335961    23705        0        0        4     4497        7 2 4 24 
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.05e-01, limit = 1.50e-01, normalization = 4.42e+04, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.05e-01, limit = 1.50e-01, normalization = 4.42e+04, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.05e-01, limit = 1.50e-01, normalization = 4.42e+04, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.05e-01, limit = 1.50e-01, normalization = 4.42e+04, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.26e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.26e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.26e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.26e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 6250 window 3 iteration 6 repeat (re-sample)
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
    6250 1.4009120000000002    23821      161      128        1     4548        7 2 5 25 
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 3.95e+04, conv = true
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 3.95e+04, conv = true
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 3.95e+04, conv = true
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 3.95e+04, conv = true
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.11e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.11e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.11e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.11e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 6500 window 3 iteration 7 repeat (re-sample)
    6500 1.468099    23761      191      149        8     4533        6 2 6 26 
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.43e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.43e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.43e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.43e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.68e-01, limit = 1.50e-01, normalization = 3.62e+03, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.68e-01, limit = 1.50e-01, normalization = 3.62e+03, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.68e-01, limit = 1.50e-01, normalization = 3.62e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.68e-01, limit = 1.50e-01, normalization = 3.62e+03, conv = false
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 6750 window 3 iteration 8 repeat (re-sample)
    6750 1.533212    23801      189      146        8     4476        7 2 7 27 
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.66e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.93e-01, limit = 1.50e-01, normalization = 3.46e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.66e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.66e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.93e-01, limit = 1.50e-01, normalization = 3.46e+03, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.66e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.93e-01, limit = 1.50e-01, normalization = 3.46e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.93e-01, limit = 1.50e-01, normalization = 3.46e+03, conv = false
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 7000 window 3 iteration 9 repeat (re-sample)
    7000 1.603229    23793        0        0        5     4542        7 2 8 28 
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.81e-01, limit = 1.50e-01, normalization = 4.46e+04, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.81e-01, limit = 1.50e-01, normalization = 4.46e+04, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.81e-01, limit = 1.50e-01, normalization = 4.46e+04, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.17e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.17e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.81e-01, limit = 1.50e-01, normalization = 4.46e+04, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.17e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.17e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 7250 window 3 iteration 10 repeat (re-sample)
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
    7250 1.6647860000000001    23948      168      133        8     4629        7 2 9 29 
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.38e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = true
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.38e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = true
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.38e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = true
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.38e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = true
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.64e-01, limit = 1.50e-01, normalization = 3.59e+03, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.64e-01, limit = 1.50e-01, normalization = 3.59e+03, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.64e-01, limit = 1.50e-01, normalization = 3.59e+03, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.64e-01, limit = 1.50e-01, normalization = 3.59e+03, conv = false
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 7500 window 3 iteration 1 complete
    7500 1.7318980000000002    23956      219      161        4     4632        7 3 0 30 
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = true
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = true
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.43e-01, limit = 1.50e-01, normalization = 3.01e+03, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = true
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.43e-01, limit = 1.50e-01, normalization = 3.01e+03, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = true
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.43e-01, limit = 1.50e-01, normalization = 3.01e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.43e-01, limit = 1.50e-01, normalization = 3.01e+03, conv = false
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 7750 window 4 iteration 2 repeat (re-sample)
    7750 1.8006490000000002    24109      202      139        4     4626        7 3 1 31 
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.57e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.57e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.14e-01, limit = 1.50e-01, normalization = 3.44e+03, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.57e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.14e-01, limit = 1.50e-01, normalization = 3.44e+03, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.57e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.14e-01, limit = 1.50e-01, normalization = 3.44e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.14e-01, limit = 1.50e-01, normalization = 3.44e+03, conv = false
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 8000 window 4 iteration 3 repeat (re-sample)
    8000 1.867453    24070        0        0        6     4578        6 3 2 32 
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.38e+04, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.38e+04, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.92e-01, limit = 1.50e-01, normalization = 3.64e+03, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.38e+04, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.38e+04, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.92e-01, limit = 1.50e-01, normalization = 3.64e+03, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.92e-01, limit = 1.50e-01, normalization = 3.64e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.92e-01, limit = 1.50e-01, normalization = 3.64e+03, conv = false
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 8250 window 4 iteration 4 repeat (re-sample)
    8250 1.9325440000000003    24014      188      148        5     4572        6 3 3 33 
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.37e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = true
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.37e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = true
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.87e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.87e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.37e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = true
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.87e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.37e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = true
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.87e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 8500 window 4 iteration 5 repeat (re-sample)
    8500 1.998572    23977      196      145        2     4593        7 3 4 34 
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.28e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = true
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.28e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = true
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.28e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = true
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.80e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.80e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.28e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = true
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.80e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.80e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 8750 window 4 iteration 6 repeat (re-sample)
    8750 2.0644749999999998    24000      183      134        7     4584        6 3 5 35 
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 3.95e+04, conv = true
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 3.95e+04, conv = true
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 3.95e+04, conv = true
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.63e-01, limit = 1.50e-01, normalization = 3.16e+03, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.63e-01, limit = 1.50e-01, normalization = 3.16e+03, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 3.95e+04, conv = true
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.63e-01, limit = 1.50e-01, normalization = 3.16e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.63e-01, limit = 1.50e-01, normalization = 3.16e+03, conv = false
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 9000 window 4 iteration 7 repeat (re-sample)
    9000 2.124959    24117        0        0        6     4527        6 3 6 36 
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.78e-01, limit = 1.50e-01, normalization = 4.57e+04, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.78e-01, limit = 1.50e-01, normalization = 4.57e+04, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.78e-01, limit = 1.50e-01, normalization = 4.57e+04, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.38e-01, limit = 1.50e-01, normalization = 3.82e+03, conv = false
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.38e-01, limit = 1.50e-01, normalization = 3.82e+03, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.78e-01, limit = 1.50e-01, normalization = 4.57e+04, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.38e-01, limit = 1.50e-01, normalization = 3.82e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.38e-01, limit = 1.50e-01, normalization = 3.82e+03, conv = false
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 9250 window 4 iteration 8 repeat (re-sample)
    9250 2.1901979999999996    24123      181      150        3     4566        6 3 7 37 
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.36e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = true
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.36e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = true
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.36e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = true
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.36e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = true
(1) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.71e-01, limit = 1.50e-01, normalization = 3.87e+03, conv = false
(2) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.71e-01, limit = 1.50e-01, normalization = 3.87e+03, conv = false
(3) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.71e-01, limit = 1.50e-01, normalization = 3.87e+03, conv = false
(0) 16:47:12 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.71e-01, limit = 1.50e-01, normalization = 3.87e+03, conv = false
(2) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(1) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 9500 window 4 iteration 9 repeat (re-sample)
(3) 16:47:12 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:12 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
    9500 2.2590859999999999    24157      201      161        6     4608        7 3 8 38 
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.36e-01, limit = 1.50e-01, normalization = 4.22e+04, conv = true
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.36e-01, limit = 1.50e-01, normalization = 4.22e+04, conv = true
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.36e-01, limit = 1.50e-01, normalization = 4.22e+04, conv = true
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.36e-01, limit = 1.50e-01, normalization = 4.22e+04, conv = true
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.54e-01, limit = 1.50e-01, normalization = 3.57e+03, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.54e-01, limit = 1.50e-01, normalization = 3.57e+03, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.54e-01, limit = 1.50e-01, normalization = 3.57e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.54e-01, limit = 1.50e-01, normalization = 3.57e+03, conv = false
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 9750 window 4 iteration 10 repeat (re-sample)
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
    9750 2.3276479999999999    24224      215      160        5     4611        8 3 9 39 
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.15e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.15e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.15e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.15e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 10000 window 4 iteration 1 complete
   10000 2.3937499999999998    24294        0        0        4     4611        7 4 0 40 
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.83e-01, limit = 1.50e-01, normalization = 4.67e+04, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.83e-01, limit = 1.50e-01, normalization = 4.67e+04, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.32e-01, limit = 1.50e-01, normalization = 3.70e+03, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.83e-01, limit = 1.50e-01, normalization = 4.67e+04, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.32e-01, limit = 1.50e-01, normalization = 3.70e+03, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.83e-01, limit = 1.50e-01, normalization = 4.67e+04, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.32e-01, limit = 1.50e-01, normalization = 3.70e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.32e-01, limit = 1.50e-01, normalization = 3.70e+03, conv = false
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 10250 window 5 iteration 2 repeat (re-sample)
   10250 2.4583979999999999    24335      170      136        7     4611        6 4 1 41 
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.84e-01, limit = 1.50e-01, normalization = 4.30e+04, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.84e-01, limit = 1.50e-01, normalization = 4.30e+04, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.84e-01, limit = 1.50e-01, normalization = 4.30e+04, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.84e-01, limit = 1.50e-01, normalization = 4.30e+04, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.98e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.98e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.98e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.98e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 10500 window 5 iteration 3 repeat (re-sample)
   10500 2.5244689999999999    24403      193      154        8     4632        6 4 2 42 
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.81e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.81e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.81e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.81e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 10750 window 5 iteration 4 repeat (re-sample)
   10750 2.5879620000000001    24304      207      156        3     4617        6 4 3 43 
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = true
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = true
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.25e-01, limit = 1.50e-01, normalization = 3.60e+03, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = true
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.25e-01, limit = 1.50e-01, normalization = 3.60e+03, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = true
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.25e-01, limit = 1.50e-01, normalization = 3.60e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.25e-01, limit = 1.50e-01, normalization = 3.60e+03, conv = false
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 11000 window 5 iteration 5 repeat (re-sample)
   11000 2.6567799999999999    24346        0        0        8     4656        6 4 4 44 
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 4.46e+04, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 4.46e+04, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 4.46e+04, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.64e-01, limit = 1.50e-01, normalization = 3.74e+03, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.64e-01, limit = 1.50e-01, normalization = 3.74e+03, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 4.46e+04, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.64e-01, limit = 1.50e-01, normalization = 3.74e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.64e-01, limit = 1.50e-01, normalization = 3.74e+03, conv = false
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 11250 window 5 iteration 6 repeat (re-sample)
   11250 2.7237739999999997    24259      194      152        3     4647        6 4 5 45 
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.51e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.51e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.51e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.51e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.09e-01, limit = 1.50e-01, normalization = 3.43e+03, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.09e-01, limit = 1.50e-01, normalization = 3.43e+03, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.09e-01, limit = 1.50e-01, normalization = 3.43e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.09e-01, limit = 1.50e-01, normalization = 3.43e+03, conv = false
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 11500 window 5 iteration 7 repeat (re-sample)
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
   11500 2.7929169999999996    24160      182      142        0     4629        6 4 6 46 
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.48e-01, limit = 1.50e-01, normalization = 4.05e+04, conv = true
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.48e-01, limit = 1.50e-01, normalization = 4.05e+04, conv = true
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.48e-01, limit = 1.50e-01, normalization = 4.05e+04, conv = true
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.48e-01, limit = 1.50e-01, normalization = 4.05e+04, conv = true
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.30e-01, limit = 1.50e-01, normalization = 3.34e+03, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.30e-01, limit = 1.50e-01, normalization = 3.34e+03, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.30e-01, limit = 1.50e-01, normalization = 3.34e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.30e-01, limit = 1.50e-01, normalization = 3.34e+03, conv = false
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 11750 window 5 iteration 8 repeat (re-sample)
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
   11750 2.8588100000000001    24203      217      157        6     4560        7 4 7 47 
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.69e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.69e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.66e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.69e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.69e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.66e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.66e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.66e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 12000 window 5 iteration 9 repeat (re-sample)
   12000 2.9243899999999998    24323        0        0        6     4521        7 4 8 48 
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.79e-01, limit = 1.50e-01, normalization = 4.41e+04, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.79e-01, limit = 1.50e-01, normalization = 4.41e+04, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.35e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.79e-01, limit = 1.50e-01, normalization = 4.41e+04, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.79e-01, limit = 1.50e-01, normalization = 4.41e+04, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.35e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.35e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.35e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 12250 window 5 iteration 10 repeat (re-sample)
   12250 2.9889399999999999    24274      183      147        3     4545        6 4 9 49 
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.23e+04, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.16e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.16e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.16e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.16e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 12500 window 5 iteration 1 complete
   12500 3.0562769999999997    24287      190      144        5     4617        7 5 0 50 
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.64e-01, limit = 1.50e-01, normalization = 3.98e+04, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.64e-01, limit = 1.50e-01, normalization = 3.98e+04, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.64e-01, limit = 1.50e-01, normalization = 3.98e+04, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.64e-01, limit = 1.50e-01, normalization = 3.98e+04, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.84e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.84e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.84e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.84e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 12750 window 6 iteration 2 repeat (re-sample)
   12750 3.1174309999999998    24454      182      131        5     4614        7 5 1 51 
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.59e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.59e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.59e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.59e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.15e-01, limit = 1.50e-01, normalization = 3.49e+03, conv = false
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.15e-01, limit = 1.50e-01, normalization = 3.49e+03, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.15e-01, limit = 1.50e-01, normalization = 3.49e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.15e-01, limit = 1.50e-01, normalization = 3.49e+03, conv = false
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 13000 window 6 iteration 3 repeat (re-sample)
   13000 3.1813309999999997    24399        0        0       12     4593        6 5 2 52 
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.45e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = true
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.45e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = true
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.45e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = true
(3) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.33e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(1) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.33e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.45e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = true
(2) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.33e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(0) 16:47:13 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.33e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(3) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(3) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:13 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:13 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 13250 window 6 iteration 4 repeat (re-sample)
   13250 3.2435459999999998    24384      184      142        5     4596        6 5 3 53 
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.16e-01, limit = 1.50e-01, normalization = 3.96e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.16e-01, limit = 1.50e-01, normalization = 3.96e+04, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.16e-01, limit = 1.50e-01, normalization = 3.96e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.16e-01, limit = 1.50e-01, normalization = 3.96e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.76e-01, limit = 1.50e-01, normalization = 3.74e+03, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.76e-01, limit = 1.50e-01, normalization = 3.74e+03, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.76e-01, limit = 1.50e-01, normalization = 3.74e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.76e-01, limit = 1.50e-01, normalization = 3.74e+03, conv = false
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 13500 window 6 iteration 5 repeat (re-sample)
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
   13500 3.308875    24452      190      141        3     4632        6 5 4 54 
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.56e-01, limit = 1.50e-01, normalization = 4.22e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.56e-01, limit = 1.50e-01, normalization = 4.22e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.56e-01, limit = 1.50e-01, normalization = 4.22e+04, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.56e-01, limit = 1.50e-01, normalization = 4.22e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.94e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.94e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.94e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.94e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 13750 window 6 iteration 6 repeat (re-sample)
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
   13750 3.376477    24581      209      152        6     4656        6 5 5 55 
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.02e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.02e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.02e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.38e-01, limit = 1.50e-01, normalization = 3.38e+03, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.38e-01, limit = 1.50e-01, normalization = 3.38e+03, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.02e+04, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.38e-01, limit = 1.50e-01, normalization = 3.38e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.38e-01, limit = 1.50e-01, normalization = 3.38e+03, conv = false
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 14000 window 6 iteration 7 repeat (re-sample)
   14000 3.4403229999999998    24460        0        0        2     4650        6 5 6 56 
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.58e-01, limit = 1.50e-01, normalization = 4.40e+04, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.58e-01, limit = 1.50e-01, normalization = 4.40e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.29e-01, limit = 1.50e-01, normalization = 3.47e+03, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.58e-01, limit = 1.50e-01, normalization = 4.40e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.29e-01, limit = 1.50e-01, normalization = 3.47e+03, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.58e-01, limit = 1.50e-01, normalization = 4.40e+04, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.29e-01, limit = 1.50e-01, normalization = 3.47e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.29e-01, limit = 1.50e-01, normalization = 3.47e+03, conv = false
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 14250 window 6 iteration 8 repeat (re-sample)
   14250 3.503536    24450      193      155        2     4698        6 5 7 57 
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.20e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = true
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.20e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = true
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.20e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = true
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.20e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = true
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.84e-01, limit = 1.50e-01, normalization = 3.52e+03, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.84e-01, limit = 1.50e-01, normalization = 3.52e+03, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.84e-01, limit = 1.50e-01, normalization = 3.52e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.84e-01, limit = 1.50e-01, normalization = 3.52e+03, conv = false
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 14500 window 6 iteration 9 repeat (re-sample)
   14500 3.565337    24525      207      161        7     4704        6 5 8 58 
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.94e-01, limit = 1.50e-01, normalization = 3.98e+04, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.94e-01, limit = 1.50e-01, normalization = 3.98e+04, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.93e-01, limit = 1.50e-01, normalization = 3.11e+03, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.94e-01, limit = 1.50e-01, normalization = 3.98e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.94e-01, limit = 1.50e-01, normalization = 3.98e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.93e-01, limit = 1.50e-01, normalization = 3.11e+03, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.93e-01, limit = 1.50e-01, normalization = 3.11e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.93e-01, limit = 1.50e-01, normalization = 3.11e+03, conv = false
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 14750 window 6 iteration 10 repeat (re-sample)
   14750 3.6327509999999998    24526      199      156        3     4722        6 5 9 59 
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.52e-01, limit = 1.50e-01, normalization = 4.24e+04, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.52e-01, limit = 1.50e-01, normalization = 4.24e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.52e-01, limit = 1.50e-01, normalization = 4.24e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.52e-01, limit = 1.50e-01, normalization = 4.24e+04, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.40e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.40e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.40e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.40e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 15000 window 6 iteration 1 complete
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
   15000 3.695122    24591        0        0        1     4665        7 6 0 60 
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.50e-01, limit = 1.50e-01, normalization = 4.45e+04, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.50e-01, limit = 1.50e-01, normalization = 4.45e+04, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.37e-01, limit = 1.50e-01, normalization = 3.95e+03, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.50e-01, limit = 1.50e-01, normalization = 4.45e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.37e-01, limit = 1.50e-01, normalization = 3.95e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.50e-01, limit = 1.50e-01, normalization = 4.45e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.37e-01, limit = 1.50e-01, normalization = 3.95e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.37e-01, limit = 1.50e-01, normalization = 3.95e+03, conv = false
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 15250 window 7 iteration 2 repeat (re-sample)
   15250 3.761136    24527      177      129        5     4710        6 6 1 61 
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.67e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.67e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.67e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.89e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.89e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.67e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.89e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.89e-01, limit = 1.50e-01, normalization = 3.45e+03, conv = false
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 15500 window 7 iteration 3 repeat (re-sample)
   15500 3.825361    24551      209      146        4     4755        6 6 2 62 
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.87e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.87e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.87e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.87e-01, limit = 1.50e-01, normalization = 3.40e+03, conv = false
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 15750 window 7 iteration 4 repeat (re-sample)
   15750 3.8894459999999995    24706      198      149        4     4827        6 6 3 63 
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.09e+04, conv = true
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.09e+04, conv = true
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.09e+04, conv = true
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.47e-01, limit = 1.50e-01, normalization = 4.09e+04, conv = true
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.25e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.25e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.25e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.25e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 16000 window 7 iteration 5 repeat (re-sample)
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
   16000 3.9535869999999997    24608        0        0        8     4872        7 6 4 64 
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.85e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.85e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.56e-01, limit = 1.50e-01, normalization = 3.66e+03, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.85e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.85e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.56e-01, limit = 1.50e-01, normalization = 3.66e+03, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.56e-01, limit = 1.50e-01, normalization = 3.66e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.56e-01, limit = 1.50e-01, normalization = 3.66e+03, conv = false
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 16250 window 7 iteration 6 repeat (re-sample)
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
   16250 4.0167349999999997    24564      191      152        5     4908        8 6 5 65 
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.55e-01, limit = 1.50e-01, normalization = 4.18e+04, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.55e-01, limit = 1.50e-01, normalization = 4.18e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.55e-01, limit = 1.50e-01, normalization = 4.18e+04, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.55e-01, limit = 1.50e-01, normalization = 4.18e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.01e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.01e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.01e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.01e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 16500 window 7 iteration 7 repeat (re-sample)
   16500 4.0820289999999995    24469      178      132       10     4896        8 6 6 66 
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.74e-01, limit = 1.50e-01, normalization = 4.06e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.74e-01, limit = 1.50e-01, normalization = 4.06e+04, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.74e-01, limit = 1.50e-01, normalization = 4.06e+04, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.74e-01, limit = 1.50e-01, normalization = 4.06e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.36e-01, limit = 1.50e-01, normalization = 3.00e+03, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.36e-01, limit = 1.50e-01, normalization = 3.00e+03, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.36e-01, limit = 1.50e-01, normalization = 3.00e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.36e-01, limit = 1.50e-01, normalization = 3.00e+03, conv = false
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 16750 window 7 iteration 8 repeat (re-sample)
   16750 4.1465519999999998    24567      202      152        4     4779        7 6 7 67 
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(2) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.13e-01, limit = 1.50e-01, normalization = 3.32e+03, conv = false
(1) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.13e-01, limit = 1.50e-01, normalization = 3.32e+03, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(3) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.13e-01, limit = 1.50e-01, normalization = 3.32e+03, conv = false
(0) 16:47:14 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.13e-01, limit = 1.50e-01, normalization = 3.32e+03, conv = false
(1) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(2) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(3) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(3) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:14 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:14 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 17000 window 7 iteration 9 repeat (re-sample)
   17000 4.2169689999999997    24505        0        0        6     4809        6 6 8 68 
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.58e-01, limit = 1.50e-01, normalization = 4.48e+04, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.58e-01, limit = 1.50e-01, normalization = 4.48e+04, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.37e-01, limit = 1.50e-01, normalization = 3.69e+03, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.58e-01, limit = 1.50e-01, normalization = 4.48e+04, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.37e-01, limit = 1.50e-01, normalization = 3.69e+03, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.58e-01, limit = 1.50e-01, normalization = 4.48e+04, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.37e-01, limit = 1.50e-01, normalization = 3.69e+03, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.37e-01, limit = 1.50e-01, normalization = 3.69e+03, conv = false
(3) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(3) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(1) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(2) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(2) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
(0) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 17250 window 7 iteration 10 repeat (re-sample)
   17250 4.283423    24475      196      161        4     4827        7 6 9 69 
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.41e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = true
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.41e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = true
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.41e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = true
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.06e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.06e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.06e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.41e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = true
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.06e-01, limit = 1.50e-01, normalization = 3.53e+03, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(3) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(1) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(1) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 17500 window 7 iteration 1 complete
   17500 4.3509389999999994    24365      166      125        2     4797        6 7 0 70 
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.12e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = true
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.12e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = true
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.12e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = true
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.12e-01, limit = 1.50e-01, normalization = 4.25e+04, conv = true
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.21e-01, limit = 1.50e-01, normalization = 3.04e+03, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.21e-01, limit = 1.50e-01, normalization = 3.04e+03, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.21e-01, limit = 1.50e-01, normalization = 3.04e+03, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.21e-01, limit = 1.50e-01, normalization = 3.04e+03, conv = false
(3) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(1) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 17750 window 8 iteration 2 repeat (re-sample)
   17750 4.4216069999999998    24391      171      130        4     4803        7 7 1 71 
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.89e-01, limit = 1.50e-01, normalization = 3.07e+03, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.23e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.89e-01, limit = 1.50e-01, normalization = 3.07e+03, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.89e-01, limit = 1.50e-01, normalization = 3.07e+03, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.89e-01, limit = 1.50e-01, normalization = 3.07e+03, conv = false
(2) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(1) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(3) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 18000 window 8 iteration 3 repeat (re-sample)
   18000 4.4940579999999999    24357        0        0        4     4776        7 7 2 72 
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.47e+04, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.47e+04, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.47e+04, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.47e+04, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.92e-01, limit = 1.50e-01, normalization = 3.55e+03, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.92e-01, limit = 1.50e-01, normalization = 3.55e+03, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.92e-01, limit = 1.50e-01, normalization = 3.55e+03, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.92e-01, limit = 1.50e-01, normalization = 3.55e+03, conv = false
(3) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(1) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 18250 window 8 iteration 4 repeat (re-sample)
   18250 4.5617339999999995    24395      196      163        5     4749        6 7 3 73 
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 3.97e+04, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 3.97e+04, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 3.97e+04, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.31e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.31e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 3.97e+04, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.31e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.31e-01, limit = 1.50e-01, normalization = 3.42e+03, conv = false
(3) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(1) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 18500 window 8 iteration 5 repeat (re-sample)
   18500 4.6329500000000001    24373      200      154        3     4761        7 7 4 74 
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.35e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = true
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.35e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = true
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.06e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.35e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = true
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.35e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = true
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.06e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.06e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.06e-01, limit = 1.50e-01, normalization = 3.61e+03, conv = false
(1) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(3) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 18750 window 8 iteration 6 repeat (re-sample)
   18750 4.7027169999999998    24437      221      165        8     4725        6 7 5 75 
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.19e+04, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.19e+04, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.19e+04, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.62e-01, limit = 1.50e-01, normalization = 3.68e+03, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.62e-01, limit = 1.50e-01, normalization = 3.68e+03, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.19e+04, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.62e-01, limit = 1.50e-01, normalization = 3.68e+03, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.62e-01, limit = 1.50e-01, normalization = 3.68e+03, conv = false
(2) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(3) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(1) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 19000 window 8 iteration 7 repeat (re-sample)
   19000 4.772526    24466        0        0        7     4770        7 7 6 76 
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.43e+04, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.43e+04, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.43e+04, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.43e+04, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.26e-01, limit = 1.50e-01, normalization = 3.55e+03, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.26e-01, limit = 1.50e-01, normalization = 3.55e+03, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.26e-01, limit = 1.50e-01, normalization = 3.55e+03, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.26e-01, limit = 1.50e-01, normalization = 3.55e+03, conv = false
(3) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(1) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 19250 window 8 iteration 8 repeat (re-sample)
   19250 4.8404220000000002    24509      197      158        3     4770        6 7 7 77 
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.42e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = true
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.42e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = true
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.42e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = true
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.42e-01, limit = 1.50e-01, normalization = 4.07e+04, conv = true
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.42e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.42e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.42e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.42e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(2) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(3) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(0) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 19500 window 8 iteration 9 repeat (re-sample)
   19500 4.9075420000000003    24363      212      164        3     4758        7 7 8 78 
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.01e-01, limit = 1.50e-01, normalization = 4.05e+04, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.01e-01, limit = 1.50e-01, normalization = 4.05e+04, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.24e-01, limit = 1.50e-01, normalization = 3.50e+03, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.01e-01, limit = 1.50e-01, normalization = 4.05e+04, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.24e-01, limit = 1.50e-01, normalization = 3.50e+03, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.01e-01, limit = 1.50e-01, normalization = 4.05e+04, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.24e-01, limit = 1.50e-01, normalization = 3.50e+03, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.24e-01, limit = 1.50e-01, normalization = 3.50e+03, conv = false
(1) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(2) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
(3) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 19750 window 8 iteration 10 repeat (re-sample)
(3) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
   19750 4.9742939999999995    24418      189      150        2     4710        6 7 9 79 
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.53e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.53e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.66e-01, limit = 1.50e-01, normalization = 3.06e+03, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.53e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.66e-01, limit = 1.50e-01, normalization = 3.06e+03, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.53e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.66e-01, limit = 1.50e-01, normalization = 3.06e+03, conv = false
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.66e-01, limit = 1.50e-01, normalization = 3.06e+03, conv = false
(3) 16:47:15 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(2) 16:47:15 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(1) 16:47:15 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(3) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(2) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(1) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(3) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
(2) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
(1) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
(3) 16:47:15 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
(2) 16:47:15 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
(1) 16:47:15 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
(0) 16:47:15 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:15 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:15 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
Fix precice: step 20000 window 8 iteration 1 complete
(0) 16:47:15 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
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
Gas reactions     = 0 (0K)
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
Surface-reactions/particle/step: 0
Collision-attempts/particle/step: 0.00737254
Collisions/particle/step: 0.00572948
Gas-reactions/particle/step: 0

Particles: 6102.75 ave 9798 max 1578 min
Histogram: 1 0 0 1 0 0 0 0 1 1
Cells:     1188.75 ave 2589 max 195 min
Histogram: 1 1 0 0 0 1 0 0 0 1
GhostCell: 112.25 ave 202 max 33 min
Histogram: 1 0 1 0 0 0 1 0 0 1
EmptyCell: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
Surfs:     50 ave 50 max 50 min
Histogram: 4 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 4 0 0 0 0 0 0 0 0 0
