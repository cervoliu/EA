from checkAArch64_SE_WIP import symbolic_engine

#!/usr/bin/env python3
# coding: utf-8
"""Test Symbolic Stack Array."""

import unittest
import os
from triton import *


class TestGlobal(unittest.TestCase):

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
        self.globalDir = "/home/arm64/Desktop/EA/data/globalTests"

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
