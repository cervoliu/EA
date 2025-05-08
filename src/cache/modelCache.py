from triton import *
from typing import List

class ModelCache:
    def __init__(self):
        self.cache = {}
        self.cnt = 0
        self.hitcnt = 0
        self.misscnt = 0

    def get(self, k: int) -> List:
        return self.cache.get(k, list())
    
    def add(self, k: int, model):
        if model == None:
            return
        pool = self.get(k)
        pool.append(model)
        self.cache[k] = pool
        self.cnt += 1

    def size(self) -> int:
        return self.cnt