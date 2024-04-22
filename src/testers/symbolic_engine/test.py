import sys
sys.path.append('/home/arm64/Desktop/EA/src/symbolic_engine')
from checkAArch64_SE import symbolic_engine


#!/usr/bin/env python3
# coding: utf-8
"""Test Symbolic Array."""

import unittest
from triton import *


class TestSymbolicEngine(unittest.TestCase):

    """Testing Symbolic Engine."""

    def setUp(self):
        self.engine = symbolic_engine(bound=4, solveMethod='merge')
        self.eqDir = "/home/arm64/Desktop/EA/data/eqTests"
        self.inEqDir = "/home/arm64/Desktop/EA/data/inEqTests"
        self.memDir = "/home/arm64/Desktop/EA/data/memoryTests"
        self.tmpDir = "/home/arm64/Desktop/EA/data/tmpTests"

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

    def test_memInEq1(self):
        asmFile1 = f"{self.memDir}/sumArray.s"
        asmFile2 = f"{self.memDir}/sumArray_inEq.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
        self.assertEqual(equality, False)

if __name__ == "__main__":
    unittest.main()

    # engine = symbolic_engine(bound=4, solveMethod='merge')
    # print("---- InEq Test. ----")
    # """InEq"""
    # prefix = "/home/arm64/Desktop/EA/data/inEqTests"
    # # asmFile1 = f"{prefix}/p7.s"
    # # asmFile2 = f"{prefix}/p7_add1.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # ineq2
    # asmFile1 = f"{prefix}/p13_add1.s"
    # asmFile2 = f"{prefix}/p13.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # ineq2
    # # asmFile1 = f"{prefix}/p23_del1.s"
    # # asmFile2 = f"{prefix}/p23.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # ineq2
    # # asmFile1 = f"{prefix}/p25_change1.s"
    # # asmFile2 = f"{prefix}/p25.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    
    # # print("---- Eq Test. ----")
    # # """Eq"""
    # # # p21
    # # prefix = "/home/arm64/Desktop/EA/data/eqTests"
    # # asmFile1 = f"{prefix}/p21_cycle_64_asplos13.s"
    # # asmFile2 = f"{prefix}/p21_cycle_64.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # p25
    # # asmFile1 = f"{prefix}/p25_eor.s"
    # # asmFile2 = f"{prefix}/p25_modify.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # jmp contained
    # # prefix = "/home/arm64/Desktop/EA/data/eqTests"
    # # asmFile1 = f"{prefix}/b.s"
    # # asmFile2 = f"{prefix}/b_res.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # # csel
    # # asmFile1 = f"{prefix}/csel_b.s"
    # # asmFile2 = f"{prefix}/csel.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # p10
    # # asmFile1 = f"{prefix}/p10_add1.s"
    # # asmFile2 = f"{prefix}/p10_eq_64.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # p13
    # # asmFile1 = f"{prefix}/p13_add1.s"
    # # asmFile2 = f"{prefix}/p13.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # loop
    # # prefix = "/home/arm64/Desktop/EA/data/eqTests"
    # # asmFile1 = f"{prefix}/loop.s"
    # # asmFile2 = f"{prefix}/loop.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)
    # # # p23
    # # prefix = "/home/arm64/Desktop/EA/data/eqTests"
    # # asmFile1 = f"{prefix}/p23 _add1.s"
    # # asmFile2 = f"{prefix}/p23.s"
    # # engine.check2AsmEquivalence(asmFile1, asmFile2)

    # # # print("---- Memory Test. ----")
    # # # """Mem Test"""
    # # # prefix = "/home/arm64/Desktop/EA/data/memoryTests"
    # # # # arraySum
    # # # asmFile1 = f"{prefix}/sumArray.s"
    # # # asmFile2 = f"{prefix}/sumArray_ident.s"
    # # # engine.check2AsmEquivalence(asmFile1, asmFile2)


    # print("---- Tmp Test. ----")
    # """Mem Test"""
    # prefix = "/home/arm64/Desktop/EA/data/tmpTests"
    # # arraySum
    # asmFile1 = f"{prefix}/tmp1.s"
    # asmFile2 = f"{prefix}/tmp2.s"
    # engine.check2AsmEquivalence(asmFile1, asmFile2)
    