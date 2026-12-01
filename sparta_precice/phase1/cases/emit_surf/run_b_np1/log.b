SPARTA (27 Aug 2026)
Running on 1 MPI task(s)
################################################################################
# particles emitted from a circle
#
# Note:
#  - The "comm/sort” option to the “global” command is used to match MPI runs.
#  - The “twopass” option is used to match Kokkos runs.
# The "comm/sort" and "twopass" options should not be used for production runs.
################################################################################

seed	    	    12345
dimension   	    2
global              gridcut 0.0 comm/sort yes

boundary	    o r p

create_box  	    0 10 0 10 -0.5 0.5
Created orthogonal box = (0 0 -0.5) to (10 10 0.5)
create_grid 	    10 10 1
Created 100 child grid cells
  CPU time = 0.000102 secs
  create/ghost percent = 82.3529 17.6471
balance_grid        rcb cell
Balance grid migrated 0 cells
  CPU time = 4e-05 secs
  reassign/sort/migrate/ghost percent = 70 5 12.5 12.5

global		    nrho 1.0 fnum 0.001

species		    air.species N O
mixture		    air N O vstream 10.0 0 0 temp 10.0

read_surf           data.circle
  50 lines
  2 8 xlo xhi
  2.00592 7.99408 ylo yhi
  0 0 zlo zhi
  0.376743 min line length
  24 0 = cells overlapping surfs, overlap cells with unmarked corner pts
  60 16 24 = cells outside/inside/overlapping surfs
  24 = surf cells with 1,2,etc splits
  71.8 71.8 = cell-wise and global flow volume
  CPU time = 0.000286 secs
  read/check/sort/surf2grid/ghost/inout/particle percent = 67.8322 11.1888 0.34965 17.8322 2.7972 4.54545 0
  surf2grid time = 5.1e-05 secs
  map/comm1/comm2/comm3/comm4/split percent = 31.3725 13.7255 7.84314 7.84314 7.84314 23.5294
surf_collide	    1 diffuse 300.0 0.0
surf_modify         all collide 1

collide             vss air air.vss

fix		    in emit/surf air all perspecies yes twopass

timestep 	    0.0001

#dump                2 image all 10 image.*.ppm type type pdiam 0.1 #                    surf proc 0.01 size 512 512 zoom 1.75
#dump_modify	    2 pad 4

fix                 1 balance 10 1.0 rcb part

stats		    100
stats_style	    step cpu np nattempt ncoll nscoll nscheck
compute             q surf all all etot press mflux
fix                 qa ave/surf all 1 100 100 c_q[*] ave one
dump                ds surf all 100 dump.surf.txt id f_qa[*]
run 		    300
Memory usage per proc in Mbytes:
  particles (ave,min,max) = 0 0 0
  grid      (ave,min,max) = 1.51379 1.51379 1.51379
  surf      (ave,min,max) = 0.00514984 0.00514984 0.00514984
  modify    (ave,min,max) = 0.00114441 0.00114441 0.00114441
  total     (ave,min,max) = 1.52009 1.52009 1.52009
Step CPU Np Natt Ncoll Nscoll Nscheck 
       0            0        0        0        0        0        0 
     100     0.005065     5629        0        0        0     9302 
     200     0.015033    10824        0        0        0    10940 
     300     0.027965    14963        0        0        0    11568 
Loop time of 0.027969 on 1 procs for 300 steps with 14963 particles
Performance: 10726.161 timesteps/s, 160.496 Mparticle-step/s

MPI task timing breakdown:
Section |  min time  |  avg time  |  max time  |%varavg| %total
---------------------------------------------------------------
Move    | 0.020811   | 0.020811   | 0.020811   |   0.0 | 74.41
Coll    | 0.002581   | 0.002581   | 0.002581   |   0.0 |  9.23
Sort    | 0.001988   | 0.001988   | 0.001988   |   0.0 |  7.11
Comm    | 2e-05      | 2e-05      | 2e-05      |   0.0 |  0.07
Modify  | 0.002358   | 0.002358   | 0.002358   |   0.0 |  8.43
Output  | 8.5e-05    | 8.5e-05    | 8.5e-05    |   0.0 |  0.30
MPI Sync| 1.5e-05    | 1.5e-05    | 1.5e-05    |   0.0 |  0.05
Other   |            | 0.000111   |            |       |  0.40

Particle moves    = 2420850 (2.42M)
Cells touched     = 2457922 (2.46M)
Particle comms    = 0 (0K)
Boundary collides = 1746 (1.75K)
Boundary exits    = 1870 (1.87K)
SurfColl checks   = 2772454 (2.77M)
SurfColl occurs   = 116 (0.116K)
Surf reactions    = 0 (0K)
Collide attempts  = 0 (0K)
Collide occurs    = 0 (0K)
Reactions         = 0 (0K)
Particles stuck   = 0
Axisymm bad moves = 0

Particle-moves/CPUsec/proc: 8.65548e+07
Particle-moves/step: 8069.5
Cell-touches/particle/step: 1.01531
Particle comm iterations/step: 1
Particle fraction communicated: 0
Particle fraction colliding with boundary: 0.000721234
Particle fraction exiting boundary: 0.000772456
Surface-checks/particle/step: 1.14524
Surface-collisions/particle/step: 4.79171e-05
Surf-reactions/particle/step: 0
Collision-attempts/particle/step: 0
Collisions/particle/step: 0
Reactions/particle/step: 0

Particles: 14963 ave 14963 max 14963 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Cells:      100 ave 100 max 100 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
EmptyCell: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
Surfs:    50 ave 50 max 50 min
Histogram: 1 0 0 0 0 0 0 0 0 0
GhostSurf: 0 ave 0 max 0 min
Histogram: 1 0 0 0 0 0 0 0 0 0
