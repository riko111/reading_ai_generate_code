data class Item(val name: String, val price: Int)

class ShoppingCart {
    private val _items = mutableListOf<Item>()

    val items: List<Item>
        get() = _items

    fun add(item: Item) {
        _items.add(item)
    }
}