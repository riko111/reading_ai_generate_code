def average(scores):
    """点数のリストから平均を返す。空のリストなら None を返す。"""
    if not scores:
        return None
    return sum(scores) / len(scores)

def format_average(scores):
    """平均点をフォーマットして返す。空のリストなら「受験者なし」を返す。"""
    result = average(scores)
    if result is None:
        return "受験者なし"
    return f"平均点：{result:.1f}点"

assert format_average([]) == "受験者なし"
assert format_average([0, 0, 0]) == "平均点：0.0点"
assert format_average([60, 80, 100]) == "平均点：80.0点"