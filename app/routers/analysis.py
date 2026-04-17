print("🔥 analysis loaded")


from fastapi import APIRouter
from pydantic import BaseModel
from app.services.full_pipeline import run_full_pipeline


router = APIRouter()


class FullPipelineRequest(BaseModel):
    input_path: str
    model: str = "yolov7"
    marker: str = "circle"
    color: str = "yellow"


@router.post("/full_pipeline")
def full_pipeline(req: FullPipelineRequest):
    return run_full_pipeline(
        input_path=req.input_path,
        model=req.model,
        marker=req.marker,
        color=req.color,
    )
    
@router.get("/test_connection")
def test_api():
    return {"message": "太棒了！前端成功連上後端 API 啦！(灑花)"}