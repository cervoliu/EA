from triton import *
from setCache import SetCache
class PathCache():
    def __init__(self):
        self.cnt = 0
        self.hitcnt = 0
        self.misscnt = 0
        self.effect = {}

    def put(self, p, e) -> bool:
        c = self.effect.get(e)
        if c is None:
            c = SetCache()
            self.effect[e] = c
        if c.put(p):
            self.cnt += 1
            return True
        return False

    def query_subset(self, p, e) -> bool:
        c = self.effect.get(e)
        if c is None:
            self.misscnt += 1
            return False
        has, _ = c.query_subset(p)
        self.hitcnt += 1 if has else 0
        self.misscnt += 1 if not has else 0
        return has
    
    def query_superset(self, p, e) -> bool:
        c = self.effect.get(e)
        if c is None:
            self.misscnt += 1
            return False
        has, _ = c.query_superset(p)
        self.hitcnt += 1 if has else 0
        self.misscnt += 1 if not has else 0
        return has
    
    def size(self) -> int:
        return self.cnt
