# -----------------------------------------------------------------------------
# Grammar (operator precedence):
#   bExpression : shift LT shift
#              | shift GT shift
#              | shift LEQ shift
#              | shift GEQ shift
#              | shift EQ shift
#              | shift NEQ shift
#              | bExpression LAND bExpression
#              | bExpression LOR bExpression
#              | LPAREN bExpression RPAREN
#              | NEG bExpression
#
#   shift      : expression LSHIFT expression
#              | expression RSHIFT expression
#              | expression
#
#   expression : term PLUS term
#              | term MINUS term
#              | term
#
#   term       : factor TIMES factor
#              | factor DIVIDE factor
#              | factor
#
#   factor     : NUMBER
#              | NAME
#              | PLUS factor
#              | MINUS factor
#              | LPAREN shift RPAREN
#              | LBRACKET shift RBRACKET
#
# -----------------------------------------------------------------------------

from ply.lex import lex
from ply.yacc import yacc

# --- Tokenizer

# All tokens must be named in advance.
tokens = ( 'PLUS', 'MINUS', 'TIMES', 'DIVIDE', 'LPAREN', 'RPAREN',
           'NAME', 'HEXNUMBER', 'NUMBER', 'LT', 'GT', 'LEQ', 'GEQ', 'EQ', 'NEQ',
           'NEG', 'LAND', 'LOR', 'LSHIFT', 'RSHIFT',
           'LBRACKET', 'RBRACKET', 'SIZE_KEYWORD', 'DOT')

# Ignored characters
t_ignore = ' \t'

# Token matching rules are written as regexs
t_PLUS = r'\+'
t_MINUS = r'-'
t_TIMES = r'\*'
t_DIVIDE = r'/'
t_LPAREN = r'\('
t_RPAREN = r'\)'
t_NAME = r'[a-zA-Z_][a-zA-Z0-9_]*'

t_LSHIFT = r'<<'
t_RSHIFT = r'>>'

t_LT = r'<'
t_GT = r'>'
t_LEQ = r'<='
t_GEQ = r'>='
t_EQ = r'=='
t_NEQ = r'!='
t_NEG = r'!'
t_LAND = r'\&\&'
t_LOR = r'\|\|'

t_LBRACKET = r'\['
t_RBRACKET = r'\]'
t_DOT = r'\.'

# A function can be used if there is an associated action.
# Write the matching regex in the docstring.

def t_SIZE_KEYWORD(t):
    r'(byte|word|dword|qword)'
    size_map = {'byte': 1, 'word': 2, 'dword': 4, 'qword': 8}
    t.value = size_map[t.value]
    return t

def t_HEXNUMBER(t):
    r'[0][xX][0-9a-fA-F]+'
    t.value = int(t.value, base=16)
    return t

def t_NUMBER(t):
    r'\d+'
    t.value = int(t.value)
    return t

# Ignored token with an action associated with it
def t_ignore_newline(t):
    r'\n+'
    t.lexer.lineno += t.value.count('\n')

# Error handler for illegal characters
def t_error(t):
    print(f'Illegal character {t.value[0]!r}')
    t.lexer.skip(1)
    
# --- Parser

# Write functions for each grammar rule which is
# specified in the docstring.
def p_bExpression_bin(p):
    '''
    bExpression : shift LT shift
                | shift GT shift
                | shift LEQ shift
                | shift GEQ shift
                | shift EQ shift
                | shift NEQ shift
                | bExpression LAND bExpression
                | bExpression LOR bExpression
    '''
    p[0] = ('binop', p[2], p[1], p[3])

def p_bExpression_neg(p):
    '''
    bExpression : NEG bExpression
    '''
    p[0] = ('unary', p[1], p[2])

def p_bExpression_grouped(p):
    '''
    bExpression : LPAREN bExpression RPAREN
    '''
    # p[0] = ('grouped', p[2])
    p[0] = p[2]

def p_expression(p):
    '''
    expression : term PLUS term
               | term MINUS term
    '''
    # p is a sequence that represents rule contents.
    #
    # expression : term PLUS term
    #   p[0]     : p[1] p[2] p[3]
    # 
    p[0] = ('binop', p[2], p[1], p[3])

def p_expression_term(p):
    '''
    expression : term
    '''
    p[0] = p[1]


def p_shift(p):
    '''
    shift : expression LSHIFT expression
          | expression RSHIFT expression
          | expression
    '''
    # shift has lower precedence than +/-, and higher than comparisons
    if len(p) == 4:
        p[0] = ('binop', p[2], p[1], p[3])
    else:
        p[0] = p[1]

def p_term(p):
    '''
    term : factor TIMES factor
         | factor DIVIDE factor
    '''
    p[0] = ('binop', p[2], p[1], p[3])

def p_term_factor(p):
    '''
    term : factor
    '''
    p[0] = p[1]

def p_factor_number(p):
    '''
    factor : HEXNUMBER
           | NUMBER
    '''
    p[0] = ('number', p[1])

def p_factor_name(p):
    '''
    factor : NAME
    '''
    p[0] = ('name', p[1])

def p_factor_unary(p):
    '''
    factor : PLUS factor
           | MINUS factor
    '''
    p[0] = ('unary', p[1], p[2])

def p_factor_grouped(p):
    '''
    factor : LPAREN shift RPAREN
    '''
    # parentheses now allow shift expressions
    p[0] = p[2]


def p_factor_memory(p):
    '''
    factor : LBRACKET shift RBRACKET
        | LBRACKET shift RBRACKET DOT SIZE_KEYWORD
        | LBRACKET shift PLUS shift RBRACKET
        | LBRACKET shift PLUS shift RBRACKET DOT SIZE_KEYWORD
        | LBRACKET shift MINUS shift RBRACKET
        | LBRACKET shift MINUS shift RBRACKET DOT SIZE_KEYWORD
    '''
    # [expr]
    if len(p) == 4:
        p[0] = ('memory', p[2], 4)
    
    # [expr].size
    elif len(p) == 6:
        p[0] = ('memory', p[2], p[5])
    
    # [expr + expr] or [expr - expr]
    elif len(p) == 5:
        p[0] = ('memory', ('binop', p[3], p[2], p[4]), 4)
    
    # [expr + expr].size or [expr - expr].size
    else:  # len(p) == 8
        p[0] = ('memory', ('binop', p[3], p[2], p[4]), p[7])

 
def p_error(p):
    print(f'Syntax error at {p.value if p else p!r}')


if __name__ == "__main__":
    # Build the lexer object
    lexer = lex()
    # Build the parser
    parser = yacc(write_tables=False, debug=False)
    # Parse an expression
    # ast = parser.parse('2 * 3 + 4 * (5 - x)',)
    # ast = parser.parse('(2 * 3 + 4 * (5 - x)) != 3',)
    ast = parser.parse('(x1 >= (x2 + 64)) && (x0 == 0x12345)')
    # ast = parser.parse('x0 = 0x12345')
    print(ast)
    test_cases = [
        '[x0] < 5',
        '[x0].byte < 5',
        '[x1 + 4] < 5',
        '[x0 + 16].word < 5',
        '[x0 - 8].word < 5',
        'x0 < (2 << x1)',
    ]
    
    for test in test_cases:
        try:
            ast = parser.parse(test)
            print(f"{test} -> {ast}")
        except Exception as e:
            print(f"Error parsing {test}: {e}")
