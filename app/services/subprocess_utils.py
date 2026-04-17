import subprocess
from pathlib import Path


def run_subprocess_command(
    cmd: list[str],
    cwd: Path,
    timeout: int = 1800,
) -> dict:
    result = subprocess.run(
        cmd,
        cwd=str(cwd),
        capture_output=True,
        text=True,
        encoding="utf-8",
        errors="replace",
        timeout=timeout,
        shell=False
    )

    return {
        "returncode": result.returncode,
        "stdout": result.stdout,
        "stderr": result.stderr,
        "cmd": cmd,
        "cwd": str(cwd),
    }