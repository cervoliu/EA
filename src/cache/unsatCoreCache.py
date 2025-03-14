from triton import *
import time

class TrieNode:
    def __init__(self):
        self.children = {}
        self.is_set = False

class Trie:
    def __init__(self):
        self.root = TrieNode()

    def insert(self, s):
        node = self.root
        for x in sorted(s):
            if x not in node.children:
                node.children[x] = TrieNode()
            node = node.children[x]
        node.is_set = True

    def has_subset(self, q, node=None, depth=0):
        if node is None:
            node = self.root
        if node.is_set:
            return True
        for x in q:
            if x in node.children and self.has_subset(q, node.children[x], depth + 1):
                return True
        return False

class UnsatCoreCache:
    def __init__(self):
        self.cache = {}
        self.cnt = 0
        self.hitcnt = 0
        self.misscnt = 0
        self.trie = Trie()

        self.totalTime = 0

    def put(self, core):
        """
        Put an unsat core to the cache
        """
        self.trie.insert(core)
        self.cnt += 1

    def query(self, signList) -> bool:
        """
        Return `True` if finds a subset of the constraintList in the cache,
        otherwise return `False`
        """
        start_time = time.perf_counter()

        has = self.trie.has_subset(signList)
        if has:
            self.hitcnt += 1
        else:
            self.misscnt += 1

        cache_time = time.perf_counter() - start_time
        self.totalTime += cache_time
        return has
    
    def size(self) -> int:
        return self.cnt