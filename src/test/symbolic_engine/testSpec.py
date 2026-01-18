#!/usr/bin/env python3
# coding: utf-8
"""Test Symbolic Stack Array."""

import unittest
import os
from triton import *

from src.symbolic_engine import SymbolicEngine, SolveMethod, Architecture


class TestSpec(unittest.TestCase):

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

    def test_stack_inEq_wo_spec(self):
        self.engine.enableStackArray()
        asmFile1 = f"{self.stackDir}/ex1.s"
        asmFile2 = f"{self.stackDir}/ex1_ineq.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertFalse(equality)
        self.engine.disableStackArray()

    # def test_stack_eq_with_spec(self):
    #     self.engine.enableStackArray()
    #     self.engine.setPreCondFile(self.specPath)
    #     asmFile1 = f"{self.stackDir}/ex1.s"
    #     asmFile2 = f"{self.stackDir}/ex1_ineq.s"
    #     equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
    #     self.assertTrue(equality)
    #     self.engine.disableStackArray()
    #     self.engine.clearPreCondFile()

    def test_nocross_spec(self):
        self.engine.enableStackArray()
        specPath = f"{self.specDir}/nocross.spec"
        self.engine.setPreCondFile(specPath)
        asmFile1 = f"{self.specDir}/nocross1.s"
        asmFile2 = f"{self.specDir}/nocross2.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertTrue(equality)
        self.engine.disableStackArray()
        self.engine.clearPreCondFile()

    def test_memory_spec(self):
        self.engine.enableStackArray()
        specPath = f"{self.specDir}/mem_eq_1.spec"
        self.engine.setPreCondFile(specPath)
        asmFile1 = f"{self.specDir}/mem1.s"
        asmFile2 = f"{self.specDir}/mem2.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertTrue(equality)
        self.engine.disableStackArray()
        self.engine.clearPreCondFile()

if __name__ == "__main__":
    unittest.main()
