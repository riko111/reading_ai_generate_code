fun main() {
    val cart = ShoppingCart()
    cart.add(Item("りんご", 100))

    val snapshot = cart.items
    cart.add(Item("みかん", 80))
    println(snapshot)
}
