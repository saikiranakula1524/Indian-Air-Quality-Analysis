# The reproducible generation logic is packaged in build_air.py in the project archive.
# Execute: python build_air.py (requires pandas, numpy, openpyxl).
from pathlib import Path
import runpy
runpy.run_path(str(Path(__file__).with_name('build_air.py')),run_name='__main__')
