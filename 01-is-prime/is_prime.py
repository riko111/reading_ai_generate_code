def is_prime(n: int) -> bool:
    if n < 2:
        return False
    if n < 4:          # 2, 3
        return True
    if n % 2 == 0 or n % 3 == 0:
        return False
    i = 5
    while i * i <= n:  # 6k±1 の形だけ調べる
        if n % i == 0 or n % (i + 2) == 0:
            return False
        i += 6
    return True

# 検証用のテストケース
test_cases = {
    0: False,
    1: False,
    2: True,
    3: True,
    4: False,
    5: True,
    9: False,
    25: False,
    29: True,
    49: False
}

for n, expected in test_cases.items():
    result = is_prime(n)
    assert result == expected, f"Failed for n={n}: expected {expected}, got {result}"

print("すべてのテストケースをクリアしました！")