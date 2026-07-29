import 'package:untitled30/products.dart';

class CartModel {
  final ProductModel _catalog = ProductModel();

  final Map<int, int> _itemQuantities = {};

  List<Products> get items =>
      _itemQuantities.keys.map((id) => _catalog.getById(id)).toList();

  int getQuantity(Products item) {
    return _itemQuantities[item.id] ?? 0;
  }

  int get totalPrice {
    int total = 0;

    for (var item in items) {
      total += item.price * getQuantity(item);
    }

    return total;
  }

  void add(Products item, {int quantity = 1}) {
    if (_itemQuantities.containsKey(item.id)) {
      _itemQuantities[item.id] =
          _itemQuantities[item.id]! + quantity;
    } else {
      _itemQuantities[item.id] = quantity;
    }
  }

  void increaseQuantity(Products item) {
    if (_itemQuantities.containsKey(item.id)) {
      _itemQuantities[item.id] = _itemQuantities[item.id]! + 1;
    }
  }

  void decreaseQuantity(Products item) {
    if (_itemQuantities.containsKey(item.id)) {
      if (_itemQuantities[item.id]! > 1) {
        _itemQuantities[item.id] = _itemQuantities[item.id]! - 1;
      } else {
        _itemQuantities.remove(item.id);
      }
    }
  }

  void remove(Products item) {
    _itemQuantities.remove(item.id);
  }

  bool contains(Products item) {
    return _itemQuantities.containsKey(item.id);
  }
}

