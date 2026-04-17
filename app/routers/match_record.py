from fastapi import APIRouter
from pydantic import BaseModel
from typing import List, Optional
from uuid import uuid4

# ✅ 這行非常重要（你現在錯很可能在這）
router = APIRouter()


# ===== Request Models =====
class StartMatchRequest(BaseModel):
    opponent_name: str
    team_players: List[str]
    selected_starters: List[str]
    selected_libero: Optional[str] = None


class RallyRecordRequest(BaseModel):
    match_id: str
    set_number: int
    rally_number: int
    scorer: str
    skill_type: str
    player_name: Optional[str] = None
    notes: Optional[str] = None


class EndMatchRequest(BaseModel):
    match_id: str


# ===== APIs =====
@router.post("/start")
def start_match(req: StartMatchRequest):
    match_id = str(uuid4())

    return {
        "match_id": match_id,
        "status": "success",
        "message": "比賽已建立"
    }


@router.post("/rally")
def record_rally(req: RallyRecordRequest):
    return {
        "status": "success",
        "message": f"已記錄第 {req.set_number} 局第 {req.rally_number} 球"
    }


@router.post("/end")
def end_match(req: EndMatchRequest):
    return {
        "status": "success",
        "message": f"比賽 {req.match_id} 已結束"
    }