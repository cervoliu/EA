#!/usr/bin/env python3
# coding: utf-8
"""Test Symbolic Array."""

import unittest
import os
from triton import *

from src.symbolic_engine import SymbolicEngine, SolveMethod, Architecture


class TestSymbolicEngine(unittest.TestCase):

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

    def test_inEq1(self):
        asmFile1 = f"{self.inEqDir}/p7.s"
        asmFile2 = f"{self.inEqDir}/p7_add1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)

    def test_inEq2(self):
        asmFile1 = f"{self.inEqDir}/p13.s"
        asmFile2 = f"{self.inEqDir}/p13_add1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)
    
    def test_inEq3(self):
        asmFile1 = f"{self.inEqDir}/p23.s"
        asmFile2 = f"{self.inEqDir}/p23_del1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)

    def test_inEq4(self):
        asmFile1 = f"{self.inEqDir}/p25.s"
        asmFile2 = f"{self.inEqDir}/p25_change1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)

    """Eq Tests"""

    def test_eq1(self):
        asmFile1 = f"{self.eqDir}/p21_cycle_64.s"
        asmFile2 = f"{self.eqDir}/p21_cycle_64_asplos13.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    def test_eq2(self):
        asmFile1 = f"{self.eqDir}/p25_eor.s"
        asmFile2 = f"{self.eqDir}/p25_modify.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    def test_eq3(self):
        asmFile1 = f"{self.eqDir}/b.s"
        asmFile2 = f"{self.eqDir}/b_res.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)
    
    def test_eq4(self):
        asmFile1 = f"{self.eqDir}/csel.s"
        asmFile2 = f"{self.eqDir}/csel_b.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)
    
    def test_eq5(self):
        asmFile1 = f"{self.eqDir}/p10_add1.s"
        asmFile2 = f"{self.eqDir}/p10_eq_64.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)
    
    def test_eq6(self):
        asmFile1 = f"{self.eqDir}/loop.s"
        asmFile2 = f"{self.eqDir}/loop_res.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    def test_eq7(self):
        asmFile1 = f"{self.eqDir}/p13_add1.s"
        asmFile2 = f"{self.eqDir}/p13.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    def test_eq8(self):
        asmFile1 = f"{self.eqDir}/p23_add1.s"
        asmFile2 = f"{self.eqDir}/p23.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    """Mem Tests"""
    def test_memEq1(self):
        asmFile1 = f"{self.memDir}/sumArray.s"
        asmFile2 = f"{self.memDir}/sumArray_ident.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    def test_memEq2(self):
        asmFile1 = f"{self.memDir}/strlen.s"
        asmFile2 = f"{self.memDir}/strlen_ident.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    def test_memEq3(self):
        # 数组正着算sum vs 倒着算
        asmFile1 = f"{self.memDir}/sumArray_fixlen_original.s"
        asmFile2 = f"{self.memDir}/sumArray_fixlen_1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)
    
    def test_memEq4(self):
        # 数组正着算sum vs 倒着算
        asmFile1 = f"{self.memDir}/vector1.s"
        asmFile2 = f"{self.memDir}/vector2.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)
    
    def test_memInEq1(self):
        asmFile1 = f"{self.memDir}/sumArray.s"
        asmFile2 = f"{self.memDir}/sumArray_inEq.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)

    def test_memInEq2(self):
        asmFile1 = f"{self.memDir}/strlen.s"
        asmFile2 = f"{self.memDir}/strlen_ident_inEq1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)
    
    def test_memInEq3(self):
        asmFile1 = f"{self.memDir}/strlen.s"
        asmFile2 = f"{self.memDir}/strlen_ident_inEq2.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)

    def test_memInEq4(self):
        # 数组长度小了1
        asmFile1 = f"{self.memDir}/sumArray_fixlen_original.s"
        asmFile2 = f"{self.memDir}/sumArray_fixlen_2.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)

    def test_strcmp_InEq1(self):
        # 做了个指令重排，导致结果可能出错
        asmFile1 = f"{self.memDir}/strcmp.s"
        asmFile2 = f"{self.memDir}/strcmp_1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)

    def test_strcmp_Eq1(self):
        # 做了个指令重排，并且是正确的
        asmFile1 = f"{self.memDir}/strcmp.s"
        asmFile2 = f"{self.memDir}/strcmp_2.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    # def test_addOne_Eq1(self):
    #     # 遍历数组顺序相反
    #     self.engine.setLoopBound(4)
    #     self.engine.setCheckMode(self.engine.CHECKMODE.PERBYTE) 
    #     asmFile1 = f"{self.memDir}/addOne.s"
    #     asmFile2 = f"{self.memDir}/addOne_1.s"
    #     equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
    #     self.assertEqual(equality, True)
    #     self.engine.setCheckMode(self.engine.CHECKMODE.WHOLEMEM) 

    def test_addOne_Eq2(self):
        # fixed length
        saved = self.engine.loopBound
        self.engine.loopBound = 15

        asmFile1 = f"{self.memDir}/addOne_fixlen.s"
        asmFile2 = f"{self.memDir}/addOne_fixlen_1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)

        self.engine.loopBound = saved
        self.assertEqual(equality, True)

    def test_writeTest_Eq1(self):
        # fixed length
        saved = self.engine.loopBound
        self.engine.loopBound = 20

        asmFile1 = f"{self.memDir}/writeTest.s"
        asmFile2 = f"{self.memDir}/writeTest1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)

        self.engine.loopBound = saved
        self.assertEqual(equality, True)

    def test_writeTest_InEq1(self):
        # fixed length
        saved = self.engine.loopBound
        self.engine.loopBound = 20

        asmFile1 = f"{self.memDir}/writeTest.s"
        asmFile2 = f"{self.memDir}/writeTest2.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)

        self.engine.loopBound = saved
        self.assertEqual(equality, False)
    
    def test_atomicAddUint32_Eq1(self):
        asmFile1 = f"{self.benchmarkDir}/atomicAddUint32/atomicAddUint32.s"
        asmFile2 = f"{self.benchmarkDir}/atomicAddUint32/res.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    def test_atomicAddUint64_Eq1(self):
        # self.engine.setCheckMode(self.engine.CHECKMODE.WHOLEMEM)
        asmFile1 = f"{self.benchmarkDir}/atomicAddUint64/atomicAddUint64.s"
        asmFile2 = f"{self.benchmarkDir}/atomicAddUint64/res.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)

    def test_atomicCAS32_Eq1(self):
        asmFile1 = f"{self.benchmarkDir}/atomicCAS32/atomicCAS32.s"
        asmFile2 = f"{self.benchmarkDir}/atomicCAS32/res.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    def test_atomicOr_Eq1(self):
        asmFile1 = f"{self.benchmarkDir}/atomicOr/atomicOrr.s"
        asmFile2 = f"{self.benchmarkDir}/atomicOr/res.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    def test_atomicSwap64_Eq1(self):
        asmFile1 = f"{self.benchmarkDir}/atomicSwap64/atomicSwap64.s"
        asmFile2 = f"{self.benchmarkDir}/atomicSwap64/res.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)
    
    """Stack mode test"""
    """Stack Eq Tests"""
    def test_stack_Eq1(self):
        self.engine.enableStackArray()
        asmFile1 = f"{self.stackDir}/ex1.s"
        asmFile2 = f"{self.stackDir}/ex1_eq.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)
        self.engine.disableStackArray()

    """Stack InEq Tests"""
    def test_nostack_inEq1(self):
        self.engine.disableStackArray()
        asmFile1 = f"{self.stackDir}/ex1.s"
        asmFile2 = f"{self.stackDir}/ex1_eq.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)

    def test_stack_inEq1(self):
        self.engine.enableStackArray()
        asmFile1 = f"{self.stackDir}/ex1.s"
        asmFile2 = f"{self.stackDir}/ex1_ineq.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)
        self.engine.disableStackArray()

    """User defined register test"""
    def test_userReg_Eq1(self):
        self.engine.setReturnRegisterName('x1')
        asmFile1 = f"{self.inEqDir}/p7.s"
        asmFile2 = f"{self.inEqDir}/p7_add1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    def test_userReg_Eq2(self):
        self.engine.setReturnRegisterName('x2')
        asmFile1 = f"{self.inEqDir}/p23.s"
        asmFile2 = f"{self.inEqDir}/p23_del1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, True)

    def test_userReg_inEq1(self):
        self.engine.setReturnRegisterName('x0')
        asmFile1 = f"{self.inEqDir}/p7.s"
        asmFile2 = f"{self.inEqDir}/p7_add1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)
    
    def test_userReg_inEq2(self):
        self.engine.setReturnRegisterName('x0')
        asmFile1 = f"{self.inEqDir}/p23.s"
        asmFile2 = f"{self.inEqDir}/p23_del1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)


if __name__ == "__main__":
    unittest.main()
    # suite = unittest.TestSuite()
    # suite.addTest(TestSymbolicEngine('test_atomicAddUint64_Eq1'))
    # suite.addTest(TestSymbolicEngine('test_nostack_inEq1'))
    # unittest.TextTestRunner().run(suite)
