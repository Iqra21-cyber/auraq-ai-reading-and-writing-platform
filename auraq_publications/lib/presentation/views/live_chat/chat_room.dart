import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../model/bulk_model.dart';
import '../book_store/book_detail.dart';
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<BulkModel> cartItems = [];
  Map<String, int> quantities = {};
  List<BulkModel> filteredItems = [];
  String searchQuery = "";

  @override
  void initState() {
    super.initState();

  }


  Future<void> loadCartItems () async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? cartList = prefs.getStringList('cart') ?? [];
    String? loadQuantitiesJson = prefs.getString('quantity');
    setState(() {
      cartItems = cartList.map((item) => BulkModel.fromJson(jsonDecode(item))).toList();
      quantities = loadQuantitiesJson != null ? Map<String, int>.from(jsonDecode(loadQuantitiesJson)) : {};
      for (var item in cartItems) {
        quantities.putIfAbsent(item.bookName!, () => 1);
      }
      filteredItems = List.from(cartItems);
    });
  }

  Future<void> updateCart () async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> updatedItems = cartItems.map((item) => jsonEncode(item)).toList();
    String updatedQuantities = jsonEncode(quantities);
    await prefs.setStringList('cart', updatedItems);
    await prefs.setString('quantities', updatedQuantities);
  }

  Future<void> removeItem (BulkModel product) async {
    setState(() {
      cartItems.remove(product);
      quantities.remove(product.bookName);
      filteredItems.remove(product);
    });
  }

  double getTotalPrice () {
    return cartItems.fold(0, (total, item) {
      return total + (item.grandtotalcost! * (quantities[item.bookName!] ?? 1));
    });
  }

   void filteredCartItem (String query) {
     searchQuery = query ;
     if (query.isEmpty) {
       filteredItems = cartItems;
     }else {
       filteredItems = cartItems.where((item) => item.bookName!.toLowerCase().contains(query.toLowerCase())).toList();
     }
   }

   void searchCartItem (String query) {
    searchQuery = query;
    if (query.isEmpty) {
      filteredItems = cartItems;
    }else {
      filteredItems = cartItems.where((item) => item.bookName!.toLowerCase().contains(query.toLowerCase())).toList();
    }
   }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

    );
  }
}



