from pydantic import BaseModel, Field


class FullPipelineRequest(BaseModel):
    input_path: str = Field(..., description="輸入影片路徑")
    model: str = Field(default="roboflow", description="Stage1 使用模型")
    marker: str = Field(default="circle", description="Stage1 標記樣式")
    color: str = Field(default="yellow", description="Stage1 標記顏色")


class FullPipelineResponse(BaseModel):
    success: bool
    message: str
    run_id: str
    input_path: str

    stage1_output: str | None = None
    players_output: str | None = None
    actions_output: str | None = None
    actions_csv: str | None = None

    stdout_logs: dict = {}