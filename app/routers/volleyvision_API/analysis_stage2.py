from pydantic import BaseModel
from fastapi import APIRouter

from app.services.volleyvision_stage2 import (
    run_stage2_players,
    run_stage2_actions
)

router = APIRouter()


#API格式
class Stage2PlayersRequest(BaseModel):
    input_path: str
    output_path: str


class Stage2ActionsRequest(BaseModel):
    input_path: str
    output_path: str


#建立API router
@router.post("/volleyvision/stage2/players")
def volleyvision_stage2_players(req: Stage2PlayersRequest):
    return run_stage2_players(
        input_path=req.input_path,
        output_path=req.output_path
    )


@router.post("/volleyvision/stage2/actions")
def volleyvision_stage2_actions(req: Stage2ActionsRequest):
    return run_stage2_actions(
        input_path=req.input_path,
        output_path=req.output_path
    )