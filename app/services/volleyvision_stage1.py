from pathlib import Path
import shutil
from app.services.volleyvision_adapter import run_in_volleyvision

BASE_DIR = Path(__file__).resolve().parents[2]
VV_STAGE1 = BASE_DIR / "external" / "VolleyVision" / "Stage I - Volleyball"

def run_stage1_detect(
    input_path: str,
    output_path: str,
    input_type: str = "video",
    model: str = "yolov7",
    marker: str = "circle",
    color: str = "yellow",
) -> dict:
    
    input_path = str(Path(input_path).resolve())
    output_path = str(Path(output_path).resolve())
    Path(output_path).parent.mkdir(parents=True, exist_ok=True)
    
    cmd = [
        "python",
        str(VV_STAGE1 / "detect.py"),
        "--input_path", input_path,
        "--output_path", output_path,
        "--input_type", input_type,
        "--model", model,
        "--marker", marker,
        "--color", color,
    ]
    return run_in_volleyvision(cmd)

def run_stage1_track(
    input_video_path: str,
    output_video_path: str,
    model: str = "yolov7",
    marker: str = "circle",
    color: str = "yellow",
) -> dict:

    input_file = Path(input_video_path).resolve()
    output_video_path = str(Path(output_video_path).resolve())

    Path(output_video_path).parent.mkdir(parents=True, exist_ok=True)

    # ⭐ 複製影片到 Stage1 資料夾（VolleyVision 要求）
    target_input = VV_STAGE1 / input_file.name
    shutil.copy(input_file, target_input)

    print("Stage1 使用影片:", target_input)

    cmd = [
        "python",
        str(VV_STAGE1 / "volley_track.py"),
        "--input_video_path", input_file.name,
        "--output_video_path", output_video_path,
        "--model", model,
        "--marker", marker,
        "--color", color,
    ]
    
    result = run_in_volleyvision(cmd)

    print("===== Stage1 result =====")
    print(result)

    return result


#for pipeline
def run_stage1(
    input_path: str,
    output_path: str,
    model: str = "yolov7",
    marker: str = "circle",
    color: str = "yellow",
) -> dict:

    return run_stage1_track(
        input_video_path=input_path,
        output_video_path=output_path,
        model=model,
        marker=marker,
        color=color,
    )