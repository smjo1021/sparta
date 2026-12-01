SPARTA (27 Aug 2026)
Running on 1 MPI task(s)
Created orthogonal box = (-0.2 0 -0.5) to (0.65 0.4 0.5)
Created 450 child grid cells
  CPU time = 0.000135 secs
  create/ghost percent = 71.1111 28.8889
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
  CPU time = 0.000184 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 26.087 25.5435 1.63043 36.9565 9.78261 15.2174 0
  surf2grid time = 6.8e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 33.8235 8.82353 16.1765 5.88235 7.35294 20.5882
Custom surf attributes set = 0
Custom surf attributes set = 50
(0) 16:46:53 [impl::ParticipantImpl]:184 in configure: [0mThis is preCICE version 3.5.0
(0) 16:46:53 [impl::ParticipantImpl]:185 in configure: [0mRevision info: no-info [git failed to run]
(0) 16:46:53 [impl::ParticipantImpl]:204 in configure: [0mBuild type: Release (without debug log)
(0) 16:46:53 [impl::ParticipantImpl]:206 in configure: [0mWorking directory "/Users/ay807100/Documents/Codebase/sparta_new/sparta_precice/phase11/crosswired/run_none_np1"
(0) 16:46:53 [impl::ParticipantImpl]:210 in configure: [0mConfiguring preCICE with configuration "precice-config.xml"
(0) 16:46:53 [impl::ParticipantImpl]:211 in configure: [0mI am participant "SPARTA-B"
Fix precice: participant SPARTA-B, mesh Mesh-B, preCICE 3.5.0;no-info [git failed to run];PRECICE_FEATURE_MPI_COMMUNICATION=Y;PRECICE_FEATURE_PETSC_MAPPING=Y;PRECICE_FEATURE_GINKGO_MAPPING=Y;PRECICE_FEATURE_PYTHON_ACTIONS=Y;PRECICE_BINDINGS_C=Y;PRECICE_BINDINGS_FORTRAN=Y;CXX=AppleClang;CXXFLAGS= -O3 -DNDEBUG;LDFLAGS=
Creating particles ...
Created 18416 particles
  CPU time = 0.001078 secs
Fix precice: registered 50 vertices on mesh Mesh-B (2-d)
(0) 16:46:53 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(0) 16:46:53 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(0) 16:46:53 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(0) 16:46:53 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(0) 16:46:53 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(0) 16:46:53 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(0) 16:46:53 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(0) 16:46:53 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(0) 16:46:53 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(0) 16:46:53 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(0) 16:46:53 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 50
(0) 16:46:53 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:46:53 [impl::ParticipantImpl]:297 in initialize: [0mit 1 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 3.125 3.125 3.125
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.0896454 0.0896454 0.0896454
  total     (ave,min,max) = 4.73359 4.73359 4.73359
Step CPU Np Natt Ncoll Nscoll Ngrid Maxlevel f_2[2] f_2[3] f_2[4] 
       0 0    18416        0        0        0      450        1 0 0 0 
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.00e+00, limit = 1.50e-01, normalization = 8.45e+04, conv = false
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 1.00e+00, limit = 1.50e-01, normalization = 1.12e+04, conv = false
(0) 16:46:53 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:46:53 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 250 window 1 iteration 2 repeat (re-sample)
     250 0.053916999999999993    18111       54       42        0     1638        2 0 1 1 
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 4.79e-01, limit = 1.50e-01, normalization = 5.82e+04, conv = false
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 1.49e+00, limit = 1.50e-01, normalization = 4.61e+03, conv = false
(0) 16:46:53 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:46:53 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 500 window 1 iteration 3 repeat (re-sample)
     500 0.11107299999999998    17751       82       59        6     2946        3 0 2 2 
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.80e-01, limit = 1.50e-01, normalization = 5.29e+04, conv = false
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.14e-01, limit = 1.50e-01, normalization = 4.92e+03, conv = false
(0) 16:46:53 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:46:53 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 750 window 1 iteration 4 repeat (re-sample)
     750 0.17888499999999996    17640       95       71        6     3489        4 0 3 3 
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.34e-01, limit = 1.50e-01, normalization = 4.60e+04, conv = false
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.46e-01, limit = 1.50e-01, normalization = 4.38e+03, conv = false
(0) 16:46:53 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:46:53 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 1000 window 1 iteration 5 repeat (re-sample)
    1000 0.25248899999999996    18141        0        0        3     3504        5 0 4 4 
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.49e-01, limit = 1.50e-01, normalization = 4.64e+04, conv = true
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.26e-01, limit = 1.50e-01, normalization = 4.61e+03, conv = false
(0) 16:46:53 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:46:53 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 1250 window 1 iteration 6 repeat (re-sample)
    1250 0.33102599999999993    18828      107       95        8     3378        6 0 5 5 
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.35e-01, limit = 1.50e-01, normalization = 4.47e+04, conv = true
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.52e-01, limit = 1.50e-01, normalization = 3.85e+03, conv = false
(0) 16:46:53 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:46:53 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 1500 window 1 iteration 7 repeat (re-sample)
    1500 0.41749799999999992    19276      114       91        0     3297        6 0 6 6 
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.53e-01, limit = 1.50e-01, normalization = 4.36e+04, conv = false
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.14e-01, limit = 1.50e-01, normalization = 3.82e+03, conv = false
(0) 16:46:53 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:46:53 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 1750 window 1 iteration 8 repeat (re-sample)
    1750 0.51053999999999999    19660      128       94        4     3264        6 0 7 7 
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.59e-01, limit = 1.50e-01, normalization = 4.28e+04, conv = false
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.01e-01, limit = 1.50e-01, normalization = 3.73e+03, conv = false
(0) 16:46:53 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:46:53 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 2000 window 1 iteration 9 repeat (re-sample)
    2000 0.60810900000000001    19963        0        0        3     3309        7 0 8 8 
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.92e-01, limit = 1.50e-01, normalization = 4.51e+04, conv = false
(0) 16:46:53 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.62e-01, limit = 1.50e-01, normalization = 3.94e+03, conv = false
(0) 16:46:53 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:46:53 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 1 (max: 8), t 0, Dt 1, max-dt 1
Fix precice: step 2250 window 1 iteration 10 repeat (re-sample)
    2250 0.70879099999999995    20281      142      113        3     3363        7 0 9 9 
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.18e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = false
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.71e-01, limit = 1.50e-01, normalization = 3.62e+03, conv = false
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:46:54 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:46:54 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 2500 window 1 iteration 1 complete
    2500 0.81250899999999993    20753      153      112        5     3522        7 1 0 10 
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.88e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.37e-01, limit = 1.50e-01, normalization = 3.70e+03, conv = false
(0) 16:46:54 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:46:54 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 2750 window 2 iteration 2 repeat (re-sample)
    2750 0.91828899999999991    21153      162      122        4     3636        6 1 1 11 
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.93e-01, limit = 1.50e-01, normalization = 4.33e+04, conv = false
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.59e-01, limit = 1.50e-01, normalization = 3.80e+03, conv = false
(0) 16:46:54 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:46:54 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 3000 window 2 iteration 3 repeat (re-sample)
    3000 1.027164    21731        0        0        3     3792        6 1 2 12 
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.88e-01, limit = 1.50e-01, normalization = 4.43e+04, conv = false
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.10e-01, limit = 1.50e-01, normalization = 3.83e+03, conv = false
(0) 16:46:54 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:46:54 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 3250 window 2 iteration 4 repeat (re-sample)
    3250 1.135284    22132      182      145        3     3963        6 1 3 13 
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.36e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = false
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.75e-01, limit = 1.50e-01, normalization = 3.81e+03, conv = false
(0) 16:46:54 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:46:54 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 3500 window 2 iteration 5 repeat (re-sample)
    3500 1.26728    22413      172      130        4     4053        6 1 4 14 
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.49e-01, limit = 1.50e-01, normalization = 3.99e+04, conv = true
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.65e-01, limit = 1.50e-01, normalization = 3.22e+03, conv = false
(0) 16:46:54 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:46:54 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 3750 window 2 iteration 6 repeat (re-sample)
    3750 1.3795119999999998    22558      184      127        7     4167        6 1 5 15 
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.20e+04, conv = false
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.38e-01, limit = 1.50e-01, normalization = 3.81e+03, conv = false
(0) 16:46:54 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:46:54 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 4000 window 2 iteration 7 repeat (re-sample)
    4000 1.491298    22844        0        0        6     4230        6 1 6 16 
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.46e-01, limit = 1.50e-01, normalization = 4.45e+04, conv = true
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.48e-01, limit = 1.50e-01, normalization = 3.03e+03, conv = false
(0) 16:46:54 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:46:54 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 4250 window 2 iteration 8 repeat (re-sample)
    4250 1.6020269999999999    23076      148      125        9     4248        7 1 7 17 
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.64e-01, limit = 1.50e-01, normalization = 4.18e+04, conv = false
(0) 16:46:54 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.51e-01, limit = 1.50e-01, normalization = 3.65e+03, conv = false
(0) 16:46:54 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:46:54 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 4500 window 2 iteration 9 repeat (re-sample)
    4500 1.71384    23203      187      149        7     4311        8 1 8 18 
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.38e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = true
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.73e-01, limit = 1.50e-01, normalization = 3.70e+03, conv = false
(0) 16:46:55 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:46:55 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 2 (max: 8), t 1, Dt 1, max-dt 1
Fix precice: step 4750 window 2 iteration 10 repeat (re-sample)
    4750 1.827861    23348      190      145        6     4389        7 1 9 19 
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.44e-01, limit = 1.50e-01, normalization = 4.24e+04, conv = true
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.51e-01, limit = 1.50e-01, normalization = 3.18e+03, conv = false
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:46:55 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:46:55 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 5000 window 2 iteration 1 complete
    5000 1.9424980000000001    23422        0        0        6     4437        6 2 0 20 
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.48e-01, limit = 1.50e-01, normalization = 4.54e+04, conv = true
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.12e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(0) 16:46:55 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:46:55 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 5250 window 3 iteration 2 repeat (re-sample)
    5250 2.056171    23454      190      142        5     4449        6 2 1 21 
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.75e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = false
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.45e-01, limit = 1.50e-01, normalization = 3.28e+03, conv = false
(0) 16:46:55 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:46:55 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 5500 window 3 iteration 3 repeat (re-sample)
    5500 2.1706459999999996    23591      161      127        4     4512        7 2 2 22 
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.40e-01, limit = 1.50e-01, normalization = 3.92e+04, conv = true
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.67e-01, limit = 1.50e-01, normalization = 3.27e+03, conv = false
(0) 16:46:55 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:46:55 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 5750 window 3 iteration 4 repeat (re-sample)
    5750 2.2855559999999997    23595      183      124        9     4503        8 2 3 23 
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.76e-01, limit = 1.50e-01, normalization = 3.94e+04, conv = false
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.86e-01, limit = 1.50e-01, normalization = 3.49e+03, conv = false
(0) 16:46:55 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:46:55 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 6000 window 3 iteration 5 repeat (re-sample)
    6000 2.3997839999999995    23635        0        0        5     4452        7 2 4 24 
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.21e-01, limit = 1.50e-01, normalization = 4.42e+04, conv = false
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.71e-01, limit = 1.50e-01, normalization = 3.97e+03, conv = false
(0) 16:46:55 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:46:55 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 6250 window 3 iteration 6 repeat (re-sample)
    6250 2.5128019999999998    23714      179      137        9     4545        7 2 5 25 
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.42e-01, limit = 1.50e-01, normalization = 4.33e+04, conv = true
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.24e-01, limit = 1.50e-01, normalization = 3.30e+03, conv = false
(0) 16:46:55 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:46:55 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 6500 window 3 iteration 7 repeat (re-sample)
    6500 2.6279440000000003    23629      174      126        6     4587        7 2 6 26 
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.79e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = false
(0) 16:46:55 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.56e-01, limit = 1.50e-01, normalization = 3.34e+03, conv = false
(0) 16:46:55 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:46:55 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 6750 window 3 iteration 8 repeat (re-sample)
    6750 2.7433209999999999    23692      194      146        8     4566        8 2 7 27 
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.79e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.14e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(0) 16:46:56 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:46:56 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 7000 window 3 iteration 9 repeat (re-sample)
    7000 2.8581300000000001    23714        0        0        3     4596        7 2 8 28 
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.89e-01, limit = 1.50e-01, normalization = 4.65e+04, conv = false
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.01e-01, limit = 1.50e-01, normalization = 3.86e+03, conv = false
(0) 16:46:56 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:46:56 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 3 (max: 8), t 2, Dt 1, max-dt 1
Fix precice: step 7250 window 3 iteration 10 repeat (re-sample)
    7250 2.9713240000000001    23872      176      143        7     4575        7 2 9 29 
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.35e-01, limit = 1.50e-01, normalization = 4.14e+04, conv = false
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.06e-01, limit = 1.50e-01, normalization = 3.31e+03, conv = false
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:46:56 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:46:56 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 7500 window 3 iteration 1 complete
    7500 3.0860880000000002    23890      176      131        6     4566        7 3 0 30 
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.71e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.53e-01, limit = 1.50e-01, normalization = 3.09e+03, conv = false
(0) 16:46:56 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:46:56 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 7750 window 4 iteration 2 repeat (re-sample)
    7750 3.2017049999999996    23891      182      132        4     4488        7 3 1 31 
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.95e-01, limit = 1.50e-01, normalization = 4.20e+04, conv = false
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.80e-01, limit = 1.50e-01, normalization = 3.80e+03, conv = false
(0) 16:46:56 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:46:56 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 8000 window 4 iteration 3 repeat (re-sample)
    8000 3.3181269999999996    23868        0        0        4     4488        6 3 2 32 
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.72e-01, limit = 1.50e-01, normalization = 4.37e+04, conv = false
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.84e-01, limit = 1.50e-01, normalization = 3.48e+03, conv = false
(0) 16:46:56 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:46:56 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 8250 window 4 iteration 4 repeat (re-sample)
    8250 3.4330129999999999    24029      182      143        5     4542        7 3 3 33 
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.81e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.71e-01, limit = 1.50e-01, normalization = 3.20e+03, conv = false
(0) 16:46:56 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:46:56 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 8500 window 4 iteration 5 repeat (re-sample)
    8500 3.5476580000000002    24092      179      135        3     4611        6 3 4 34 
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.48e-01, limit = 1.50e-01, normalization = 4.00e+04, conv = true
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.55e-01, limit = 1.50e-01, normalization = 3.64e+03, conv = false
(0) 16:46:56 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:46:56 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 8750 window 4 iteration 6 repeat (re-sample)
    8750 3.6625589999999999    24096      192      136        2     4677        7 3 5 35 
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.48e-01, limit = 1.50e-01, normalization = 4.15e+04, conv = true
(0) 16:46:56 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.25e-01, limit = 1.50e-01, normalization = 3.35e+03, conv = false
(0) 16:46:56 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:46:56 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 9000 window 4 iteration 7 repeat (re-sample)
    9000 3.7772220000000001    24122        0        0        7     4707        8 3 6 36 
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.85e-01, limit = 1.50e-01, normalization = 4.49e+04, conv = false
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.40e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(0) 16:46:57 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:46:57 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 9250 window 4 iteration 8 repeat (re-sample)
    9250 3.8911220000000002    24009      183      148        1     4632        7 3 7 37 
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.76e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.30e-01, limit = 1.50e-01, normalization = 3.21e+03, conv = false
(0) 16:46:57 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:46:57 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 9500 window 4 iteration 9 repeat (re-sample)
    9500 4.0068459999999995    24066      171      120        7     4650        7 3 8 38 
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.52e-01, limit = 1.50e-01, normalization = 4.12e+04, conv = false
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.97e-01, limit = 1.50e-01, normalization = 3.22e+03, conv = false
(0) 16:46:57 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:46:57 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 4 (max: 8), t 3, Dt 1, max-dt 1
Fix precice: step 9750 window 4 iteration 10 repeat (re-sample)
    9750 4.1220869999999996    24087      197      148        6     4677        7 3 9 39 
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.73e-01, limit = 1.50e-01, normalization = 4.01e+04, conv = false
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.34e-01, limit = 1.50e-01, normalization = 3.23e+03, conv = false
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:46:57 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:46:57 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 10000 window 4 iteration 1 complete
   10000 4.2389779999999995    24165        0        0        5     4641        6 4 0 40 
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.02e-01, limit = 1.50e-01, normalization = 4.34e+04, conv = false
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.04e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(0) 16:46:57 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:46:57 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 10250 window 5 iteration 2 repeat (re-sample)
   10250 4.3645420000000001    24138      166      134        7     4704        7 4 1 41 
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.67e-01, limit = 1.50e-01, normalization = 4.01e+04, conv = false
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.26e-01, limit = 1.50e-01, normalization = 3.17e+03, conv = false
(0) 16:46:57 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:46:57 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 10500 window 5 iteration 3 repeat (re-sample)
   10500 4.482723    24155      202      155        7     4716        7 4 2 42 
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.74e-01, limit = 1.50e-01, normalization = 4.24e+04, conv = false
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.84e-01, limit = 1.50e-01, normalization = 3.48e+03, conv = false
(0) 16:46:57 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:46:57 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 10750 window 5 iteration 4 repeat (re-sample)
   10750 4.6025779999999994    24160      200      155        9     4740        6 4 3 43 
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.81e-01, limit = 1.50e-01, normalization = 4.28e+04, conv = false
(0) 16:46:57 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.82e-01, limit = 1.50e-01, normalization = 3.56e+03, conv = false
(0) 16:46:57 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:46:57 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 11000 window 5 iteration 5 repeat (re-sample)
   11000 4.7217899999999995    24104        0        0        7     4707        6 4 4 44 
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.76e-01, limit = 1.50e-01, normalization = 4.40e+04, conv = false
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.90e-01, limit = 1.50e-01, normalization = 3.46e+03, conv = false
(0) 16:46:58 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:46:58 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 11250 window 5 iteration 6 repeat (re-sample)
   11250 4.8401429999999994    24090      183      151        1     4719        7 4 5 45 
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.70e-01, limit = 1.50e-01, normalization = 4.13e+04, conv = false
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.07e-01, limit = 1.50e-01, normalization = 3.31e+03, conv = false
(0) 16:46:58 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:46:58 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 11500 window 5 iteration 7 repeat (re-sample)
   11500 4.9588919999999996    24126      229      178        8     4674        6 4 6 46 
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.87e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.46e-01, limit = 1.50e-01, normalization = 3.39e+03, conv = false
(0) 16:46:58 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:46:58 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 11750 window 5 iteration 8 repeat (re-sample)
   11750 5.0781359999999998    24243      188      138        3     4650        6 4 7 47 
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.90e-01, limit = 1.50e-01, normalization = 4.09e+04, conv = false
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.84e-01, limit = 1.50e-01, normalization = 2.98e+03, conv = false
(0) 16:46:58 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:46:58 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 12000 window 5 iteration 9 repeat (re-sample)
   12000 5.1981999999999999    24114        0        0        3     4557        7 4 8 48 
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.96e-01, limit = 1.50e-01, normalization = 4.34e+04, conv = false
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.10e-01, limit = 1.50e-01, normalization = 3.24e+03, conv = false
(0) 16:46:58 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:46:58 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 5 (max: 8), t 4, Dt 1, max-dt 1
Fix precice: step 12250 window 5 iteration 10 repeat (re-sample)
   12250 5.3155859999999997    24013      173      144        8     4497        6 4 9 49 
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 4.05e+04, conv = false
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.20e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:46:58 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=5 from "Mesh-A" to "Mesh-B"
(0) 16:46:58 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 12500 window 5 iteration 1 complete
   12500 5.4327119999999995    23904      193      149        8     4476        6 5 0 50 
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.53e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.40e-01, limit = 1.50e-01, normalization = 3.35e+03, conv = false
(0) 16:46:58 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:46:58 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 12750 window 6 iteration 2 repeat (re-sample)
   12750 5.5513940000000002    23907      194      142        5     4494        7 5 1 51 
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 3.92e+04, conv = false
(0) 16:46:58 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.83e-01, limit = 1.50e-01, normalization = 3.33e+03, conv = false
(0) 16:46:58 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:46:58 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 13000 window 6 iteration 3 repeat (re-sample)
   13000 5.6708959999999999    23913        0        0        3     4509        7 5 2 52 
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.20e-01, limit = 1.50e-01, normalization = 4.57e+04, conv = false
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.87e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(0) 16:46:59 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:46:59 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 13250 window 6 iteration 4 repeat (re-sample)
   13250 5.7884069999999994    23963      163      130       10     4551        7 5 3 53 
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.94e-01, limit = 1.50e-01, normalization = 4.15e+04, conv = false
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.31e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(0) 16:46:59 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:46:59 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 13500 window 6 iteration 5 repeat (re-sample)
   13500 5.9066809999999998    24044      185      130        5     4521        6 5 4 54 
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.33e-01, limit = 1.50e-01, normalization = 4.05e+04, conv = true
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.77e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(0) 16:46:59 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:46:59 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 13750 window 6 iteration 6 repeat (re-sample)
   13750 6.0261819999999995    24131      211      160        3     4644        7 5 5 55 
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.50e-01, limit = 1.50e-01, normalization = 4.09e+04, conv = false
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.92e-01, limit = 1.50e-01, normalization = 3.46e+03, conv = false
(0) 16:46:59 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:46:59 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 14000 window 6 iteration 7 repeat (re-sample)
   14000 6.1468189999999998    24147        0        0        3     4653        7 5 6 56 
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.07e-01, limit = 1.50e-01, normalization = 4.57e+04, conv = false
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.65e-01, limit = 1.50e-01, normalization = 4.13e+03, conv = false
(0) 16:46:59 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:46:59 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 14250 window 6 iteration 8 repeat (re-sample)
   14250 6.264653    24208      182      146        5     4713        6 5 7 57 
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.86e-01, limit = 1.50e-01, normalization = 4.03e+04, conv = false
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.64e-01, limit = 1.50e-01, normalization = 3.24e+03, conv = false
(0) 16:46:59 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:46:59 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 14500 window 6 iteration 9 repeat (re-sample)
   14500 6.3839689999999996    24210      214      153        8     4647        6 5 8 58 
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.58e-01, limit = 1.50e-01, normalization = 4.27e+04, conv = false
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.36e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(0) 16:46:59 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:46:59 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 6 (max: 8), t 5, Dt 1, max-dt 1
Fix precice: step 14750 window 6 iteration 10 repeat (re-sample)
   14750 6.5033789999999998    24111      194      137        4     4560        6 5 9 59 
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.78e-01, limit = 1.50e-01, normalization = 3.98e+04, conv = false
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.11e-01, limit = 1.50e-01, normalization = 3.26e+03, conv = false
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:46:59 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=6 from "Mesh-A" to "Mesh-B"
(0) 16:46:59 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 15000 window 6 iteration 1 complete
   15000 6.6224509999999999    24002        0        0        2     4590        6 6 0 60 
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.03e-01, limit = 1.50e-01, normalization = 4.51e+04, conv = false
(0) 16:46:59 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.97e-01, limit = 1.50e-01, normalization = 3.77e+03, conv = false
(0) 16:46:59 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:46:59 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 15250 window 7 iteration 2 repeat (re-sample)
   15250 6.7399109999999993    24084      162      129        6     4581        6 6 1 61 
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.05e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = false
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.86e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(0) 16:47:00 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:00 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 15500 window 7 iteration 3 repeat (re-sample)
   15500 6.8596360000000001    24176      171      115        5     4551        7 6 2 62 
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.56e-01, limit = 1.50e-01, normalization = 4.16e+04, conv = false
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.17e-01, limit = 1.50e-01, normalization = 3.59e+03, conv = false
(0) 16:47:00 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:00 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 15750 window 7 iteration 4 repeat (re-sample)
   15750 6.9792109999999994    24213      194      138        6     4545        7 6 3 63 
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.00e-01, limit = 1.50e-01, normalization = 4.02e+04, conv = false
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.51e-01, limit = 1.50e-01, normalization = 3.58e+03, conv = false
(0) 16:47:00 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:00 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 16000 window 7 iteration 5 repeat (re-sample)
   16000 7.0983549999999997    24188        0        0        7     4629        7 6 4 64 
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.35e-01, limit = 1.50e-01, normalization = 4.55e+04, conv = false
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.91e-01, limit = 1.50e-01, normalization = 3.84e+03, conv = false
(0) 16:47:00 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:00 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 16250 window 7 iteration 6 repeat (re-sample)
   16250 7.2150259999999999    24202      181      148        4     4689        8 6 5 65 
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.81e-01, limit = 1.50e-01, normalization = 4.24e+04, conv = false
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.53e-01, limit = 1.50e-01, normalization = 3.05e+03, conv = false
(0) 16:47:00 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:00 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 16500 window 7 iteration 7 repeat (re-sample)
   16500 7.3325059999999995    24262      216      163        3     4638        7 6 6 66 
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.82e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.60e-01, limit = 1.50e-01, normalization = 3.88e+03, conv = false
(0) 16:47:00 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:00 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 16750 window 7 iteration 8 repeat (re-sample)
   16750 7.4496769999999994    24357      176      135        7     4677        6 6 7 67 
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.69e-01, limit = 1.50e-01, normalization = 4.33e+04, conv = false
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 5.01e-01, limit = 1.50e-01, normalization = 3.19e+03, conv = false
(0) 16:47:00 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:00 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 17000 window 7 iteration 9 repeat (re-sample)
   17000 7.5690939999999998    24397        0        0        5     4719        6 6 8 68 
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.52e-01, limit = 1.50e-01, normalization = 4.37e+04, conv = false
(0) 16:47:00 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.92e-01, limit = 1.50e-01, normalization = 3.93e+03, conv = false
(0) 16:47:00 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:00 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 7 (max: 8), t 6, Dt 1, max-dt 1
Fix precice: step 17250 window 7 iteration 10 repeat (re-sample)
   17250 7.6853239999999996    24326      180      142        5     4665        6 6 9 69 
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.73e-01, limit = 1.50e-01, normalization = 4.35e+04, conv = false
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.04e-01, limit = 1.50e-01, normalization = 3.36e+03, conv = false
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:01 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=7 from "Mesh-A" to "Mesh-B"
(0) 16:47:01 [impl::ParticipantImpl]:458 in advance: [0mit 1 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 17500 window 7 iteration 1 complete
   17500 7.8033139999999994    24304      206      169        3     4641        7 7 0 70 
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.76e-01, limit = 1.50e-01, normalization = 4.08e+04, conv = false
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.55e-01, limit = 1.50e-01, normalization = 3.41e+03, conv = false
(0) 16:47:01 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:01 [impl::ParticipantImpl]:458 in advance: [0mit 2 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 17750 window 8 iteration 2 repeat (re-sample)
   17750 7.9212559999999996    24417      183      133        8     4626        6 7 1 71 
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.27e-01, limit = 1.50e-01, normalization = 4.06e+04, conv = true
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.32e-01, limit = 1.50e-01, normalization = 3.29e+03, conv = false
(0) 16:47:01 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:01 [impl::ParticipantImpl]:458 in advance: [0mit 3 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 18000 window 8 iteration 3 repeat (re-sample)
   18000 8.0409389999999998    24338        0        0        7     4707        7 7 2 72 
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.76e-01, limit = 1.50e-01, normalization = 4.40e+04, conv = false
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.79e-01, limit = 1.50e-01, normalization = 3.79e+03, conv = false
(0) 16:47:01 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:01 [impl::ParticipantImpl]:458 in advance: [0mit 4 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 18250 window 8 iteration 4 repeat (re-sample)
   18250 8.1592409999999997    24449      199      160        4     4776        7 7 3 73 
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.65e-01, limit = 1.50e-01, normalization = 4.21e+04, conv = false
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.10e-01, limit = 1.50e-01, normalization = 3.33e+03, conv = false
(0) 16:47:01 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:01 [impl::ParticipantImpl]:458 in advance: [0mit 5 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 18500 window 8 iteration 5 repeat (re-sample)
   18500 8.2794519999999991    24457      180      126        5     4755        6 7 4 74 
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.52e-01, limit = 1.50e-01, normalization = 4.04e+04, conv = false
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 4.13e-01, limit = 1.50e-01, normalization = 3.31e+03, conv = false
(0) 16:47:01 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:01 [impl::ParticipantImpl]:458 in advance: [0mit 6 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 18750 window 8 iteration 6 repeat (re-sample)
   18750 8.4012370000000001    24518      207      165        5     4713        7 7 5 75 
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.46e-01, limit = 1.50e-01, normalization = 4.01e+04, conv = true
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.38e-01, limit = 1.50e-01, normalization = 3.59e+03, conv = false
(0) 16:47:01 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:01 [impl::ParticipantImpl]:458 in advance: [0mit 7 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 19000 window 8 iteration 7 repeat (re-sample)
   19000 8.5220129999999994    24384        0        0        4     4743        6 7 6 76 
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.89e-01, limit = 1.50e-01, normalization = 4.53e+04, conv = false
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.48e-01, limit = 1.50e-01, normalization = 3.65e+03, conv = false
(0) 16:47:01 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:01 [impl::ParticipantImpl]:458 in advance: [0mit 8 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 19250 window 8 iteration 8 repeat (re-sample)
   19250 8.6406320000000001    24362      184      148        7     4767        7 7 7 77 
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 2.12e-01, limit = 1.50e-01, normalization = 4.06e+04, conv = false
(0) 16:47:01 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 2.63e-01, limit = 1.50e-01, normalization = 3.60e+03, conv = false
(0) 16:47:01 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:01 [impl::ParticipantImpl]:458 in advance: [0mit 9 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 19500 window 8 iteration 9 repeat (re-sample)
   19500 8.7606229999999989    24286      174      129        7     4782        7 7 8 78 
(0) 16:47:02 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.67e-01, limit = 1.50e-01, normalization = 4.10e+04, conv = false
(0) 16:47:02 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.71e-01, limit = 1.50e-01, normalization = 3.25e+03, conv = false
(0) 16:47:02 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:02 [impl::ParticipantImpl]:458 in advance: [0mit 10 (min: 1, max: 10), time-window 8 (max: 8), t 7, Dt 1, max-dt 1
Fix precice: step 19750 window 8 iteration 10 repeat (re-sample)
   19750 8.8789350000000002    24201      214      162        9     4800        8 7 9 79 
(0) 16:47:02 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxA" = 1.58e-01, limit = 1.50e-01, normalization = 4.11e+04, conv = false
(0) 16:47:02 [cplscheme::BaseCouplingScheme]:735 in measureConvergence: [0mrelative convergence measure: relative two-norm diff of data "HeatFluxB" = 3.77e-01, limit = 1.50e-01, normalization = 3.18e+03, conv = false
(0) 16:47:02 [cplscheme::BaseCouplingScheme]:391 in secondExchange: [0mTime window completed
(0) 16:47:02 [impl::DataContext]:157 in mapData: [0mMapping "HeatFluxA" for t=8 from "Mesh-A" to "Mesh-B"
(0) 16:47:02 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 8, final time: 8
Fix precice: step 20000 window 8 iteration 1 complete
(0) 16:47:02 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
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
Gas reactions     = 0 (0K)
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
Surface-reactions/particle/step: 0
Collision-attempts/particle/step: 0.00729982
Collisions/particle/step: 0.00567713
Gas-reactions/particle/step: 0

Particles: 24201 ave 24201 max 24201 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Cells:     4752 ave 4752 max 4752 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Surfs:     50 ave 50 max 50 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
