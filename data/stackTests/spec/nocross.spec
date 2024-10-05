(x0 <= -2 && x0 >= -0xfffffff) || (x0 >= 0 && x0 <= 0xfffffff)
#NOTE: currently spec can only constraint whole x0, e.g., w0 <= 0xffff is equal to x0 <= 0xffff
#NOTE2: use '#' to comment
x0 == x0
#NOTE3: we conjuct lines, i,e., the whole spec acts as "((x0 <= -2 && x0 >= -0xfffffff) || (x0 >= 0 && x0 <= 0xfffffff)) && (x0 == x0)"
