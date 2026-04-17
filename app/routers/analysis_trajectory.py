from fastapi import APIRouter, UploadFile, File
from fastapi.responses import JSONResponse
from pathlib import Path
import shutil
import uuid

from app.services.volleyvision_stage1 import run_stage1_detect

router = APIRouter()

# 📁 基本路徑
BASE_DIR = Path(__file__).resolve().parents[2]
UPLOAD_DIR = BASE_DIR / "videos"
OUTPUT_DIR = BASE_DIR / "test_output"

UPLOAD_DIR.mkdir(parents=True, exist_ok=True)
OUTPUT_DIR.mkdir(parents=True, exist_ok=True)


@router.post("/setter_trajectory")
async def setter_trajectory(file: UploadFile = File(...)):

    try:
        # ✅ 1. 建立唯一檔名
        run_id = str(uuid.uuid4())

        input_path = UPLOAD_DIR / f"{run_id}_{file.filename}"
        output_path = OUTPUT_DIR / f"{run_id}_trajectory.mp4"

        # ✅ 2. 儲存上傳影片
        with open(input_path, "wb") as buffer:
            shutil.copyfileobj(file.file, buffer)

        print(f"上傳影片存到: {input_path}")

        # ✅ 3. 呼叫你的 Stage1
        result = run_stage1_detect(
            input_path=str(input_path),
            output_path=str(output_path),
            input_type="video",
            model="yolov7",
            marker="circle",
            color="yellow"
        )

        print("Stage1 result:", result)

        if not result["ok"]:
            return JSONResponse(status_code=500, content=result)

        # ✅ 4. 回傳影片 URL
        video_url = f"http://127.0.0.1:8000/static/{output_path.name}"

        if not output_path.exists():
            return JSONResponse(
                status_code=500,
                content={"error": "影片未成功生成"}
            )

        return {
            "status": "success",
            "video_url": video_url
        }

    except Exception as e:
        return JSONResponse(status_code=500, content={"error": str(e)})