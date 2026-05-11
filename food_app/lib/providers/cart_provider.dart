import 'package:flutter/material.dart';
import '../models/food_model.dart';

class CartItem {
  final int id;
  final String name;
  final double price;
  final int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
  });
}

class CartProvider with ChangeNotifier {
  Map<int, CartItem> _items = {};

  Map<int, CartItem> get items => _items;

  int get itemCount => _items.length;

  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.price * cartItem.quantity;
    });
    return total;
  }

  // Thêm món ăn vào giỏ (Dùng cho nút ADD ở FoodListScreen)
  void addToCart(FoodModel food) {
    _addItemLogic(food.id, food.name, food.price);
  }

  // Tăng số lượng món ăn theo ID (Dùng cho nút + ở CartScreen)
  void addToCartById(int foodId) {
    if (_items.containsKey(foodId)) {
      _addItemLogic(foodId, _items[foodId]!.name, _items[foodId]!.price);
    }
  }

  // Logic dùng chung cho việc thêm/tăng số lượng
  void _addItemLogic(int id, String name, double price) {
    if (_items.containsKey(id)) {
      _items.update(
        id,
        (existingItem) => CartItem(
          id: existingItem.id,
          name: existingItem.name,
          price: existingItem.price,
          quantity: existingItem.quantity + 1,
        ),
      );
    } else {
      _items.putIfAbsent(
        id,
        () => CartItem(id: id, name: name, price: price, quantity: 1),
      );
    }
    notifyListeners();
  }

  // Giảm số lượng món ăn (Dùng cho nút - ở CartScreen)
  void removeSingleItem(int foodId) {
    if (!_items.containsKey(foodId)) return;

    if (_items[foodId]!.quantity > 1) {
      _items.update(
        foodId,
        (existingItem) => CartItem(
          id: existingItem.id,
          name: existingItem.name,
          price: existingItem.price,
          quantity: existingItem.quantity - 1,
        ),
      );
    } else {
      _items.remove(foodId);
    }
    notifyListeners();
  }

  void removeItem(int foodId) {
    _items.remove(foodId);
    notifyListeners();
  }

  void clear() {
    _items = {};
    notifyListeners();
  }
}