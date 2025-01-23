from triton import *

class AstNodeWrapper():
    """
    Triton provides AstNode class with getHash() and equalTo() methods, 
    but we should translate
    """
    def __init__(self, ast):
        self.ast = ast

    def __hash__(self):
        return self.ast.getHash()

    def __eq__(self, other):
        if isinstance(other, AstNodeWrapper):
            return self.ast.equalTo(other.ast)
        return False

class SmtCache:
    """
    The cache data structure is actually a hash table now, 
    i.e. a python dict of which the key is AstNode and value is solver's return model 
    """
    def __init__(self):
        self.cache = {}
        self.hitcnt = 0
        self.misscnt = 0

    def put(self, key, value) -> bool:
        key = AstNodeWrapper(key)
        if key in self.cache:
            return False
        self.cache[key] = value
        return True

    def get(self, key):
        key = AstNodeWrapper(key)
        if key in self.cache:
            self.hitcnt += 1
            return self.cache[key]
        else:
            self.misscnt += 1
            return None