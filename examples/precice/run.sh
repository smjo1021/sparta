#!/bin/bash
# Convenience launcher for the preCICE examples (every input starts its own coupling partner).
#   ./run.sh [N] [circle|sphere|implicit|mirror]        N = MPI ranks (default 1), case default circle
#   circle   : in.circle.radeq  with precice-config.xml           (needs python3 + pyprecice: PYTHON=/path/to/python)
#   implicit : in.circle.radeq  with precice-config-implicit.xml
#   sphere   : in.sphere.radeq  with precice-config-3d.xml
#   mirror   : in.circle.mirror, SPARTA coupled to SPARTA, no Python; both participants on N ranks
#              (SPARTA=/path/to/spa_mac_mpi MPIRUN=/path/to/mpirun if they are not on PATH)
NP=${1:-1}; CASE=${2:-circle}
SPA=${SPARTA:-spa_mac_mpi}; MPI=${MPIRUN:-mpirun}; PY=${PYTHON:-python3}
rm -rf precice-run precice-profiling
case "$CASE" in
  circle)   exec $MPI -np $NP $SPA -in in.circle.radeq -var config precice-config.xml -var python $PY -log log.circle.radeq ;;
  implicit) exec $MPI -np $NP $SPA -in in.circle.radeq -var config precice-config-implicit.xml -var python $PY -log log.circle.radeq ;;
  sphere)   exec $MPI -np $NP $SPA -in in.sphere.radeq -var python $PY -log log.sphere.radeq ;;
  mirror)   exec $MPI -np $NP $SPA -in in.circle.mirror -var sparta $SPA -var mpirun $MPI -var np $NP -log log.circle.mirror ;;
  *) echo "unknown case $CASE (circle|sphere|implicit|mirror)"; exit 1 ;;
esac
