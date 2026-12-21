private data class Item(val name: String, val tags: MutableList<String>)

private class ShoppingCart {
    private val _items = mutableListOf<Item>()

    val items: List<Item>
        get() = _items.toList()

    fun add(item: Item) {
        _items.add(item)
    }
}

fun main() {
    val item = Item("りんご", mutableListOf("果物"))
    val cart = ShoppingCart()
    cart.add(item)

    val snapshot = cart.items
    item.tags.add("赤い")
    println(snapshot)
}
