# -----------------------------------------------------------------------------
#   bExpression : expression LT expression
#              | expression GT expression
#              | expression LEQ expression
#              | expression GEQ expression
#              | expression EQ expression
#              | expression NEQ expression
#              | bExpression LAND bExpression
#              | bExpression LOR bExpression
#              | LPAREN bExpression RPAREN
#              | NEG bExpression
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
#              | LPAREN expression RPAREN
#
# -----------------------------------------------------------------------------

from ply.lex import lex
from ply.yacc import yacc

# --- Tokenizer

# All tokens must be named in advance.
tokens = ( 'PLUS', 'MINUS', 'TIMES', 'DIVIDE', 'LPAREN', 'RPAREN',
           'NAME', 'HEXNUMBER', 'NUMBER', 'LT', 'GT', 'LEQ', 'GEQ', 'EQ', 'NEQ',
           'NEG', 'LAND', 'LOR')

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

t_LT = r'<'
t_GT = r'>'
t_LEQ = r'<='
t_GEQ = r'>='
t_EQ = r'=='
t_NEQ = r'!='
t_NEG = r'!'
t_LAND = r'\&\&'
t_LOR = r'\|\|'

# A function can be used if there is an associated action.
# Write the matching regex in the docstring.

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
    bExpression : expression LT expression
                | expression GT expression
                | expression LEQ expression
                | expression GEQ expression
                | expression EQ expression
                | expression NEQ expression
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
    factor : LPAREN expression RPAREN
    '''
    # p[0] = ('grouped', p[2])
    p[0] = p[2]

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
