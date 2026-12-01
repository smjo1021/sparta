#!/bin/sh
# Start the coupling partner from inside a SPARTA input (via the "shell" command) as an independent program:
# the SPARTA rank that runs "shell" was launched by mpirun, and its MPI job environment (OMPI_*, PMIX_*, PRTE_*)
# must not leak into the partner, or the partner's own MPI (pyprecice/mpi4py) joins the wrong job and hangs.
for v in $(env | cut -d= -f1 | grep -E '^(OMPI_|PMIX_|PRTE_)'); do unset "$v"; done
exec "$@"
