# AIが書いたコードを読む練習

ZennとQiitaで公開している「AIが書いたコードを読む練習」のサンプルコード置き場です。AIが返したコードを読んで、どんな入力を試せば挙動や仕様を確かめられるかを考える、プログラミング初学者向けの連載です。

記事を読みながら、実行する前に結果を予想してみてください。たとえば、素数判定に平方数を渡したり、重複削除で大文字と小文字の違う文字列を並べたりすると、コードがどんな条件で動いているかが見えてきます。

## 記事とサンプルコード

| 回 | 公開記事 | サンプルコードの掲載状況 | フォルダ |
| --- | --- | --- | --- |
| 1 | [素数判定の「正しさ」をどう確かめる？](https://zenn.dev/riko111/articles/97003febb578e9) | 掲載済み：[is_prime.py](./01-is-prime/is_prime.py) | [`01-is-prime/`](./01-is-prime/) |
| 2 | [平均を求める関数が`None`を返すのはなぜ？](https://zenn.dev/riko111/articles/5ec7158ba72dba) | 掲載済み：[average.py](./02-average/average.py) | [`02-average/`](./02-average/) |
| 3 | [「受注0件」って何？](https://zenn.dev/riko111/articles/f22a332f3655a7) | 掲載済み：[DB初期化](./03-zero-orders/3rd_db_init.sql)、[集計SQL](./03-zero-orders/order_0_count.sql) | [`03-zero-orders/`](./03-zero-orders/) |
| 4 | [重複を削除する関数は、どちらの値を残す？](https://zenn.dev/riko111/articles/3a3185e066e1cc) | 掲載済み：[remove_duplicates.py](./04-remove-duplicates/remove_duplicates.py) | [`04-remove-duplicates/`](./04-remove-duplicates/) |
| 5 | [AIが書いたコードを読む練習5：C++の `i-- > 0`、最後の `i` はどうなる？](https://zenn.dev/riko111/articles/5a1e93287bdbee) | 掲載済み：[reverse_1.cpp](./05-reverse/reverse_1.cpp)、[reverse_2.cpp](./05-reverse/reverse_2.cpp) | [`05-reverse/`](./05-reverse/) |
| 6 | [AIが書いたコードを読む練習6：設定ファイルが壊れているのに、なぜ普通に動く？](https://zenn.dev/riko111/articles/bc59b9bd304ad9) | 掲載済み：[settings_1.py](./06-json-settings/settings_1.py)、[settings_2.py](./06-json-settings/settings_2.py) | [`06-json-settings/`](./06-json-settings/) |
| 7 | Listで返すだけでは守れない理由（Kotlin） | 掲載済み：[カート実装1](./07-kotlin-list-copy/ShoppingCart_1.kt)、[カート実装2](./07-kotlin-list-copy/ShoppingCart_2.kt)、[実行例](./07-kotlin-list-copy/ShoppingCartDemo.kt)、[浅いコピー](./07-kotlin-list-copy/ShallowCopyDemo.kt) | [`07-kotlin-list-copy/`](./07-kotlin-list-copy/) |
| 番外編 | [2019年の私とClaudeが、同じFORTRANを移植したら](https://qiita.com/riko111/items/2875c8cc81c599024854) | 別リポジトリに掲載：[Numerical_calculation](https://github.com/riko111/Numerical_calculation) | このリポジトリには配置しません |

## サンプルコードの置き方

本編は記事の番号ごとに1フォルダにまとめます。記事内で見比べる複数の版や、実行に必要なサンプルデータは、同じ記事のフォルダにまとめます。
