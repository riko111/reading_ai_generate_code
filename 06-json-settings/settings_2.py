import json
import sys
from pathlib import Path

DEFAULT_TIME_LIMIT = 30


def load_time_limit(path):
    try:
        with path.open(encoding="utf-8") as file:
            settings = json.load(file)
    except FileNotFoundError:
        return DEFAULT_TIME_LIMIT
    except json.JSONDecodeError as error:
        print(
            f"{path}: JSONの構文エラー（{error.lineno}行目、{error.colno}列目）。"
            f"既定値の{DEFAULT_TIME_LIMIT}秒で続けます。",
            file=sys.stderr,
        )
        return DEFAULT_TIME_LIMIT

    return settings["time_limit"]


if __name__ == "__main__":
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("settings.json")
    print(f"制限時間: {load_time_limit(path)}秒")
