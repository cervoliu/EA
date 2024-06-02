from checkAArch64_SE_WIP import symbolic_engine


#!/usr/bin/env python3
# coding: utf-8
"""Test Symbolic Array."""

import unittest
import os
from triton import *


class TestSymbolicEngine(unittest.TestCase):

    """Testing Symbolic Engine."""

    def setUp(self):
        self.engine = symbolic_engine(bound=4, solveMethod=symbolic_engine.SOLVEMETHOD.MERGE_REG)
        self.eqDir = "/home/arm64/Desktop/EA/data/eqTests"
        self.inEqDir = "/home/arm64/Desktop/EA/data/inEqTests"
        self.memDir = "/home/arm64/Desktop/EA/data/memoryTests"
        self.tmpDir = "/home/arm64/Desktop/EA/data/tmpTests"
        self.benchmarkDir = "/home/arm64/Desktop/EA/data/benchmark"
        self.cexDumpPath1 = "/home/arm64/Desktop/EA/data/tmpTests/cex1.json"
        self.cexDumpPath2 = "/home/arm64/Desktop/EA/data/tmpTests/cex2.json"

    """InEq Tests"""

    def test_inEq1(self):
        asmFile1 = f"{self.inEqDir}/p7.s"
        asmFile2 = f"{self.inEqDir}/p7_add1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2, cexPath=self.cexDumpPath1)
        self.assertEqual(equality, False)
        self.assertTrue(os.path.isfile(self.cexDumpPath1))


    """Mem Tests"""
    def test_memInEq2(self):
        asmFile1 = f"{self.memDir}/strlen.s"
        asmFile2 = f"{self.memDir}/strlen_ident_inEq1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2, cexPath=self.cexDumpPath2)
        self.assertEqual(equality, False)
        self.assertTrue(os.path.isfile(self.cexDumpPath2))

if __name__ == "__main__":
    unittest.main()
