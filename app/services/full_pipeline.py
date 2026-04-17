print("🔥 USING CORRECT FULL_PIPELINE FILE")

from datetime import datetime
from pathlib import Path
from uuid import uuid4
import traceback

from fastapi import HTTPException

from app.services.volleyvision_stage1 import run_stage1_track
from app.services.volleyvision_stage2 import (
    run_stage2_players,
    run_stage2_actions
)

OUTPUT_ROOT = Path("test_output")


def generate_run_id() -> str:
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    short_uuid = uuid4().hex[:8]
    return f"{timestamp}_{short_uuid}"


def run_full_pipeline(
    input_path: str,
    model: str = "yolov7",
    marker: str = "circle",
    color: str = "yellow",
) -> dict:

    input_file = Path(input_path)

    if not input_file.exists():
        raise HTTPException(status_code=400, detail=f"找不到影片：{input_path}")

    # 建立 run_id 資料夾
    run_id = generate_run_id()
    run_dir = OUTPUT_ROOT / run_id

    stage1_dir = run_dir / "stage1"
    players_dir = run_dir / "players"
    actions_dir = run_dir / "actions"

    stage1_dir.mkdir(parents=True, exist_ok=True)
    players_dir.mkdir(parents=True, exist_ok=True)
    actions_dir.mkdir(parents=True, exist_ok=True)

    # 輸出檔名
    stage1_output = stage1_dir / f"{input_file.stem}_stage1.mp4"
    players_output = players_dir / f"{input_file.stem}_players.mp4"
    actions_output = actions_dir / f"{input_file.stem}_actions.mp4"

    try:
        # ====================
        # Stage1
        # ====================
        stage1_result = run_stage1_track(
            input_video_path=str(input_file),
            output_video_path=str(stage1_output),
            model=model,
            marker=marker,
            color=color,
            )

        # ====================
        # Stage2 Players
        # ====================
        players_result = run_stage2_players(
            input_path=str(input_file),
            output_path=str(players_output),
        )

        # ====================
        # Stage2 Actions
        # ====================
        actions_result = run_stage2_actions(
            input_path=str(input_file),
            output_path=str(actions_output),
        )

        return {
            "success": True,
            "run_id": run_id,
            "stage1_output": str(stage1_output),
            "players_output": str(players_output),
            "actions_output": str(actions_output),
        }

    except Exception as e:
        traceback.print_exc()
        raise HTTPException(status_code=500, detail=str(e))