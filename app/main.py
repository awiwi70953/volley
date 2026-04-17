print("🔥 main start")

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.routers import videos
from app.routers.volleyvision_API.analysis_stage1 import router as stage1_router
from app.routers.volleyvision_API.analysis_stage2 import router as stage2_router
from app.routers.volleyvision_API.analysis_stage3 import router as stage3_router
from app.routers.analysis import router as analysis_router
from app.routers.match_record import router as match_record_router
from app.routers.analysis_trajectory import router as trajectory_router
from fastapi.staticfiles import StaticFiles

print("🔥 analysis import success")


app = FastAPI(title="VolleyInsight API")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/health")
def health_check():
    return {"status": "ok", "service": "VolleyInsight"}

app.include_router(videos.router, prefix="/videos", tags=["Videos"])

#核心
app.include_router(stage1_router, prefix="/analysis", tags=["Stage1"])
app.include_router(stage2_router, prefix="/analysis", tags=["Stage2"])
app.include_router(stage3_router, prefix="/analysis", tags=["Stage3"])
app.include_router(analysis_router, prefix="/analysis", tags=["Analysis"])
app.include_router(match_record_router, prefix="/match", tags=["Match Record"])
app.include_router(trajectory_router, prefix="/analysis", tags=["Trajectory"])
app.mount("/static", StaticFiles(directory="test_output"), name="static")

@app.get("/ping")  #測試用
def ping():
    print(">>> FastAPI 收到 /ping")
    return {"message": "pong"}