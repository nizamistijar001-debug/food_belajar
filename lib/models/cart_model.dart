class CartModel {
  final String name;
  final int menuId;
  int quantity; // Pastikan ini adalah int dan bukan final
  final int harga; // Pastikan harga ada di sini

  CartModel({
    required this.name,
    required this.menuId,
    required this.quantity,
    required this.harga,
  });
}
