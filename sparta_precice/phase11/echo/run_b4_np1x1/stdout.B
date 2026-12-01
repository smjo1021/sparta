SPARTA (27 Aug 2026)
Running on 1 MPI task(s)
Created orthogonal box = (-0.2 0 -0.5) to (0.65 0.4 0.5)
Created 450 child grid cells
  CPU time = 0.000147 secs
  create/ghost percent = 80.2721 19.7279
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
  CPU time = 0.000186 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 26.8817 23.1183 1.6129 37.6344 10.7527 21.5054 0
  surf2grid time = 7e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 35.7143 10 15.7143 5.71429 7.14286 20
Reading custom file file.tagB ...
Custom surf attributes set = 50
Reading custom file file.cxyB ...
Custom surf attributes set = 100
(0) 16:29:07 [impl::ParticipantImpl]:184 in configure: [0mThis is preCICE version 3.5.0
(0) 16:29:07 [impl::ParticipantImpl]:185 in configure: [0mRevision info: no-info [git failed to run]
(0) 16:29:07 [impl::ParticipantImpl]:204 in configure: [0mBuild type: Release (without debug log)
(0) 16:29:07 [impl::ParticipantImpl]:206 in configure: [0mWorking directory "/Users/ay807100/Documents/Codebase/sparta_new/sparta_precice/phase11/echo/run_b4_np1x1"
(0) 16:29:07 [impl::ParticipantImpl]:210 in configure: [0mConfiguring preCICE with configuration "precice-config.xml"
(0) 16:29:07 [impl::ParticipantImpl]:211 in configure: [0mI am participant "SPARTA-B"
Fix precice: participant SPARTA-B, mesh Mesh-B, preCICE 3.5.0;no-info [git failed to run];PRECICE_FEATURE_MPI_COMMUNICATION=Y;PRECICE_FEATURE_PETSC_MAPPING=Y;PRECICE_FEATURE_GINKGO_MAPPING=Y;PRECICE_FEATURE_PYTHON_ACTIONS=Y;PRECICE_BINDINGS_C=Y;PRECICE_BINDINGS_FORTRAN=Y;CXX=AppleClang;CXXFLAGS= -O3 -DNDEBUG;LDFLAGS=
Creating particles ...
Created 18416 particles
  CPU time = 0.001019 secs
Fix precice: registered 50 vertices on mesh Mesh-B (2-d)
(0) 16:29:07 [impl::ParticipantImpl]:334 in setupCommunication: [0mSetting up primary communication to coupling partner/s
(0) 16:29:07 [impl::ParticipantImpl]:350 in setupCommunication: [0mPrimary ranks are connected
(0) 16:29:07 [impl::ParticipantImpl]:356 in setupCommunication: [0mSetting up preliminary secondary communication to coupling partner/s
(0) 16:29:07 [partition::ReceivedPartition]:69 in communicate: [0mReceive global mesh Mesh-A
(0) 16:29:07 [partition::ProvidedPartition]:120 in prepare: [0mPrepare partition for mesh Mesh-B
(0) 16:29:07 [partition::ProvidedPartition]:87 in communicate: [0mGather mesh Mesh-B
(0) 16:29:07 [partition::ProvidedPartition]:104 in communicate: [0mSend global mesh Mesh-B
(0) 16:29:07 [impl::ParticipantImpl]:365 in setupCommunication: [0mSetting up secondary communication to coupling partner/s
(0) 16:29:07 [impl::ParticipantImpl]:372 in setupCommunication: [0mSecondary ranks are connected
(0) 16:29:07 [impl::ParticipantImpl]:1635 in computeMappings: [0mComputing "nearest-neighbor" mapping from mesh "Mesh-A" to mesh "Mesh-B" in "read" direction.
(0) 16:29:07 [mapping::NearestNeighborMapping]:80 in computeMapping: [0mMapping distance min:0 max:0 avg: 0 var: 0 cnt: 50
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=0 from "Mesh-A" to "Mesh-B" (skipped zero sample)
(0) 16:29:07 [impl::ParticipantImpl]:297 in initialize: [0mtime-window 1 (max: 4), t 0, Dt 1, max-dt 1
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 3.125 3.125 3.125
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.00038147 0.00038147 0.00038147
  total     (ave,min,max) = 4.64433 4.64433 4.64433
Step CPU Np Natt Ncoll Nscoll 
       0            0    18416        0        0        0 
(0) 16:29:07 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=1 from "Mesh-A" to "Mesh-B"
(0) 16:29:07 [impl::ParticipantImpl]:458 in advance: [0mtime-window 2 (max: 4), t 1, Dt 1, max-dt 1
Fix precice: step 250 window 1 iteration 1 complete
     250     0.032046    18046      121       89       11 
(0) 16:29:07 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=2 from "Mesh-A" to "Mesh-B"
(0) 16:29:07 [impl::ParticipantImpl]:458 in advance: [0mtime-window 3 (max: 4), t 2, Dt 1, max-dt 1
Fix precice: step 500 window 2 iteration 1 complete
     500      0.06783    18610      209      144       11 
(0) 16:29:07 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=3 from "Mesh-A" to "Mesh-B"
(0) 16:29:07 [impl::ParticipantImpl]:458 in advance: [0mtime-window 4 (max: 4), t 3, Dt 1, max-dt 1
Fix precice: step 750 window 3 iteration 1 complete
     750     0.107485    20393      264      156       14 
(0) 16:29:07 [cplscheme::BaseCouplingScheme]:407 in secondExchange: [0mTime window completed
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "CxyA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "FluxA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:29:07 [impl::DataContext]:157 in mapData: [0mMapping "TagA" for t=4 from "Mesh-A" to "Mesh-B"
(0) 16:29:07 [impl::ParticipantImpl]:458 in advance: [0mReached end at: final time-window: 4, final time: 4
Fix precice: step 1000 window 4 iteration 1 complete
(0) 16:29:07 [impl::ParticipantImpl]:1835 in closeCommunicationChannels: [0mClose communication channels
Fix precice: coupling finished at step 1000, stopping run
    1000     0.151367    22092       85       75       12 
Loop time of 0.151376 on 1 procs for 1000 steps with 22092 particles
Performance: 6606.067 timesteps/s, 145.941 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.09658    | 0.09658    | 0.09658    |   0.0 | 63.80
Coll    | 0.032097   | 0.032097   | 0.032097   |   0.0 | 21.20
Sort    | 0.017663   | 0.017663   | 0.017663   |   0.0 | 11.67
Comm    | 0.000141   | 0.000141   | 0.000141   |   0.0 |  0.09
Modify  | 0.004334   | 0.004334   | 0.004334   |   0.0 |  2.86
Output  | 0.000411   | 0.000411   | 0.000411   |   0.0 |  0.27
MPI Sync| 4.4e-05    | 4.4e-05    | 4.4e-05    |   0.0 |  0.03
Other   |            | 0.000106   |            |       |  0.07

Particle moves    = 19305512 (19.3M)
Cells touched     = 19881598 (19.9M)
Particle comms    = 0 (0K)
Boundary collides = 2191 (2.19K)
Boundary exits    = 18630 (18.6K)
SurfColl checks   = 5935731 (5.94M)
SurfColl occurs   = 14661 (14.7K)
Surf reactions    = 0 (0K)
Collide attempts  = 187098 (0.187M)
Collide occurs    = 122731 (0.123M)
Gas reactions     = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 1.27534e+08
Particle-moves/step: 19305.5
Cell-touches/particle/step: 1.02984
Particle comm iterations/step: 1
Particle fraction communicated: 0
Particle fraction colliding with boundary: 0.000113491
Particle fraction exiting boundary: 0.000965009
Surface-checks/particle/step: 0.307463
Surface-collisions/particle/step: 0.00075942
Surface-reactions/particle/step: 0
Collision-attempts/particle/step: 0.00969143
Collisions/particle/step: 0.0063573
Gas-reactions/particle/step: 0

Particles: 22092 ave 22092 max 22092 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Cells:     450 ave 450 max 450 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Surfs:     50 ave 50 max 50 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
