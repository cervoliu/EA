from smtCache import SmtCache

#!/usr/bin/env python3
# coding: utf-8
"""Test SmtCache Class Implementation."""

import unittest
from triton import *

class TestSmtCache(unittest.TestCase):
    
    """Testing the SMT cache."""

    def setUp(self):
        self.cache = SmtCache()
        self.ctx = TritonContext(ARCH.AARCH64)
        self.ctx.setSolver(SOLVER.Z3)
        self.ast = self.ctx.getAstContext()

    # def test_smt_cache_1(self):
    #     a = self.ast.bv(1, 8)
    #     b = self.ast.bv(2, 8)
    #     c = self.ast.bvadd(a, b)
    #     d = self.ast.bv(3, 8)
    #     e = self.ctx.simplify(c, solver=True)
    #     self.cache.put(c, "original")
    #     self.cache.put(d, "simplified")
    #     flag, val = self.cache.get(e)
    #     self.assertTrue(flag)
    #     self.assertEqual(val, "simplified")
    #     self.assertFalse(self.cache.put(d, "result"))

if __name__ == "__main__":
    unittest.main()