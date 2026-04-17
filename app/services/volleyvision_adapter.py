from pathlib import Path
import subprocess

VOLLEYVISION_DIR = Path("external") / "VolleyVision"

def run_in_volleyvision(cmd: list[str]) -> dict:
    if not VOLLEYVISION_DIR.exists():
        return {"ok": False, "error": f"not found: {VOLLEYVISION_DIR.resolve()}"}

    print("===== 執行指令 =====")
    print(cmd)
    print("工作目錄:", VOLLEYVISION_DIR.resolve())

    p = subprocess.run(
        cmd,
        cwd=str(VOLLEYVISION_DIR),
        capture_output=True,
        text=True,
        shell=False,
    )

    print("===== STDOUT =====")
    print(p.stdout)

    print("===== STDERR =====")
    print(p.stderr)

    print("===== RETURN CODE =====")
    print(p.returncode)

    return {
        "ok": p.returncode == 0,
        "returncode": p.returncode,
        "stdout": (p.stdout or "")[-4000:],
        "stderr": (p.stderr or "")[-4000:],
    }