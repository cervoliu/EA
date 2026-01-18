#!/usr/bin/env python3
# coding: utf-8
"""Test Symbolic Stack Array."""

import unittest
import os
from triton import *

from src.symbolic_engine import SymbolicEngine, SolveMethod, Architecture


class TestStack(unittest.TestCase):

    """Testing Symbolic Engine."""

    def setUp(self):
        self.engine = SymbolicEngine(arch=Architecture.AARCH64, bound=4, solveMethod=SolveMethod.MERGE_REG)
        cwd = os.getcwd()
        self.eqDir = f"{cwd}/data/eqTests"
        self.inEqDir = f"{cwd}/data/inEqTests"
        self.memDir = f"{cwd}/data/memoryTests"
        self.tmpDir = f"{cwd}/data/tmpTests"
        self.benchmarkDir = f"{cwd}/data/benchmark"
        self.stackDir = f"{cwd}/data/stackTests"
        self.cexDumpPath = f"{cwd}/data/tmpTests/cexStack.json"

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
    # suite.addTest(TestStack('test_stack_Eq1'))
    # unittest.TextTestRunner().run(suite)
