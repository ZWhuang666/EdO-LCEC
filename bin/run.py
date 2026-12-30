import sys
from pathlib import Path

ROOT_DIR = Path(__file__).resolve().parent

sys.path.insert(0, str(ROOT_DIR))

from lc_match.LcMatch_CApi import LcMatchCApi

if __name__ == "__main__":
    LcMatchCApi()

    
