import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/bulk_model.dart';


class CartManager {
  static final CartManager _instance = CartManager._internal();

  factory CartManager() => _instance;

  CartManager._internal();

  final List<BulkModel> _cartItems = [];
  final Map<BulkModel, int> _itemQuantities = {};

  List<BulkModel> get cartItems => _cartItems;

  Map<BulkModel, int> get itemQuantities => _itemQuantities;

  void addItem(BulkModel product) {
    if (!_cartItems.contains(product)) {
      _cartItems.add(product);
      _itemQuantities[product] = 1; // Default quantity is 1 when added
      saveCartToLocalStorage(); // Save changes
    } else {
      print('Item already in the cart');
    }
  }

  void removeItem(BulkModel product) {
    _cartItems.remove(product);
    _itemQuantities.remove(product);
    saveCartToLocalStorage();
  }

  void updateQuantity(BulkModel product, int quantity) {
    if (_cartItems.contains(product)) {
      _itemQuantities[product] = quantity;
      saveCartToLocalStorage();
    }
  }

  int getQuantity(BulkModel product) {
    return _itemQuantities[product] ?? 1;
  }




  Future<void> saveCartToLocalStorage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    // Save cart items and quantities together
    List<Map<String, dynamic>> cartData = _cartItems.map((product) {
      return {
        'product': product.toJson("1"),
        'quantity': _itemQuantities[product] ?? 1,
      };
    }).toList();

    prefs.setString('cart_data', jsonEncode(cartData));
  }



  Future<void> loadCartFromLocalStorage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? cartDataJson = prefs.getString('cart_data');
    if (cartDataJson != null) {
      List<dynamic> cartData = jsonDecode(cartDataJson);

      _cartItems.clear();
      _itemQuantities.clear();

      for (var item in cartData) {
        BulkModel product =
        // BulkModel().fromJson(item['product']);
        BulkModel.fromJson(item['product']);
        int quantity = item['quantity'];
        _cartItems.add(product);
        _itemQuantities[product] = quantity;
      }
    }
  }

  Future<void> clearCart() async {
    // Clear data in memory
    _cartItems.clear();
    _itemQuantities.clear();

    // Clear data in local storage
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('cart_items');
    await prefs.remove('item_quantities');
  }

  Future<bool> isEmailUnique(String email) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? emails = prefs.getStringList('registered_emails') ?? [];
    return !emails.contains(email);
  }

  Future<void> registerEmail(String email) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? emails = prefs.getStringList('registered_emails') ?? [];
    emails.add(email); // Add new email
    await prefs.setStringList('registered_emails', emails);
  }


}



