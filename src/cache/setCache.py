from triton import *
from typing import Set

class TrieNode:
    def __init__(self):
        self.children = {}
        self.val = None

class Trie:
    def __init__(self):
        self.root = TrieNode()

    def insert(self, s: Set, value) -> bool:
        node = self.root
        for x in sorted(s):
            if x not in node.children:
                node.children[x] = TrieNode()
            node = node.children[x]
        if node.val != None:
            if node.val != value:
                raise RuntimeError("Inconsistent values for the same key.")
            return False
        node.val = value
        return True

    def query_subset(self, q: Set, node=None):
        if node is None:
            node = self.root
        if node.val is not None:
            # If the node has a value, it means we found a subset
            return node.val
        for x in node.children:
            if x not in q: continue
            val = self.query_subset(q, node.children[x])
            if val is not None:
                return val
        return None
    
    def query_superset(self, q: Set, node=None, i=0):
        if node is None:
            node = self.root
            q = sorted(q)

        if i == len(q):
            # If we've matched all elements in q, we found a superset
            if node.val is not None:
                return node.val
            # Even if current node is not a leaf, its descendants might be supersets
            for x in node.children:
                val = self.query_superset(q, node.children[x], i)
                if val is not None:
                    return val
            raise RuntimeError("Should not reach here.")
        
        for x in node.children:
            if x > q[i]: continue
            elif x == q[i]:
                val = self.query_superset(q, node.children[x], i + 1)
                if val is not None:
                    return val
            else:
                val = self.query_superset(q, node.children[x], i)
                if val is not None:
                    return val
        return None

class SetCache:
    def __init__(self):
        self.cnt = 0
        self.hitcnt = 0
        self.misscnt = 0
        self.trie = Trie()

        self.totalTime = 0

    def put(self, key, value=True) -> bool:
        """
        Put a (key, value) pair to the cache.
        While the key must be a set (of constraints), the value can be anything.
        Return True if the key is inserted successfully, False if the key already exists.
        """
        if self.trie.insert(key, value):
            self.cnt += 1
            return True
        return False

    def query_subset(self, key):
        """
        Return a pair, the first item is a boolean indicating
        whether the cache hits, the second item is the value.
        The cache hits if there is any key in the cache
        that is a subset of the querying key.
        """
        val = self.trie.query_subset(key)
        if val is not None:
            self.hitcnt += 1
            return True, val
        else:
            self.misscnt += 1
            return False, None
        
    def query_superset(self, key):
        """
        Return a pair, the first item is a boolean indicating
        whether the cache hits, the second item is the value.
        The cache hits if there is any key in the cache
        that is a superset of the querying key.
        """
        val = self.trie.query_superset(key)
        if val is not None:
            self.hitcnt += 1
            return True, val
        else:
            self.misscnt += 1
            return False, None
        
    def size(self) -> int:
        return self.cnt