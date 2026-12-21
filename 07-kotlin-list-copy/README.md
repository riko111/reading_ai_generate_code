# Listで返すだけでは守れない理由（Kotlin）

同じ `List<Item>` 型でも、カートの内部リストをそのまま返すか、`toList()` で取得時点の内容を写すかによって、後から商品を追加したときの見え方が変わります。

| ファイル | 役割 |
| --- | --- |
| [`ShoppingCart_1.kt`](ShoppingCart_1.kt) | `toList()` あり。取得済みのリストに後から追加した商品は現れない（第2節）。 |
| [`ShoppingCart_2.kt`](ShoppingCart_2.kt) | `toList()` なし。取得済みの参照からも後から追加した商品が見える（第3節）。 |
| [`ShoppingCartDemo.kt`](ShoppingCartDemo.kt) | 2つのカートに同じ手順を適用する共通の実行例。 |
| [`ShallowCopyDemo.kt`](ShallowCopyDemo.kt) | リストをコピーしても、要素の可変な `tags` は共有されることを示す実行例（第5節）。 |

## 実行方法

JDKとKotlin/JVMのコマンドラインコンパイラ（`kotlinc`）を用意し、このフォルダで実行します。カートの2つの版は同名の型を定義しているので、**1つずつ**共通の実行例と一緒にコンパイルしてください。浅いコピーの例は単体で実行します。

```sh
kotlinc ShoppingCart_1.kt ShoppingCartDemo.kt -include-runtime -d cart-copy.jar
java -jar cart-copy.jar

kotlinc ShoppingCart_2.kt ShoppingCartDemo.kt -include-runtime -d cart-shared.jar
java -jar cart-shared.jar

kotlinc ShallowCopyDemo.kt -include-runtime -d shallow-copy.jar
java -jar shallow-copy.jar
```

上から順に次のように表示されます。

```text
[Item(name=りんご, price=100)]
[Item(name=りんご, price=100), Item(name=みかん, price=80)]
[Item(name=りんご, tags=[果物, 赤い])]
```

`List` は、その参照から変更操作を呼べないことを表します。リスト自体の不変性を保証する型ではありません。`toList()` はカートの内部リストと取得済みリストの構造を切り離しますが、要素そのものは複製しません。[Kotlin公式ドキュメント：Copy](https://kotlinlang.org/docs/constructing-collections.html#copy)
