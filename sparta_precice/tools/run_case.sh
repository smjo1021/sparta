#!/bin/bash
# run_case.sh <case-dir> <input-file> <nranks> <tag> [sparta-binary]
# Runs SPARTA in <case-dir>/run_<tag>_np<nranks>/ with the given input, logs to log.<tag>.
# Deterministic by construction only if the input fixes the seed and uses `global comm/sort yes`.
set -u
CASE=$1; IN=$2; NP=$3; TAG=$4
SPA=${5:-/Users/ay807100/Documents/Codebase/sparta_new/sparta/build_mpi/src/spa_mac_mpi}
RUN="$CASE/run_${TAG}_np${NP}"
rm -rf "$RUN"; mkdir -p "$RUN"
# copy every non-run file of the case dir (inputs, species, surf data) into the run dir
for f in "$CASE"/*; do [ -f "$f" ] && cp "$f" "$RUN"/; done
cd "$RUN" || exit 1
/Users/ay807100/homebrew/bin/mpirun -np "$NP" "$SPA" -in "$IN" -log "log.$TAG" > "stdout.$TAG" 2>&1
EXIT=$?
echo "case=$CASE in=$IN np=$NP tag=$TAG exit=$EXIT"
grep -E "^Loop time" "log.$TAG" || tail -5 "stdout.$TAG"
exit $EXIT
