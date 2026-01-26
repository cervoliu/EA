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
                raise RuntimeWarning("Inconsistent values for the same key.")
            return False
        node.val = value
        return True

    def query_subset(self, q: Set, node=None):
        """
        Iterative version to avoid recursion limit issues.
        Find if any key in the trie is a subset of q.
        """
        if node is None:
            node = self.root
        
        # Use explicit stack: each entry is a node to explore
        stack = [node]
        
        while stack:
            current = stack.pop()
            
            # If this node has a value, we found a subset
            if current.val is not None:
                return current.val
            
            # Add children that are in q to the stack
            for x in current.children:
                if x in q:
                    stack.append(current.children[x])
        
        return None
    
    def query_superset(self, q: Set, node=None, i=0):
        """
        Iterative version to avoid recursion limit issues.
        Find if any key in the trie is a superset of q.
        """
        if node is None:
            node = self.root
            q = sorted(q)
        
        # Use explicit stack: each entry is (node, index_in_q)
        stack = [(node, 0)]
        
        while stack:
            current, idx = stack.pop()
            
            if idx == len(q):
                # If we've matched all elements in q, check for superset
                if current.val is not None:
                    return current.val
                # Even if current node is not a leaf, its descendants might be supersets
                # Add all children with same index to continue searching
                for x in current.children:
                    stack.append((current.children[x], idx))
            else:
                # Need to match more elements
                for x in current.children:
                    if x > q[idx]:
                        continue
                    elif x == q[idx]:
                        # Matched this element, advance index
                        stack.append((current.children[x], idx + 1))
                    else:
                        # x < q[idx], skip this element but keep same index
                        stack.append((current.children[x], idx))
        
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