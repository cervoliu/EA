import os
import unittest

if __name__ == "__main__":
    cwd = os.getcwd()
    suite = unittest.TestSuite()
    disCoverPath = f"{cwd}/src/testers/symbolic_engine"
    disCover = unittest.defaultTestLoader.discover(disCoverPath,
                                                   pattern="test*.py")
    for s in disCover:
        for case in s:
            print(f"Discovered case {case}")
            suite.addTests(case)
    unittest.TextTestRunner().run(suite)
