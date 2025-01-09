import os
import unittest
import filecmp
import logging
from multiprocessing import Process, Queue
from triton import *
from checkAArch64_SE_WIP import symbolic_engine

def run_equivalence_check(engine, asmFile1, asmFile2, queue):
    """Wrapper to run the equivalence check and send the result via a queue."""
    try:
        equivalence, _ = engine.check2AsmEquivalence(asmFile1, asmFile2)
        queue.put((True, equivalence))  # Successfully completed
    except Exception as e:
        queue.put((False, str(e)))  # Encountered an error


class testNewlib(unittest.TestCase):

    """Testing Newlib."""

    def setUp(self):
        self.engine = symbolic_engine(bound=4, solveMethod=symbolic_engine.SOLVEMETHOD.MERGE_REG)
        self.newlibDir = "/home/cervol/EA/data/newlib"
        
        # logger
        self.logger = logging.getLogger(__name__)
        self.logger.setLevel(logging.DEBUG)
        logFile = "/home/cervol/EA/src/testers/symbolic_engine/testNewlib.log"
        self.logger.addHandler(logging.FileHandler(filename=logFile, mode='w'))
        
        formatter = logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
        for handler in self.logger.handlers:
            handler.setFormatter(formatter)
        
        # Timeout duration in seconds
        self.timeout_seconds = 10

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
        timeout_files = []

        for filename in common:
            asmFile1 = os.path.join(dir_o1, filename)
            asmFile2 = os.path.join(dir_o2, filename)
            if filecmp.cmp(asmFile1, asmFile2, shallow=False):
                # files identical, trivially equivalent, skip
                identical_files.append(filename)
                continue

            self.logger.info(f"Testing {filename}...")

            # Use multiprocessing to implement timeout
            queue = Queue()
            process = Process(target=run_equivalence_check, args=(self.engine, asmFile1, asmFile2, queue))
            process.start()
            process.join(timeout=self.timeout_seconds)  # Wait for process to complete or timeout

            if process.is_alive():
                # Timeout occurred
                self.logger.warning(f"Timeout occurred for {filename}.")
                process.terminate()
                process.join()
                timeout_files.append(filename)
            else:
                # Process completed, retrieve results
                success, result = queue.get()
                if success:
                    equivalence = result
                    if equivalence:
                        equiv_files.append(filename)
                    else:
                        inequiv_files.append(filename)
                        self.logger.info(f"Find inequivalence in {filename}.")
                else:
                    self.logger.error(f"Error testing {filename}, error message: {result}")
                    error_files.append(filename)

        print("Testing completed.")
        print(f"Number of identical files: {len(identical_files)}")
        print(f"Number of equivalent files: {len(equiv_files)}")
        print(f"Number of inequivalent files: {len(inequiv_files)}")
        print(f"Number of error files: {len(error_files)}")
        print(f"Number of timeout files: {len(timeout_files)}")

if __name__ == "__main__":
    unittest.main()