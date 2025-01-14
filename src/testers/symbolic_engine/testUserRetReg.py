#!/usr/bin/env python3
# coding: utf-8
"""Test return register"""

import unittest
from triton import *
from checkAArch64_SE_WIP import symbolic_engine

class TestUserRetReg(unittest.TestCase):

    """Testing Symbolic Engine."""

    def setUp(self):
        self.engine = symbolic_engine(bound=4, solveMethod=symbolic_engine.SOLVEMETHOD.MERGE_REG)
        self.eqDir = "/home/arm64/Desktop/EA/data/eqTests"
        self.inEqDir = "/home/arm64/Desktop/EA/data/inEqTests"
        self.memDir = "/home/arm64/Desktop/EA/data/memoryTests"
        self.tmpDir = "/home/arm64/Desktop/EA/data/tmpTests"
        self.benchmarkDir = "/home/arm64/Desktop/EA/data/benchmark"
        self.stackDir = "/home/arm64/Desktop/EA/data/stackTests"

    """InEq Tests"""
    def test_Eq1(self):
        self.engine.setReturnRegisterName('x1')
        asmFile1 = f"{self.inEqDir}/p7.s"
        asmFile2 = f"{self.inEqDir}/p7_add1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    def test_Eq2(self):
        self.engine.setReturnRegisterName('x2')
        asmFile1 = f"{self.inEqDir}/p23.s"
        asmFile2 = f"{self.inEqDir}/p23_del1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)
    
    def test_Eq3(self):
        self.engine.setReturnRegisterName('None')
        asmFile1 = f"{self.inEqDir}/p7.s"
        asmFile2 = f"{self.inEqDir}/p7_add1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    def test_inEq1(self):
        self.engine.setReturnRegisterName('x0')
        asmFile1 = f"{self.inEqDir}/p7.s"
        asmFile2 = f"{self.inEqDir}/p7_add1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)
    
    def test_inEq2(self):
        self.engine.setReturnRegisterName('x0')
        asmFile1 = f"{self.inEqDir}/p23.s"
        asmFile2 = f"{self.inEqDir}/p23_del1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)

if __name__ == "__main__":
    unittest.main()
