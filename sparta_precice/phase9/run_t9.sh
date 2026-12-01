#!/bin/bash
# T9.1: Phase-6 cases unchanged (same XML, same SPARTA input), partner swapped Python -> C++.
# T9.2: data renamed end to end (XML + fix precice line + partner args), C++ partner.
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
SPA=/Users/ay807100/Documents/Codebase/sparta_new/sparta/build_mpi_precice/src/spa_mac_mpi
CPP=$P/partners/cpp/build/partner_radeq
PY=$P/venv/bin/python
M=/Users/ay807100/homebrew/bin/mpirun
FAIL=0
run_cpp () { # case np tag xml input qname tname
  C=$P/phase6/cases/$1; R=$P/phase9/runs/$1_$3_np$2; rm -rf "$R"; mkdir -p "$R"; for f in $C/*; do [ -f "$f" ] && cp "$f" "$R"/; done
  [ -n "$4" ] && cp "$4" "$R"/precice-config.xml; [ -n "$5" ] && cp "$5" "$R"/in.coupled
  cd "$R" || exit 1
  (perl -e 'alarm 600; exec @ARGV' $CPP precice-config.xml MR centroids.txt 100 0.9 1e-6 ${6:-HeatFlux} ${7:-Temperature} > partner.out 2>&1 &)
  perl -e 'alarm 600; exec @ARGV' $M -np $2 $SPA -in in.coupled -log log.sparta > sparta.out 2>&1
  echo "$1 $3 np=$2 sparta_exit=$? $(grep -a -c 'coupling finished' sparta.out) finished; partner: $(grep -a PARTNER partner.out)"
  sleep 1; pkill -9 -f partner_radeq 2>/dev/null
  $PY -I $P/phase5/check_t5.py $C/run_native_np$2 "$R" --attr-cols 2 --log-native log.native | grep -E "dump columns|stats rows|RESULT" || FAIL=1
}
echo "=================== T9.1 C++ partner, circle np=1 / np=4, sphere np=4 (inputs and XML byte-identical to Phase 6)"
run_cpp circle 1 cpp "" ""
run_cpp circle 4 cpp "" ""
run_cpp sphere 4 cpp "" ""
echo "--- T9.1 partner logs: C++ vs Python (same q and T sequence?)"
$PY -I $P/tools/compare_dumps.py $P/phase6/cases/circle/run_coupled_np1/partner_log.txt $P/phase9/runs/circle_cpp_np1/partner_log.txt --sort-col 1 || FAIL=1
echo "--- T9.1 SPARTA input and XML diff vs Phase 6 (must be empty):"
diff $P/phase6/cases/circle/in.coupled $P/phase9/runs/circle_cpp_np1/in.coupled && diff $P/phase6/cases/circle/precice-config.xml $P/phase9/runs/circle_cpp_np1/precice-config.xml && echo "no differences"
echo "=================== T9.2 renamed data (HeatFlux->q_wall, Temperature->T_wall), circle np=1, C++ partner"
mkdir -p $P/phase9/renamed
sed -e 's/HeatFlux/q_wall/g' -e 's/Temperature/T_wall/g' $P/phase6/cases/circle/precice-config.xml > $P/phase9/renamed/precice-config.xml
sed -e 's/write HeatFlux f_1 read Temperature s_temperature/write q_wall f_1 read T_wall s_temperature/' $P/phase6/cases/circle/in.coupled > $P/phase9/renamed/in.coupled
echo "--- lines changed in the SPARTA input: $(diff $P/phase6/cases/circle/in.coupled $P/phase9/renamed/in.coupled | grep -c '^>')"
precice-config-validate $P/phase9/renamed/precice-config.xml SPARTA > /dev/null 2>&1 && echo "renamed XML validates"
run_cpp circle 1 renamed $P/phase9/renamed/precice-config.xml $P/phase9/renamed/in.coupled q_wall T_wall
echo "T9 FAIL=$FAIL"
