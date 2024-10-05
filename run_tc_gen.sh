export PYTHONPATH="src/preProcess":$PYTHONPATH
export PYTHONPATH="src/symbolic_engine":$PYTHONPATH
export PYTHONPATH="src/specification":$PYTHONPATH
python src/tcgen.py $@
