from pydantic import BaseModel
from fastapi import APIRouter

from app.services.volleyvision_stage3 import run_stage3_court

router = APIRouter()


class Stage3CourtRequest(BaseModel):
    input_path: str
    output_path: str


@router.post("/volleyvision/stage3/court")
def volleyvision_stage3_court(req: Stage3CourtRequest):
    return run_stage3_court(
        input_path=req.input_path,
        output_path=req.output_path
    )