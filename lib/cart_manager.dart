class CartManager {
  static List<Map<String, dynamic>> items = [];

  static void addToCart(Map<String, dynamic> product) {
    items.add(product);
  }

  static double getTotalPrice() {
    return items.fold(0, (sum, item) => sum + item['price']);
  }
}