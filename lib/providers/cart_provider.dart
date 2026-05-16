import 'package:flutter/material.dart';
import 'package:demo_caffe/config/caffe_config.dart';

class CartItem {
  final MenuItem menuItem;
  int quantity;

  CartItem({required this.menuItem, this.quantity = 1});

  double get totalPrice => menuItem.price * quantity;
}

class CartProvider extends ChangeNotifier {
  final Map<int, CartItem> _items = {};

  Map<int, CartItem> get items => {..._items};

  List<CartItem> get cartItems => _items.values.toList();

  int get itemCount => _items.length;

  int get totalQuantity =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalAmount =>
      _items.values.fold(0.0, (sum, item) => sum + item.totalPrice);

  void addItem(MenuItem menuItem, {int quantity = 1}) {
    if (_items.containsKey(menuItem.id)) {
      _items[menuItem.id]!.quantity += quantity;
    } else {
      _items[menuItem.id] = CartItem(menuItem: menuItem, quantity: quantity);
    }
    notifyListeners();
  }

  void removeItem(int menuItemId) {
    _items.remove(menuItemId);
    notifyListeners();
  }

  void increaseQuantity(int menuItemId) {
    if (_items.containsKey(menuItemId)) {
      _items[menuItemId]!.quantity++;
      notifyListeners();
    }
  }

  void decreaseQuantity(int menuItemId) {
    if (_items.containsKey(menuItemId)) {
      if (_items[menuItemId]!.quantity > 1) {
        _items[menuItemId]!.quantity--;
      } else {
        _items.remove(menuItemId);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  bool isInCart(int menuItemId) => _items.containsKey(menuItemId);

  int getQuantity(int menuItemId) => _items[menuItemId]?.quantity ?? 0;
}
