export PYTHONPATH="src/preProcess":$PYTHONPATH
export PYTHONPATH="src/symbolic_engine":$PYTHONPATH
python3 src/main.py $@
