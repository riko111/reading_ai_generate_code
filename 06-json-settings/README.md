# 設定ファイルが壊れているのに、なぜ普通に動く？

タイピングアプリの制限時間をJSONから読み込む部分だけを取り出したサンプルです。Pythonの標準ライブラリで実行できます。

- `settings_1.py` は `except: pass` で例外を握りつぶす比較用コードです。
- `settings_2.py` はファイルがないときに既定値を使い、JSONの構文エラーがあるときは標準エラー出力で場所を知らせてから既定値で続けます。

このフォルダで実行してください。`settings_missing.json` は存在しないファイル名です。

```sh
python settings_1.py settings_valid.json
python settings_1.py settings_missing.json
python settings_1.py settings_invalid.json

python settings_2.py settings_valid.json
python settings_2.py settings_missing.json
python settings_2.py settings_invalid.json
```

| 入力 | `settings_1.py` | `settings_2.py` |
| --- | --- | --- |
| 正常なJSON | 60秒 | 60秒 |
| ファイルなし | 30秒 | 30秒 |
| 末尾にカンマがあるJSON | 30秒 | 構文エラーを表示して30秒 |

この練習では、正常な設定に `time_limit` が入っている前提です。設定項目の検証は題材の範囲外です。
