#!/bin/bash
# run_echo.sh <npA> <npB> <surfB: circle.surf|circle100.surf> <tag> : A (circle.surf) and B in one directory
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
SPA=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/build_mpi_precice/src/spa_mac_mpi
M=/Users/ay807100/homebrew/bin/mpirun; C=$P/phase11/echo; NPA=$1; NPB=$2; SURFB=$3; TAG=$4
R=$C/run_$TAG; rm -rf "$R"; mkdir -p "$R"; for f in $C/*; do [ -f "$f" ] && cp "$f" "$R"/; done; cd "$R" || exit 1
if [ "$SURFB" = circle100.surf ]; then cp file.tagB100 file.tagB; cp file.cxyB100 file.cxyB; fi
(perl -e 'alarm 900; exec @ARGV' $M -np $NPA $SPA -in in.echo -var who A -var other B -var surf circle.surf -log log.A > stdout.A 2>&1; echo "A exit=$?" > exit.A) &
sleep 1
perl -e 'alarm 900; exec @ARGV' $M -np $NPB $SPA -in in.echo -var who B -var other A -var surf $SURFB -log log.B > stdout.B 2>&1; echo "B exit=$?" > exit.B
wait
cat exit.A exit.B | tr '\n' ' '; echo "| A: $(grep -a -c 'Fix precice: step' stdout.A) windows | B: $(grep -a -c 'Fix precice: step' stdout.B) windows; errors: $(grep -a -c ERROR stdout.A stdout.B | tr '\n' ' ')"
