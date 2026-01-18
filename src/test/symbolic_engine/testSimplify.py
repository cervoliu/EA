#!/usr/bin/env python3
# coding: utf-8
"""Test Simplify."""

import unittest
from triton import *
import os

from src.symbolic_engine import SymbolicEngine, SolveMethod, Architecture

class TestSimplify(unittest.TestCase):

    """Testing Symbolic Engine."""

    def setUp(self):
        self.engine = SymbolicEngine(arch=Architecture.AARCH64, bound=4, solveMethod=SolveMethod.EMPTY)
        cwd = os.getcwd()
        self.engine.enableTrivialCache()
        # self.engine.enableStackArray()
        self.dataDir = f"{cwd}/data/newlib-mixed"
        self.tmpDir = f"{cwd}/data/tmpTests"
        self.engine.setReturnRegisterName("x0")

    def test_1(self):
        # self.engine.setReturnRegisterName("None")
        asmFile1 = f"{self.dataDir}/bsearch/gcc_o0/bsearch.s"
        asmFile2 = f"{self.dataDir}/bsearch/gcc_o1/bsearch.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
    
    def test_2(self):
        asmFile1 = f"{self.dataDir}/__messages_load_locale/gcc_o0/__messages_load_locale.s"
        asmFile2 = f"{self.dataDir}/__messages_load_locale/gcc_o1/__messages_load_locale.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)

    def test_3(self):
        asmFile1 = f"{self.tmpDir}/tmp1.s"
        asmFile2 = f"{self.tmpDir}/tmp2.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)

    # def test_4(self):
    #     asmFile1 = f"{self.tmpDir}/t2.s"
    #     asmFile2 = f"{self.tmpDir}/t1.s"
    #     equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)


if __name__ == "__main__":
    unittest.main()
    # suite = unittest.TestSuite()
    # suite.addTest(TestSymbolicEngine('test_1'))
    # unittest.TextTestRunner().run(suite)