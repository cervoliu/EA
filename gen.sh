export PYTHONPATH="src/preProcess":$PYTHONPATH
export PYTHONPATH="src/symbolic_engine":$PYTHONPATH
python3 src/tc_gen.py $@

# Example usage:
# ./gen.sh -f /home/q1w2e3r4/EA/EA/data/memoryTests/sumArray.s -tc tc.txt