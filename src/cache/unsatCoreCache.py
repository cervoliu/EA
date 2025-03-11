from triton import *
from bitarray import bitarray

class BinaryTrie:
    class TrieNode:
        def __init__(self):
            self.children = {}
            self.cores = []
        def add(self, core):
            self.cores.append(core)
        def get(self):
            return self.cores
    def __init__(self):
        self.root = self.TrieNode()

    def insert(self, bv: bitarray, core):
        node = self.root
        for bit in bv:
            if bit not in node.children:
                node.children[bit] = self.TrieNode()
            node = node.children[bit]
        node.add(core)

    def getCandidate(self, bv: bitarray, limit=-1):
        candidate = []
        def dfs(node, idx: int):
            if limit > 0 and len(candidate) >= limit:
                return
            if idx == len(bv):
                candidate.extend(node.get())
                return
            if 0 in node.children:
                dfs(node.children[0], idx + 1)
            if 1 in node.children and bv[idx]:
                dfs(node.children[1], idx + 1)
        dfs(self.root, 0)
        return candidate

class UnsatCoreCache:
    def __init__(self):
        self.cache = {}
        self.cnt = 0
        self.hitcnt = 0
        self.misscnt = 0
        self.n = 31
        self.trie = BinaryTrie()

        self.totalTime = 0

    def signature(self, core) -> bitarray:
        """
        Get the signature of an unsat core
        """
        bv = bitarray(self.n)
        bv.setall(0)
        for node in core:
            x = node.getHash() % self.n
            bv[x] = 1
        return bv

    def put(self, core):
        """
        Put an unsat core to the cache
        """
        core = sorted(core, key=lambda x: x.getHash())
        s = self.signature(core)
        self.trie.insert(s, core)
        self.cnt += 1

    def query(self, constraintList) -> bool:
        """
        Return `True` if finds a subset of the constraintList in the cache,
        otherwise return `False`
        """
        import time
        start_time = time.perf_counter()

        constraintList = sorted(constraintList, key=lambda x: x.getHash())
        q = self.signature(constraintList)
        candidate = self.trie.getCandidate(q)
        for core in candidate:
            i, j = 0, 0
            while i < len(core) and j < len(constraintList):
                if core[i].equalTo(constraintList[j]):
                    i += 1
                j += 1
            if i == len(core):
                self.hitcnt += 1
                return True
        self.misscnt += 1

        cache_time = time.perf_counter() - start_time
        self.totalTime += cache_time
        return False
    
    def size(self) -> int:
        return self.cnt