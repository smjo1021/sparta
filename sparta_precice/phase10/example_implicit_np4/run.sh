#!/bin/bash
# Run the example: mpirun -np N sparta -in in.circle.radeq   (the input starts the partner itself via `shell`)
# Implicit coupling: add  -var config precice-config-implicit.xml
# Needs: SPARTA built with PKG_PRECICE, and a python3 on PATH with pyprecice (pip install pyprecice).
NP=${1:-1}; CFG=${2:-precice-config.xml}
rm -rf precice-run precice-profiling
mpirun -np $NP ${SPARTA:-spa_mac_mpi} -in in.circle.radeq -var config $CFG -var python ${PYTHON:-python3} -log log.circle.radeq
