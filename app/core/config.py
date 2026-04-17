from pathlib import Path

BASE_DIR = Path(__file__).resolve().parents[2]

EXTERNAL_DIR = BASE_DIR / "external" / "VolleyVision"
STAGE1_DIR = EXTERNAL_DIR / "Stage I - Volleyball"
STAGE2_DIR = EXTERNAL_DIR / "Stage II - Players & Actions"

OUTPUT_ROOT = BASE_DIR / "output_video" / "full_pipeline"
OUTPUT_ROOT.mkdir(parents=True, exist_ok=True)