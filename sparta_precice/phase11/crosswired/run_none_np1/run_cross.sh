#!/bin/bash
# run_cross.sh <np> <variant none|aitken> : A at 2634.1 m/s, B at 1317.05 m/s, parallel-implicit
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
SPA=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/build_mpi_precice/src/spa_mac_mpi
M=/Users/ay807100/homebrew/bin/mpirun; C=$P/phase11/crosswired; NP=$1; V=$2
R=$C/run_${V}_np$NP; rm -rf "$R"; mkdir -p "$R"; for f in $C/*; do [ -f "$f" ] && cp "$f" "$R"/; done; cp $C/precice-config-$V.xml $R/precice-config.xml; cd "$R" || exit 1
(perl -e 'alarm 1200; exec @ARGV' $M -np $NP $SPA -in in.cross -var who A -var other B -var vs 2634.1 -log log.A > stdout.A 2>&1; echo "A exit=$?" > exit.A) &
sleep 1
perl -e 'alarm 1200; exec @ARGV' $M -np $NP $SPA -in in.cross -var who B -var other A -var vs 1317.05 -log log.B > stdout.B 2>&1; echo "B exit=$?" > exit.B
wait
cat exit.A exit.B | tr '\n' ' '; echo "| A: $(grep -a -c 'Fix precice: step' stdout.A) advances, $(grep -a 'coupling finished' stdout.A | sed 's/.*step //') | B: $(grep -a -c 'Fix precice: step' stdout.B) advances, $(grep -a 'coupling finished' stdout.B | sed 's/.*step //'); errors: $(grep -a -c ERROR stdout.A stdout.B | tr '\n' ' ')"
