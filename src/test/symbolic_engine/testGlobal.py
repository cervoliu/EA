#!/usr/bin/env python3
# coding: utf-8
"""Test Symbolic Stack Array."""

import unittest
import os
from triton import *

from src.symbolic_engine import SymbolicEngine, SolveMethod, Architecture


class TestGlobal(unittest.TestCase):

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
        self.specPath = f"{cwd}/data/stackTests/spec/nocross.spec"
        self.specDir = f"{cwd}/data/specTests"
        self.globalDir = f"{cwd}/data/globalTests"

    def test_global_inEq(self):
        asmFile1 = f"{self.globalDir}/global1.s"
        asmFile2 = f"{self.globalDir}/global2.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertFalse(equality)

    def test_global_eq(self):
        asmFile1 = f"{self.globalDir}/global2.s"
        asmFile2 = f"{self.globalDir}/global3.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertTrue(equality)

if __name__ == "__main__":
    unittest.main()
