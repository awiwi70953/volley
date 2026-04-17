import subprocess
import sys
from pathlib import Path
import shutil

BASE_DIR = Path(__file__).resolve().parents[2]
STAGE3_DIR = BASE_DIR / "external" / "VolleyVision" / "Stage III - Court Detection"


def run_stage3_court(input_path, output_path):

    input_path = str(Path(input_path).resolve())
    output_path = str(Path(output_path).resolve())

    Path(output_path).parent.mkdir(parents=True, exist_ok=True)

    cmd = [sys.executable, str(STAGE3_DIR / "main.py"), "--input_path", input_path]

    result = subprocess.run(
        cmd,
        cwd=STAGE3_DIR,
        capture_output=True,
        text=True
    )
    
    print("🔥 Stage3 CMD:", cmd)
    print("🔥 Stage3 CWD:", STAGE3_DIR)
    print("🔥 Stage3 returncode:", result.returncode)

    print("🔥 Stage3 stdout:")
    print(result.stdout)

    print("🔥 Stage3 stderr:")
    print(result.stderr)

    if result.returncode != 0:
        print(result.stdout)
        print(result.stderr)
        raise Exception("Stage III Court Detection failed")

    return output_path