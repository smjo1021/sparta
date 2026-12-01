#!/bin/bash
# run_mirror.sh <np> : SPARTA-A and SPARTA-B (identical inputs, same seed, np ranks each) in one directory
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
SPA=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/build_mpi_precice/src/spa_mac_mpi
M=/Users/ay807100/homebrew/bin/mpirun; C=$P/phase11/mirror; NP=$1
R=$C/run_np$NP; rm -rf "$R"; mkdir -p "$R"; for f in $C/*; do [ -f "$f" ] && cp "$f" "$R"/; done; cd "$R" || exit 1
(perl -e 'alarm 900; exec @ARGV' $M -np $NP $SPA -in in.mirror -var who A -var other B -log log.A > stdout.A 2>&1; echo "A exit=$?" > exit.A) &
sleep 1
perl -e 'alarm 900; exec @ARGV' $M -np $NP $SPA -in in.mirror -var who B -var other A -log log.B > stdout.B 2>&1; echo "B exit=$?" > exit.B
wait
cat exit.A exit.B | tr '\n' ' '; echo "| A: $(grep -a -c 'Fix precice: step' stdout.A) windows, $(grep -a 'coupling finished' stdout.A | sed 's/.*step //') | B: $(grep -a -c 'Fix precice: step' stdout.B) windows, $(grep -a 'coupling finished' stdout.B | sed 's/.*step //')"
