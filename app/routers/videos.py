from fastapi import APIRouter, UploadFile, File, HTTPException
from pathlib import Path
import uuid
import shutil

router = APIRouter()

VIDEO_DIR = Path("videos")
VIDEO_DIR.mkdir(exist_ok=True)

@router.post("/upload")
async def upload_video(file: UploadFile = File(...)):
    if not file.filename.lower().endswith((".mp4", ".mov", ".avi", ".mkv")):
        raise HTTPException(status_code=400, detail="只接受影片檔（mp4/mov/avi/mkv）")

    ext = Path(file.filename).suffix
    new_name = f"{uuid.uuid4().hex}{ext}"
    save_path = VIDEO_DIR / new_name

    with save_path.open("wb") as buffer:
        shutil.copyfileobj(file.file, buffer)

    return {"message": "上傳成功", "filename": new_name, "path": str(save_path)}
