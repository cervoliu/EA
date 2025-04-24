from triton import *
import time

class TrieNode:
    def __init__(self):
        self.children = {}
        self.val = None

class Trie:
    def __init__(self):
        self.root = TrieNode()

    def insert(self, s, value):
        node = self.root
        for x in sorted(s):
            if x not in node.children:
                node.children[x] = TrieNode()
            node = node.children[x]
        node.val = value

    def query_subset(self, q, node=None):
        if node is None:
            node = self.root
        if node.val is not None:
            # If the node has a value, it means we found a subset
            return node.val
        for x in q:
            if x in node.children:
                val = self.query_subset(q, node.children[x])
                if val is not None:
                    return val
        return None

class SetCache:
    def __init__(self):
        self.cache = {}
        self.cnt = 0
        self.hitcnt = 0
        self.misscnt = 0
        self.trie = Trie()

        self.totalTime = 0

    def put(self, key, value=True):
        """
        Put a (key, value) pair to the cache.
        While the key must be a set (of constraints), the value can be anything.
        """
        self.trie.insert(key, value)
        self.cnt += 1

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
    
    def size(self) -> int:
        return self.cnt