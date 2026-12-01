#!/bin/bash
# Final regression of the key gates with the FINAL binary (clean rebuild), strictly sequential.
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice
S=/Users/ay807100/Documents/Codebase/sparta_new/sparta
SPA=$S/build_mpi_precice/src/spa_mac_mpi
PY=$P/venv/bin/python
M=/Users/ay807100/homebrew/bin/mpirun
FAIL=0
say () { echo "=================== $*"; }
coupled () { # rundir np input partner-cmd... : runs SPARTA (in.coupled copied from $input) with the partner started in rundir
  R=$1; NP=$2; IN=$3; shift 3
  cd "$R" || return 1; cp "$IN" in.coupled 2>/dev/null
  (perl -e 'alarm 900; exec @ARGV' "$@" > partner.out 2>&1 &)
  perl -e 'alarm 900; exec @ARGV' $M -np $NP $SPA -in in.coupled -log log.sparta > sparta.out 2>&1
  E=$?; sleep 1; pkill -9 -f "partners/" 2>/dev/null; pkill -9 -f prterun 2>/dev/null; sleep 1
  echo "sparta_exit=$E $(grep -a -c 'Fix precice: step' sparta.out) windows; $(grep -a -E 'PARTNER|done' partner.out | tail -1)"
  return $E
}
prep () { # case-dir -> fresh run dir (copies case files), echoes path
  R=$1/run_final_$2; rm -rf "$R"; mkdir -p "$R"; for f in $1/*; do [ -f "$f" ] && cp "$f" "$R"/; done; echo "$R"
}
say "T2.2 package binary, fix unused, 5 baseline cases x {1,4} ranks"
for c in adjust_circle adjust_sphere custom_file emit_surf sphere_dist; do for np in 1 4; do
  $P/tools/run_case.sh $P/phase1/cases/$c in.case $np final $SPA > /dev/null || FAIL=1
  $PY -I $P/tools/compare_dumps.py $P/work/baseline_e071055f/$c/np$np/dump.surf.txt $P/phase1/cases/$c/run_final_np$np/dump.surf.txt | sed "s/^/$c np$np: /" || FAIL=1
done; done
say "T5.1 temperature read path vs native file path (np 1,4)"
for np in 1 4; do R=$(prep $P/phase5/cases/temp np$np); coupled $R $np $P/phase5/cases/temp/in.coupled $PY -I $P/partners/partner_prescribe.py precice-config.xml MR --centroids centroids.txt --data Temperature --files file.custom.STEP --nevery 250
  $PY -I $P/phase5/check_t5.py $P/phase5/cases/temp/run_native_np$np $R | grep -E "dump columns|stats rows|RESULT" || FAIL=1; done
say "T5.2 emission read path vs native (np 1,4)"
for np in 1 4; do R=$(prep $P/phase5/cases/emit np$np); coupled $R $np $P/phase5/cases/emit/in.coupled $PY -I $P/partners/partner_prescribe.py precice-config.xml MR --centroids centroids.txt --data BlowingDensity:1 BlowingTemperature:2 BlowingVelocity:3-4 --files file.emit.STEP --nevery 100
  $PY -I $P/phase5/check_t5.py $P/phase5/cases/emit/run_native_np$np $R --attr-cols 1,2,3,4,5 | grep -E "dump columns|stats rows|RESULT" || FAIL=1; done
say "T6 closed loop vs native fix surf/temp: circle np1, np4; sphere np4 (MR-first explicit layout)"
for cfg in "circle 1" "circle 4" "sphere 4"; do set -- $cfg; R=$(prep $P/phase6/cases/$1 np$2); coupled $R $2 $P/phase6/cases/$1/in.coupled $PY -I $P/partners/partner_radeq.py precice-config.xml MR --centroids centroids.txt --read-time 0
  $PY -I $P/phase5/check_t5.py $P/phase6/cases/$1/run_native_np$2 $R --attr-cols 2 --log-native log.native | grep -E "dump columns|stats rows|RESULT" || FAIL=1; done
say "T7.0 SPARTA-first explicit vs native (np 1)"
R=$(prep $P/phase7/cases/circle np1); cp $P/phase7/config/precice-config-explicit.xml $R/precice-config.xml; coupled $R 1 $P/phase7/cases/circle/in.coupled $PY -I $P/partners/partner_radeq.py precice-config.xml MR --centroids centroids.txt
$PY -I $P/phase5/check_t5.py $P/phase7/cases/circle/run_native_np1 $R --attr-cols 2 --log-native log.native | grep -E "dump columns|stats rows|RESULT" || FAIL=1
say "T7.2 implicit Aitken tol 0.15 (np 1): converges every window"
R=$(prep $P/phase7/cases/circle imp); cp $P/phase7/config/precice-config-implicit-aitken-015.xml $R/precice-config.xml; coupled $R 1 $P/phase7/cases/circle/in.coupled.implicit $PY -I $P/partners/partner_radeq.py precice-config.xml MR --centroids centroids.txt
awk 'NR>1{n++; c+=$4; s+=$3} END{printf "windows %d converged %d iterations %d\n", n, c, s; if (c!=n) exit 1}' $R/precice-SPARTA-iterations.log || FAIL=1
say "T8.1 fix balance circle np4; T8.2 distributed sphere + balance np4 (ownership check live)"
R=$(prep $P/phase8/cases/circle np4); coupled $R 4 $P/phase8/cases/circle/in.coupled $PY -I $P/partners/partner_radeq.py precice-config.xml MR --centroids centroids.txt --read-time 0
$PY -I $P/phase5/check_t5.py $P/phase8/cases/circle/run_native_np4 $R --attr-cols 2 --log-native log.native | grep -E "dump columns|stats rows|RESULT" || FAIL=1
R=$(prep $P/phase8/cases/sphere np4); coupled $R 4 $P/phase8/cases/sphere/in.coupled $PY -I $P/partners/partner_radeq.py precice-config.xml MR --centroids centroids.txt --read-time 0
$PY -I $P/phase5/check_t5.py $P/phase8/cases/sphere/run_native_np4 $R --attr-cols 2 --log-native log.native | grep -E "dump columns|stats rows|RESULT" || FAIL=1
say "T9.1 C++ partner, circle np4"
R=$(prep $P/phase6/cases/circle cpp4); coupled $R 4 $P/phase6/cases/circle/in.coupled $P/partners/cpp/build/partner_radeq precice-config.xml MR centroids.txt
$PY -I $P/phase5/check_t5.py $P/phase6/cases/circle/run_native_np4 $R --attr-cols 2 --log-native log.native | grep -E "dump columns|stats rows|RESULT" || FAIL=1
say "shipped example, implicit config, np 4 (runs to completion, every window converged)"
E=$S/examples/precice; R=$P/phase10/example_implicit_np4; rm -rf $R; mkdir -p $R; cp $E/* $R/; cd $R && perl -e 'alarm 900; exec @ARGV' $M -np 4 $SPA -in in.circle.radeq -var config precice-config-implicit.xml -var python $PY -log log.sparta > sparta.out 2>&1; echo "sparta_exit=$? $(grep -a -c 'Fix precice: step' sparta.out) advances; $(tail -1 partner.out)"; awk 'NR>1{n++; c+=$4; s+=$3} END{printf "windows %d converged %d iterations %d\n", n, c, s; if (c!=n) exit 1}' precice-SPARTA-iterations.log || FAIL=1; pkill -9 -f partner_radeq.py 2>/dev/null
echo "FINAL REGRESSION FAIL=$FAIL"
