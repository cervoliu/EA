# Transform the spec ast to triton ast
from triton import *
from parser import *
import re

# Build the lexer object
lexer = lex()
# Build the parser
parser = yacc(write_tables=False, debug=False)

def strict_match(pattern, string):
    return re.fullmatch(pattern, string) is not None

def transform(ast, ctx: TritonContext):
    assert isinstance(ast, tuple), f"{ast} is not a valid ast"
    astClass = ast[0]
    if astClass == 'binop':
        return transform_binop(ast, ctx)
    elif astClass == 'unary':
        return transform_unary(ast, ctx)
    elif astClass == 'name':
        return transform_variable(ast, ctx)
    elif astClass == 'number':
        return transform_number(ast, ctx)
    else:
        raise TypeError(f"{ast}: {astClass} is not a valid ast type")

def transform_binop(ast, ctx: TritonContext):
    assert isinstance(ast, tuple) and len(ast) == 4, f"{ast} is not a binary node"
    astCtx = ctx.getAstContext()
    binop = ast[1]
    node1 = transform(ast[2], ctx)
    node2 = transform(ast[3], ctx)
    nodeList = [node1, node2]
    # NOTE: currently we consider the cmp is signed

    if strict_match(t_LAND, binop):
        return astCtx.land(nodeList)
    elif strict_match(t_LOR, binop):
        return astCtx.lor(nodeList)
    elif strict_match(t_LT, binop):
        return astCtx.bvslt(node1, node2)
    elif strict_match(t_GT, binop):
        return astCtx.bvsgt(node1, node2)
    elif strict_match(t_LEQ, binop):
        return astCtx.bvsle(node1, node2)
    elif strict_match(t_GEQ, binop):
        return astCtx.bvsge(node1, node2)
    elif strict_match(t_NEQ, binop):
        return astCtx.lnot(astCtx.equal(node1, node2))
    elif strict_match(t_EQ, binop):
        return astCtx.equal(node1, node2)
    elif strict_match(t_PLUS, binop):
        return astCtx.bvadd(node1, node2)
    elif strict_match(t_MINUS, binop):
        return astCtx.bvadd(node1, astCtx.bvneg(node2))
    elif strict_match(t_TIMES, binop):
        return astCtx.bvmul(node1, node2)
    elif strict_match(t_DIVIDE, binop):
        return astCtx.bvsdiv(node1, node2)
    else:
        raise TypeError(f"{ast} is not a valid binop node")

def transform_unary(ast, ctx: TritonContext):
    assert isinstance(ast, tuple) and len(ast) == 3, f"{ast} is not a unary node"
    astCtx = ctx.getAstContext()
    unaryOp = ast[1]
    node = transform(ast[2], ctx)
    if strict_match(t_PLUS, unaryOp):
        return node
    elif strict_match(t_MINUS, unaryOp):
        return astCtx.bvneg(node)
    elif strict_match(t_NEG, unaryOp):
        return astCtx.lnot(node)
    else:
        raise ValueError(f"{ast} is not a valid unary node")

def transform_number(ast, ctx: TritonContext):
    assert isinstance(ast, tuple) and len(ast) == 2, f"{ast} is not a number node"
    astCtx = ctx.getAstContext()
    gpr_size = ctx.getGprBitSize()
    # NOTE: currently we only consider spec is of size 64,
    # therefore we ignore further size check
    number = ast[1]
    return astCtx.bv(number, gpr_size)

def transform_variable(ast, ctx: TritonContext):
    assert isinstance(ast, tuple) and len(ast) == 2, f"{ast} is not a variable node"
    name = ast[1]
    for reg in ctx.getAllRegisters():
        if reg.getName() == name:
            return ctx.getSymbolicRegister(reg).getAst()
    raise ValueError(f"{ast} is not a valid register name")

def parse_formula(spec: str, ctx: TritonContext):
    ast = parser.parse(spec)
    astNode = transform(ast, ctx)
    return astNode

def parse_formula_file(path: str, ctx: TritonContext):
    astNodes = []
    with open(path, 'r') as f:
        for line in f:
            if line and not line.startswith("#"):
                #NOTE: `#` is comment
                astNode = parse_formula(line, ctx)
                astNodes.append(astNode)
    return astNodes