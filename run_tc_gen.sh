export PYTHONPATH="src/preProcess":$PYTHONPATH
export PYTHONPATH="src/symbolic_engine":$PYTHONPATH
export PYTHONPATH="src/specification":$PYTHONPATH
python3 src/tcgen.py $@
