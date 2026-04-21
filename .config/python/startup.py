import math
import os
import random

startup_file = os.environ.get("PYTHONSTARTUP", "<not set>")

print(
    f'Loaded config from "{startup_file}": see https://docs.python.org/3/using/cmdline.html#envvar-PYTHONSTARTUP for more information.'
)