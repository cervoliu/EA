#!/usr/bin/env python3
# coding: utf-8
"""Test return register"""

import unittest
import os
from triton import *

from src.symbolic_engine import SymbolicEngine, SolveMethod, Architecture

class TestUserRetReg(unittest.TestCase):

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

    def test_Eq4(self):
        self.engine.setReturnRegisterName('x0,x1')
        asmFile1 = f"{self.inEqDir}/multi_reg.s"
        asmFile2 = f"{self.inEqDir}/multi_reg2.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    def test_Eq4(self):
        self.engine.setReturnRegisterName('x0')
        asmFile1 = f"{self.inEqDir}/multi_reg.s"
        asmFile2 = f"{self.inEqDir}/multi_reg1.s"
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

    # def test_inEq3(self):
    #     self.engine.setReturnRegisterName('x0, x1')
    #     asmFile1 = f"{self.inEqDir}/multi_reg.s"
    #     asmFile2 = f"{self.inEqDir}/multi_reg1.s"
    #     equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
    #     self.assertEqual(equality, False)

if __name__ == "__main__":
    unittest.main()
