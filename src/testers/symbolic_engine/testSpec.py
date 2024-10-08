from checkAArch64_SE_WIP import symbolic_engine

#!/usr/bin/env python3
# coding: utf-8
"""Test Symbolic Stack Array."""

import unittest
import os
from triton import *


class TestSpec(unittest.TestCase):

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
        self.specPath = "/home/arm64/Desktop/EA/data/stackTests/spec/nocross.spec"
        self.specDir = "/home/arm64/Desktop/EA/data/specTests"

    def test_stack_inEq_wo_spec(self):
        self.engine.enableStackArray()
        asmFile1 = f"{self.stackDir}/ex1.s"
        asmFile2 = f"{self.stackDir}/ex1_ineq.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertFalse(equality)
        self.engine.disableStackArray()

    def test_stack_eq_with_spec(self):
        self.engine.enableStackArray()
        self.engine.setPreCondFile(self.specPath)
        asmFile1 = f"{self.stackDir}/ex1.s"
        asmFile2 = f"{self.stackDir}/ex1_ineq.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertTrue(equality)
        self.engine.disableStackArray()
        self.engine.clearPreCondFile()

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

if __name__ == "__main__":
    unittest.main()
