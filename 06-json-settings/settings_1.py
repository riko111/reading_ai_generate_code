import json
import sys
from pathlib import Path

DEFAULT_TIME_LIMIT = 30


def load_time_limit(path):
    time_limit = DEFAULT_TIME_LIMIT
    try:
        with path.open(encoding="utf-8") as file:
            settings = json.load(file)
        time_limit = settings["time_limit"]
    except:
        pass
    return time_limit


if __name__ == "__main__":
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("settings.json")
    print(f"制限時間: {load_time_limit(path)}秒")
