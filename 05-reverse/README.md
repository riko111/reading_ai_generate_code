# C++の `i-- > 0`、最後の `i` はどうなる？

[第5回の記事](https://zenn.dev/riko111/articles/5a1e93287bdbee)のサンプルです。配列の要素を逆順に表示する2つのコードで、同じ出力でもループの最後に何が起こるかを比べます。

- [reverse_1.cpp](./reverse_1.cpp)：条件式の `i-- > 0` で、比較に使ったあとに `i` を減らします。
- [reverse_2.cpp](./reverse_2.cpp)：`i > 0` を確認し、本体に入ってから `--i` します。

どちらも `std::views::reverse` を使う例を含むので、C++20に対応したコンパイラが必要です。このフォルダで、WindowsのPowerShellから `g++` を使う場合は次のように実行します。

```powershell
g++ -std=c++20 .\reverse_1.cpp -o .\reverse_1.exe
.\reverse_1.exe
g++ -std=c++20 .\reverse_2.cpp -o .\reverse_2.exe
.\reverse_2.exe
```

どちらも `vector` の例では `50 40 30 20 10`、C配列の例では `5 4 3 2 1` を表示します。

| 添字を使うループ | 最後の条件判定で起きること |
| --- | --- |
| `reverse_1.cpp` | 比較は偽ですが、減算で `i` が `std::size_t` の最大値に戻ります。本体には入らないので、その値で配列は読みません。 |
| `reverse_2.cpp` | 比較が偽になり、減算せずに終わります。`i` は0のままです。 |
