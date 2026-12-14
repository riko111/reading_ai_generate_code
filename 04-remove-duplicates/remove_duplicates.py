# 最初にClaudeが書いたコード
def remove_duplicates(items):
    """リストから重複を削除する(最初に出てきた順番を保つ)"""
    return list(dict.fromkeys(items))


# 使用例
print(remove_duplicates([3, 1, 2, 3, 1, 4]))  # [3, 1, 2, 4]
print(remove_duplicates(["a", "b", "a", "c"]))  # ['a', 'b', 'c']

# 指示を出し直してClaudeに書き直してもらったコード
import unicodedata


def remove_duplicates(strings):
    """
    文字列のリストから重複を削除する。

    - 大文字・小文字の違いは無視
    - 前後の空白は無視
    - 全角英字と半角英字は同じものとして扱う
    - 重複していたら、最初に出てきた元の文字列を残す
    - 元の順番を保つ
    """
    seen = set()
    result = []
    for s in strings:
        key = _normalize(s)
        if key not in seen:
            seen.add(key)
            result.append(s)  # 正規化前の元の文字列を残す
    return result


def _normalize(s):
    # NFKC: 全角英数字 → 半角(全角スペースも半角スペースになる)
    # strip: 前後の空白を除去
    # casefold: 大文字小文字を無視(lower() より厳密)
    return unicodedata.normalize("NFKC", s).strip().casefold()


# 使用例
data = ["Apple", " apple ", "ＡＰＰＬＥ", "Banana", "banana", "　Ｂａｎａｎａ　", "Cherry"]
print(remove_duplicates(data))  # ['Apple', 'Banana', 'Cherry']

print(remove_duplicates([]))    # []

# 最後に書いてみたコード
def remove_duplicates_keep_last(strings):
    result = remove_duplicates(reversed(strings))
    return list(reversed(result))


words = ["Apple", "Banana", " apple "]

print(remove_duplicates(words))            # ['Apple', 'Banana']
print(remove_duplicates_keep_last(words))  # ['Banana', ' apple ']