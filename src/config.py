import sys


class Config:
    ROOT_DIR = '/home/q1w2e3r4/EA/EA'  # TODO: replace it with YOUR_GIT_DIR_LOCATION

    def __init__(self):
        self.SRC_DIR = f'{self.ROOT_DIR}/src'
        self.TEST_CASES = f'{self.ROOT_DIR}/data'


config = Config()
