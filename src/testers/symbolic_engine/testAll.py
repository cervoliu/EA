import unittest

if __name__ == "__main__":
    suite = unittest.TestSuite()
    disCoverPath = "/home/arm64/Desktop/EA/src/testers/symbolic_engine"
    disCover = unittest.defaultTestLoader.discover(disCoverPath,
                                                   pattern="test*.py")
    for s in disCover:
        for case in s:
            print(f"Discovered case {case}")
            suite.addTests(case)
    unittest.TextTestRunner().run(suite)
