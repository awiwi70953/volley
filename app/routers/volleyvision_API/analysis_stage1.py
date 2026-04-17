from pydantic import BaseModel
from app.services.volleyvision_stage1 import run_stage1_detect, run_stage1_track  #有人呼叫API時要執行stage I

from fastapi import APIRouter, UploadFile, File, HTTPException
from pathlib import Path
import uuid
import shutil

from app.services.yolo_service import run_detection_on_image

router = APIRouter()

FRAME_DIR = Path("videos") / "frames"
FRAME_DIR.mkdir(parents=True, exist_ok=True)

@router.post("/detect-image")
async def detect_image(file: UploadFile = File(...)):
    if not file.filename.lower().endswith((".jpg", ".jpeg", ".png")):
        raise HTTPException(status_code=400, detail="只接受圖片檔（jpg/jpeg/png）")

    ext = Path(file.filename).suffix
    new_name = f"{uuid.uuid4().hex}{ext}"
    save_path = FRAME_DIR / new_name

    with save_path.open("wb") as buffer:
        shutil.copyfileobj(file.file, buffer)

    return run_detection_on_image(str(save_path))


#API格式
class Stage1DetectRequest(BaseModel):
    input_path: str
    output_path: str
    input_type: str = "video"
    model: str = "yolov7"
    marker: str = "circle"
    color: str = "yellow"

class Stage1TrackRequest(BaseModel):
    input_video_path: str
    output_video_path: str
    model: str = "roboflow"
    marker: str = "circle"
    color: str = "yellow"


#建立API router
@router.post("/volleyvision/stage1/detect")
def volleyvision_stage1_detect(req: Stage1DetectRequest):
    return run_stage1_detect(
        input_path=req.input_path,
        output_path=req.output_path,
        input_type=req.input_type,
        model=req.model,
        marker=req.marker,
        color=req.color,
    )

@router.post("/volleyvision/stage1/track")
def volleyvision_stage1_track(req: Stage1TrackRequest):
    return run_stage1_track(
        input_video_path=req.input_video_path,
        output_video_path=req.output_video_path,
        model=req.model,
        marker=req.marker,
        color=req.color,
    )