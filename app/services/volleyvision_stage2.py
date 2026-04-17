import subprocess
import sys
import shutil
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parents[2]
STAGE2_DIR = BASE_DIR / "external" / "VolleyVision" / "Stage II - Players & Actions"


def run_stage2_players(input_path, output_path):
    
    input_path = str(Path(input_path).resolve())
    output_path = str(Path(output_path).resolve())
    
    input_file = Path(input_path)
    target_input = STAGE2_DIR / input_file.name
    shutil.copy(input_file, target_input)
    print("Stage2 Players 使用影片:", target_input)
    
    cmd = [
        sys.executable,
        "main.py",
        "--model", "players/yV8_medium/weights/best.pt",
        "--input_path", input_file.name,

    ]

    result = subprocess.run(
        cmd,
        cwd=STAGE2_DIR,
        capture_output=True,
        text=True
    )

    if result.returncode != 0:
        print(result.stdout)
        print(result.stderr)
        raise Exception("Stage II Players failed")
    video_files = list(STAGE2_DIR.rglob("*.mp4"))

    if not video_files:
        raise Exception("No output video found")
    latest_video = max(video_files, key=lambda x: x.stat().st_mtime)
    print("Players output:", latest_video)
    shutil.move(str(latest_video), output_path)
    
    return output_path


def run_stage2_actions(input_path, output_path):
    
    input_file = Path(input_path)
    target_input = STAGE2_DIR / input_file.name
    shutil.copy(input_file, target_input)
    print("Stage2 Players 使用影片:", target_input)
    
    cmd = [
        sys.executable,
        "main.py",
        "--model", "actions/yV8_medium/weights/best.pt",
        "--input_path", input_file.name,
        "--output_path", output_path,
        "--show_labels"
    ]

    result = subprocess.run(
        cmd,
        cwd=STAGE2_DIR,
        capture_output=True,
        text=True
    )

    if result.returncode != 0:
        print(result.stdout)
        print(result.stderr)
        raise Exception("Stage II Actions failed")

    video_files = list(STAGE2_DIR.rglob("*.mp4"))
    print("所有影片:")
    for v in video_files:
        print(v, v.stat().st_mtime)
    

    if not video_files:
        raise Exception("No output video found")
    latest_video = max(video_files, key=lambda x: x.stat().st_mtime)
    print("Actions output:", latest_video)
    shutil.move(str(latest_video), output_path)

    return output_path