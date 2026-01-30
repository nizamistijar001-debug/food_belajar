import 'package:flutter/material.dart';
import 'package:food/models/cart_model.dart';

class CartProvider with ChangeNotifier {
  List<CartModel> _cart = [];
  List<CartModel> get cart => _cart;

  // Menghitung total item
  int get total {
    return _cart.fold(0, (total, item) => total + item.quantity);
  }

  void addRemove(String name, int menuId, int harga, bool isAdd) {
    if (_cart.where((element) => menuId == element.menuId).isNotEmpty) {
      // sudah mengandung id yang diklik
      var index = _cart.indexWhere((element) => element.menuId == menuId);
      if (isAdd) {
        _cart[index].quantity += 1;
      } else {
        if (_cart[index].quantity > 1) {
          _cart[index].quantity -= 1;
        } else {
          _cart.removeAt(index); // Hapus item jika kuantitas menjadi 0
        }
      }
    } else {
      // belum ada
      _cart.add(
        CartModel(name: name, menuId: menuId, quantity: 1, harga: harga),
      );
    }
    notifyListeners();
  }
}
