from checkAArch64_SE_WIP import symbolic_engine

#!/usr/bin/env python3
# coding: utf-8
"""Test Symbolic Stack Array."""

import unittest
import os
from triton import *


class TestStack(unittest.TestCase):

    """Testing Symbolic Engine."""

    def setUp(self):
        self.engine = symbolic_engine(bound=4, solveMethod=symbolic_engine.SOLVEMETHOD.MERGE_REG)
        self.eqDir = "/home/arm64/Desktop/EA/data/eqTests"
        self.inEqDir = "/home/arm64/Desktop/EA/data/inEqTests"
        self.memDir = "/home/arm64/Desktop/EA/data/memoryTests"
        self.tmpDir = "/home/arm64/Desktop/EA/data/tmpTests"
        self.benchmarkDir = "/home/arm64/Desktop/EA/data/benchmark"
        self.stackDir = "/home/arm64/Desktop/EA/data/stackTests"
        self.cexDumpPath = "/home/arm64/Desktop/EA/data/tmpTests/cexStack.json"

    """Eq Tests"""
    def test_stack_Eq1(self):
        self.engine.enableStackArray()
        asmFile1 = f"{self.stackDir}/ex1.s"
        asmFile2 = f"{self.stackDir}/ex1_eq.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2, cexPath=self.cexDumpPath)
        self.assertEqual(equality, True)
        self.engine.disableStackArray()

    """InEq Tests"""
    def test_nostack_inEq1(self):
        self.engine.disableStackArray()
        asmFile1 = f"{self.stackDir}/ex1.s"
        asmFile2 = f"{self.stackDir}/ex1_eq.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2, cexPath=self.cexDumpPath)
        self.assertEqual(equality, False)
        self.assertTrue(os.path.isfile(self.cexDumpPath))

    def test_stack_inEq1(self):
        self.engine.enableStackArray()
        asmFile1 = f"{self.stackDir}/ex1.s"
        asmFile2 = f"{self.stackDir}/ex1_ineq.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2, cexPath=self.cexDumpPath)
        self.assertEqual(equality, False)
        self.assertTrue(os.path.isfile(self.cexDumpPath))
        self.engine.disableStackArray()

if __name__ == "__main__":
    unittest.main()
    # suite = unittest.TestSuite()
    # suite.addTest(TestStack('test_nostack_inEq1'))
    # unittest.TextTestRunner().run(suite)