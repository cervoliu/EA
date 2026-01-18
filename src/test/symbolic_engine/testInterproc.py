#!/usr/bin/env python3
# coding: utf-8
"""Test interprocedure call."""

import unittest
import os
from triton import *

from src.symbolic_engine import SymbolicEngine, SolveMethod, Architecture


class TestInterproc(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        cwd = os.getcwd()
        cls.interprocDir = f"{cwd}/data/interprocTests"
        os.system(f"cd {cls.interprocDir} && make")

    def setUp(self):
        self.engine = SymbolicEngine(arch=Architecture.X86_64, solveMethod=SolveMethod.EMPTY)
        self.engine.enableStackArray()
        self.engine.setCallBound(4)
        self.engine.setLoopBound(4)
        
    def test_fib(self):
        fib_recursive = f"{self.interprocDir}/bin/fib_recursive.elf"
        fib_loop = f"{self.interprocDir}/bin/fib_loop.elf"
        equality, _ = self.engine.check2AsmEquivalence(fib_loop, fib_recursive)
        self.assertTrue(equality)

    def test_times2(self):
        times2 = f"{self.interprocDir}/bin/times2.elf"
        times2_new = f"{self.interprocDir}/bin/times2_new.elf"
        times2_naive = f"{self.interprocDir}/bin/times2_naive.elf"
        res1, _ = self.engine.check2AsmEquivalence(times2, times2_new)
        self.assertTrue(res1)
        res2, _ = self.engine.check2AsmEquivalence(times2, times2_naive)
        self.assertFalse(res2)

    def test_gcd_signed(self):
        """
         NOTE: In this unittest, z3 runs faster in the solving stage,
         while bitwuzla runs faster in the symbolic execution stage.
         z3 could produce results in affordable time, so we specify the solver as z3.
        """
        self.engine.setSolver("z3")

        gcd_recursive = f"{self.interprocDir}/bin/gcd_recursive.elf"
        gcd_mod = f"{self.interprocDir}/bin/gcd_mod.elf"
        gcd_sub = f"{self.interprocDir}/bin/gcd_sub.elf"

        res1, _ = self.engine.check2AsmEquivalence(gcd_mod, gcd_recursive)
        self.assertTrue(res1)

        res2, _ = self.engine.check2AsmEquivalence(gcd_sub, gcd_recursive)
        self.assertFalse(res2)

    # def test_gcd_unsigned(self):
    #     """
    #     in this unittest, z3 runs about 111 seconds, bitwuzla runs about 28 seconds.
    #     """
    #     self.engine.setSolver("bitwuzla")

    #     gcd_recursive_u = f"{self.interprocDir}/bin/gcd_recursive_u.elf"
    #     gcd_sub_u = f"{self.interprocDir}/bin/gcd_sub_u.elf"

    #     res, _ = self.engine.check2AsmEquivalence(gcd_recursive_u, gcd_sub_u)
    #     self.assertTrue(res)

if __name__ == "__main__":
    unittest.main()
