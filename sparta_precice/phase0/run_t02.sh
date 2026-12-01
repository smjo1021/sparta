#!/bin/bash
# T0.2: C++ solver dummy (SolverOne) vs Python solver dummy (SolverTwo), shipped config.
# Both participants run in the SAME directory (default exchange-directory is ".").
set -u
P=/Users/ay807100/Documents/Codebase/git/dsmc/sparta/sparta_precice/phase0
R=$P/t02_run
rm -rf "$R"; mkdir -p "$R"; cd "$R" || exit 1
cp "$P/downloads/precice-config.xml" .
"$P/downloads/cpp_dummy/build/solverdummy" precice-config.xml SolverOne > cpp_SolverOne.out 2>&1 &
CPP_PID=$!
"$P/../venv/bin/python" -I "$P/downloads/py_dummy/solverdummy.py" precice-config.xml SolverTwo > py_SolverTwo.out 2>&1
PY_EXIT=$?
wait $CPP_PID
CPP_EXIT=$?
echo "cpp exit=$CPP_EXIT  py exit=$PY_EXIT"
echo "=== cpp DUMMY lines"; grep "DUMMY" cpp_SolverOne.out
echo "=== py DUMMY lines";  grep "DUMMY" py_SolverTwo.out
echo "=== files"; ls
echo "=== SolverOne iterations log"; cat precice-SolverOne-iterations.log 2>/dev/null
echo "=== SolverTwo iterations log"; cat precice-SolverTwo-iterations.log 2>/dev/null
