from triton import *
from typing import Tuple

class SmtCache:
    """
    The cache data structure is actually a hash table now, 
    i.e. a python dict of which the key is AstNode and value is solver's return model 
    """
    def __init__(self):
        self.cache = {}
        self.hitcnt = 0
        self.misscnt = 0

    def put(self, key: int, value = True) -> bool:
        """
        Try to put a key-value pair into the cache, return `True`
        if the key is not in the cache. Otherwise, return `False`.
        """
        if key in self.cache:
            return False
        self.cache[key] = value
        return True

    def get(self, key) -> Tuple[bool, object]:
        """
        Return a tuple of two elements, the first one is a boolean value
        indicating whether the key exists in the cache, the second one is the value
        """
        if key in self.cache:
            self.hitcnt += 1
            return True, self.cache[key]
        else:
            self.misscnt += 1
            return False, None
        
    def size(self) -> int:
        return len(self.cache)