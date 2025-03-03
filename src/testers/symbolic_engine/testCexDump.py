from checkAArch64_SE_WIP import symbolic_engine
import json

#!/usr/bin/env python3
# coding: utf-8
"""Test Symbolic Array."""

import unittest
import os
from triton import *


class TestCexDump(unittest.TestCase):

    """Testing Symbolic Engine."""

    def setUp(self):
        self.engine = symbolic_engine(bound=4, solveMethod=symbolic_engine.SOLVEMETHOD.MERGE_REG)
        self.eqDir = "/home/arm64/Desktop/EA/data/eqTests"
        self.inEqDir = "/home/arm64/Desktop/EA/data/inEqTests"
        self.memDir = "/home/arm64/Desktop/EA/data/memoryTests"
        self.tmpDir = "/home/arm64/Desktop/EA/data/tmpTests"
        self.benchmarkDir = "/home/arm64/Desktop/EA/data/benchmark"
        self.cexDir = "/home/arm64/Desktop/EA/data/cexTests"
        self.cexDumpPath1 = "/home/arm64/Desktop/EA/data/tmpTests/cex1.json"
        self.cexDumpPath2 = "/home/arm64/Desktop/EA/data/tmpTests/cex2.json"
        self.cexDumpPath3 = "/home/arm64/Desktop/EA/data/tmpTests/cex3.json"
        self.cexDumpPath4 = "/home/arm64/Desktop/EA/data/tmpTests/cex4.json"
        self.cexDumpPath = "/home/arm64/Desktop/EA/data/tmpTests/cex.json"
        self.specDir = "/home/arm64/Desktop/EA/data/specTests"
        self.globalDir = "/home/arm64/Desktop/EA/data/globalTests"

    """InEq Tests"""
    def test_inEq1(self):
        asmFile1 = f"{self.inEqDir}/p7.s"
        asmFile2 = f"{self.inEqDir}/p7_add1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2, cexPath=self.cexDumpPath1)
        self.assertEqual(equality, False)
        self.assertTrue(os.path.isfile(self.cexDumpPath1))


    """Mem Tests"""
    def test_memInEq1(self):
        asmFile1 = f"{self.cexDir}/cex1.s"
        asmFile2 = f"{self.cexDir}/cex2.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2, cexPath=self.cexDumpPath)
        self.assertEqual(equality, False)
        self.assertTrue(os.path.isfile(self.cexDumpPath))
        with open(self.cexDumpPath, 'r') as f:
            cex = json.load(f)
            mem = list(filter(lambda x: x.startswith("memory#"), cex))
            self.assertGreaterEqual(len(mem), 24)

    def test_memInEq2(self):
        asmFile1 = f"{self.memDir}/strlen.s"
        asmFile2 = f"{self.memDir}/strlen_ident_inEq1.s"
        equality, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2, cexPath=self.cexDumpPath2)
        self.assertEqual(equality, False)
        self.assertTrue(os.path.isfile(self.cexDumpPath2))

    """Single file execution"""
    def test_singleFile1(self):
        asmFile1 = f"{self.memDir}/strlen.s"
        self.engine.symbolicExecution(asmFile1, tc_path=self.cexDumpPath3)
        self.assertTrue(os.path.isfile(self.cexDumpPath3))

    def test_singleFile2(self):
        asmFile1 = f"{self.eqDir}/csel_b.s"
        self.engine.symbolicExecution(asmFile1, tc_path=self.cexDumpPath4)
        self.assertTrue(os.path.isfile(self.cexDumpPath4))
    
    def test_multiPath(self):
        asmFile1 = f"{self.eqDir}/csel_b.s"
        self.engine.setCasePerPath(2)
        self.engine.symbolicExecution(asmFile1, tc_path=self.cexDumpPath4)
        self.assertTrue(os.path.isfile(self.cexDumpPath4))
        with open(self.cexDumpPath4, 'r') as f:
            result = json.load(f)
            self.assertEqual(len(result), 4)
        self.engine.symbolicExecution.cache_clear()
        self.engine.setCasePerPath(1)
        self.engine.symbolicExecution(asmFile1, tc_path=self.cexDumpPath4)
        self.assertTrue(os.path.isfile(self.cexDumpPath4))
        with open(self.cexDumpPath4, 'r') as f:
            result = json.load(f)
            self.assertEqual(len(result), 2)

    def test_case_generation_spec(self):
        asmFile1 = f"{self.eqDir}/csel_b.s"
        self.engine.setCasePerPath(2)
        self.engine.symbolicExecution(asmFile1, tc_path=self.cexDumpPath4)
        self.assertTrue(os.path.isfile(self.cexDumpPath4))
        with open(self.cexDumpPath4, 'r') as f:
            result = json.load(f)
            self.assertEqual(len(result), 4)
        specPath = f"{self.specDir}/csel_b.spec"
        self.engine.symbolicExecution.cache_clear()
        self.engine.setPreCondFile(specPath)
        self.engine.symbolicExecution(asmFile1, tc_path=self.cexDumpPath4)
        self.assertTrue(os.path.isfile(self.cexDumpPath4))
        with open(self.cexDumpPath4, 'r') as f:
            result = json.load(f)
            self.assertEqual(len(result), 2)

    def test_global_cex1(self):
        asmFile1 = f"{self.globalDir}/global2.s"
        self.engine.setCasePerPath(2)
        self.engine.symbolicExecution(asmFile1, tc_path=self.cexDumpPath4)
        self.assertTrue(os.path.isfile(self.cexDumpPath4))
        with open(self.cexDumpPath4, 'r') as f:
            result = json.load(f)
            self.assertEqual(len(result), 6)
            for cex in result:
                # data section 0x50000
                globals = list(filter(lambda k: k.find("500") != -1, cex.keys())) 
                self.assertGreater(len(globals), 1)

    def test_global_cex2(self):
        asmFile1 = f"{self.globalDir}/global3.s"
        self.engine.setCasePerPath(2)
        self.engine.symbolicExecution(asmFile1, tc_path=self.cexDumpPath4)
        self.assertTrue(os.path.isfile(self.cexDumpPath4))
        with open(self.cexDumpPath4, 'r') as f:
            result = json.load(f)
            self.assertEqual(len(result), 6)
            for cex in result:
                # data section 0x50000
                globals = list(filter(lambda k: k.find("500") != -1, cex.keys())) 
                self.assertGreater(len(globals), 1)

if __name__ == "__main__":
    unittest.main()
    # suite = unittest.TestSuite()
    # suite.addTest(TestCexDump('test_global_cex1'))
    # # suite.addTest(TestCexDump('test_singleFile2'))
    # unittest.TextTestRunner().run(suite)
