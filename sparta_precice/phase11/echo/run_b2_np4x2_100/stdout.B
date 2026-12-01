SPARTA (27 Aug 2026)
Running on 2 MPI task(s)
Created orthogonal box = (-0.2 0 -0.5) to (0.65 0.4 0.5)
Created 450 child grid cells
  CPU time = 0.000964 secs
  create/ghost percent = 10.166 89.834
Reading surface file ...
  100 lines
  0 0.3048 xlo xhi
  0 0.152399 ylo yhi
  0 0 zlo zhi
  0.00309049 min line length
  21 0 = cells overlapping surfs, overlap cells with unmarked corner pts
  390 39 21 = cells outside/inside/overlapping surfs
  21 = surf cells with 1,2,etc splits
  0.303524210881686 0.303524210881686 = cell-wise and global flow volume
  CPU time = 0.000765 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 78.5621 8.10458 0.261438 10.4575 2.61438 4.05229 0
  surf2grid time = 8e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 25 10 13.75 11.25 7.5 26.25
Reading custom file file.tagB ...
Custom surf attributes set = 100
Reading custom file file.cxyB ...
Custom surf attributes set = 200
(0) 16:29:03 [impl::ParticipantImpl]:184 in configure: [0mThis is preCICE version 3.5.0
(0) 16:29:03 [impl::ParticipantImpl]:185 in configure: [0mRevision info: no-info [git failed to run]
(0) 16:29:03 [impl::ParticipantImpl]:204 in configure: [0mBuild type: Release (without debug log)
(0) 16:29:03 [impl::ParticipantImpl]:206 in configure: [0mWorking directory "/Users/ay807100/Documents/Codebase/sparta_new/sparta_precice/phase11/echo/run_b2_np4x2_100"
(0) 16:29:03 [impl::ParticipantImpl]:210 in configure: [0mConfiguring preCICE with configuration "precice-config.xml"
(0) 16:29:03 [impl::ParticipantImpl]:211 in configure: [0mI am participant "SPARTA-B"
(0) 16:29:03 [com::Communication]:28 in connectIntraComm: [0mConnecting Primary rank to 1 Secondary ranks
(1) 16:29:03 [com::Communication]:34 in connectIntraComm: [0mConnecting Secondary rank #0 to Primary rank
Fix precice: participant SPARTA-B, mesh Mesh-B, preCICE 3.5.0;no-info [git failed to run];PRECICE_FEATURE_MPI_COMMUNICATION=Y;PRECICE_FEATURE_PETSC_MAPPING=Y;PRECICE_FEATURE_GINKGO_MAPPING=Y;PRECICE_FEATURE_PYTHON_ACTIONS=Y;PRECICE_BINDINGS_C=Y;PRECICE_BINDINGS_FORTRAN=Y;CXX=AppleClang;CXXFLAGS= -O3 -DNDEBUG;LDFLAGS=
Creating particles ...
Created 18415 particles
  CPU time = 0.000647 secs
Fix precice: registered 100 vertices on mesh Mesh-B (2-d)
(0) 16:29:03 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(1) 16:29:03 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(1) 16:29:03 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(1) 16:29:03 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(0) 16:29:03 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(1) 16:29:03 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(0) 16:29:03 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(0) 16:29:03 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(1) 16:29:03 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(0) 16:29:03 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(1) 16:29:03 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(0) 16:29:03 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(1) 16:29:03 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(0) 16:29:03 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(1) 16:29:03 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(0) 16:29:03 [partition::ReceivedPartition]:348 in filterByBoundingBox: [0mBroadcast mesh Mesh-A
(1) 16:29:03 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(0) 16:29:03 [partition::ReceivedPartition]:360 in filterByBoundingBox: [0mFilter mesh Mesh-A by bounding box on secondary ranks
(0) 16:29:03 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0.000845907 max:0.00394164 avg: 0.00238724 var: 1.20715e-06 cnt: 50
(1) 16:29:03 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0.000842643 max:0.00394661 avg: 0.00240068 var: 1.19875e-06 cnt: 50
(1) 16:29:03 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(0) 16:29:03 [partition::ReceivedPartition]:160 in compute: [0mFilter mesh Mesh-A by mappings
(1) 16:29:03 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(0) 16:29:03 [partition::ReceivedPartition]:201 in compute: [0mFeedback distribution for mesh Mesh-A
(1) 16:29:03 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(0) 16:29:03 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(0) 16:29:03 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(1) 16:29:03 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(1) 16:29:03 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(1) 16:29:03 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0.000842643 max:0.00394661 avg: 0.00240068 var: 1.19875e-06 cnt: 50
(0) 16:29:03 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(0) 16:29:03 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0.000845907 max:0.00394164 avg: 0.00238724 var: 1.20715e-06 cnt: 50
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(1) 16:29:03 [impl::ParticipantImpl]:297 in initialize: [0mtime-window 1 (max: 4), t 0, Dt 1, max-dt 1
(0) 16:29:03 [impl::ParticipantImpl]:297 in initialize: [0mtime-window 1 (max: 4), t 0, Dt 1, max-dt 1
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 1.5625 1.5625 1.5625
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.0102997 0.0102997 0.0102997
  modify    (ave,min,max) = 0.00038147 0.00038147 0.00038147
  total     (ave,min,max) = 3.08698 3.08698 3.08698
Step CPU Np Natt Ncoll Nscoll 
       0            0    18415        0        0        0 
(1) 16:29:03 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:03 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:29:03 [impl::ParticipantImpl]:458 in advance: [0mtime-window 2 (max: 4), t 1, Dt 1, max-dt 1
Fix precice: step 250 window 1 iteration 1 complete
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=1 from "Mesh-A" to "Mesh-B"
(1) 16:29:03 [impl::ParticipantImpl]:458 in advance: [0mtime-window 2 (max: 4), t 1, Dt 1, max-dt 1
     250     0.021215    18059      124       83       16 
(0) 16:29:03 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:29:03 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:29:03 [impl::ParticipantImpl]:458 in advance: [0mtime-window 3 (max: 4), t 2, Dt 1, max-dt 1
Fix precice: step 500 window 2 iteration 1 complete
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=2 from "Mesh-A" to "Mesh-B"
(1) 16:29:03 [impl::ParticipantImpl]:458 in advance: [0mtime-window 3 (max: 4), t 2, Dt 1, max-dt 1
     500     0.050819    18566      217      139       22 
(0) 16:29:03 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:29:03 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:29:03 [impl::ParticipantImpl]:458 in advance: [0mtime-window 4 (max: 4), t 3, Dt 1, max-dt 1
Fix precice: step 750 window 3 iteration 1 complete
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=3 from "Mesh-A" to "Mesh-B"
(1) 16:29:03 [impl::ParticipantImpl]:458 in advance: [0mtime-window 4 (max: 4), t 3, Dt 1, max-dt 1
     750     0.084947    20414      261      169       13 
(1) 16:29:03 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:03 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=4 from "Mesh-A" to "Mesh-B"
(1) 16:29:03 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 4, final time: 4
(1) 16:29:03 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
(0) 16:29:03 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:29:03 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 4, final time: 4
Fix precice: step 1000 window 4 iteration 1 complete
(0) 16:29:03 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
Fix precice: coupling finished at step 1000, stopping run
    1000     0.122642    22018       79       68       19 
Loop time of 0.122654 on 2 procs for 1000 steps with 22018 particles
Performance: 8153.016 timesteps/s, 179.513 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.024529   | 0.054282   | 0.084036   |  12.8 | 44.26
Coll    | 0.009074   | 0.015822   | 0.022571   |   5.4 | 12.90
Sort    | 0.005601   | 0.008265   | 0.010929   |   2.9 |  6.74
Comm    | 0.001141   | 0.001208   | 0.001275   |   0.2 |  0.98
Modify  | 0.001063   | 0.002011   | 0.002959   |   2.1 |  1.64
Output  | 0.000481   | 0.000547   | 0.000613   |   0.0 |  0.45
MPI Sync| 0.000292   | 0.040451   | 0.08061    |  20.0 | 32.98
Other   |            | 6.7e-05    |            |       |  0.05

Particle moves    = 19284730 (19.3M)
Cells touched     = 19859925 (19.9M)
Particle comms    = 13835 (13.8K)
Boundary collides = 2143 (2.14K)
Boundary exits    = 18703 (18.7K)
SurfColl checks   = 10208383 (10.2M)
SurfColl occurs   = 14783 (14.8K)
Surf reactions    = 0 (0K)
Collide attempts  = 187353 (0.187M)
Collide occurs    = 122920 (0.123M)
Gas reactions     = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 7.86144e+07
Particle-moves/step: 19284.7
Cell-touches/particle/step: 1.02983
Particle comm iterations/step: 1
Particle fraction communicated: 0.000717407
Particle fraction colliding with boundary: 0.000111124
Particle fraction exiting boundary: 0.000969835
Surface-checks/particle/step: 0.529351
Surface-collisions/particle/step: 0.000766565
Surface-reactions/particle/step: 0
Collision-attempts/particle/step: 0.0097151
Collisions/particle/step: 0.00637395
Gas-reactions/particle/step: 0

Particles: 11009 ave 15995 max 6023 min
Histogram: 1 0 0 0 0 0 0 0 0 1
Cells:     225 ave 225 max 225 min
Histogram: 2 0 0 0 0 0 0 0 0 0
GhostCell: 15 ave 15 max 15 min
Histogram: 2 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 2 0 0 0 0 0 0 0 0 0
Surfs:     100 ave 100 max 100 min
Histogram: 2 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 2 0 0 0 0 0 0 0 0 0
