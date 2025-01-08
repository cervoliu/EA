import os
import unittest
import filecmp
from triton import *
from checkAArch64_SE_WIP import symbolic_engine

class testNewlib(unittest.TestCase):

    """Testing Newlib."""

    def setUp(self):
        self.engine = symbolic_engine(bound=4, solveMethod=symbolic_engine.SOLVEMETHOD.MERGE_REG)
        self.newlibDir = "/home/cervol/EA/data/newlib"

    def test_newlib_o1_o2(self):
        dir_o1 = f"{self.newlibDir}/gcc_o1"
        dir_o2 = f"{self.newlibDir}/gcc_o2"
        files_o1 = {f for f in os.listdir(dir_o1) if f.endswith(".s")}
        files_o2 = {f for f in os.listdir(dir_o2) if f.endswith(".s")}
        common = files_o1 & files_o2
        equiv_files = []
        inequiv_files = []
        error_files = []
        identical_files = []
        for filename in common:
            asmFile1 = os.path.join(dir_o1, filename)
            asmFile2 = os.path.join(dir_o2, filename)
            if filecmp.cmp(asmFile1, asmFile2, shallow=False):
                # files identical, trivially equivalent, skip
                identical_files.append(filename)
                continue
            with open(asmFile1, 'r') as f1, open(asmFile2, 'r') as f2:
                if sum(1 for _ in f1) > 100 or sum(1 for _ in f2) > 100:
                    print(f"Skipping {filename} due to line count > 100")
                    continue
            print(f"Testing {filename}...")
            try:
                equivalence, _ = self.engine.check2AsmEquivalence(asmFile1, asmFile2)
            except Exception as e:
                print(f"Error testing {filename}:\n{e}")
                error_files.append(filename)
                continue
            if equivalence:
                equiv_files.append(filename)
            else:
                inequiv_files.append(filename)
        print("Testing completed.")
        print(f"Number of identical files: {len(identical_files)}")
        print(f"Number of equal files: {len(equiv_files)}")
        print(f"Number of inequal files: {len(inequiv_files)}")
        print(f"Number of error files: {len(error_files)}")

if __name__ == "__main__":
    unittest.main()