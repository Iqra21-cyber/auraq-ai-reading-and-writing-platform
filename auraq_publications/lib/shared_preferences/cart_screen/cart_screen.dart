import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../model/bulk_model.dart';
import '../../presentation/views/book_store/book_detail.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<BulkModel> cartItems = [];
  Map<String, int> quantities = {};
  List<BulkModel> filteredItems = []; // To hold filtered items for search
  String searchQuery = ""; // To track the search query

  @override
  void initState() {
    super.initState();
    _loadCartItems();
  }

  /// Load cart items and quantities from SharedPreferences
  Future<void> _loadCartItems() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? storedItems = prefs.getStringList('cart') ?? [];
    String? storedQuantitiesJson = prefs.getString('quantities');

    setState(() {
      cartItems = storedItems.map((item) => BulkModel.fromJson(jsonDecode(item))).toList();
      quantities = storedQuantitiesJson != null
          ? Map<String, int>.from(jsonDecode(storedQuantitiesJson))
          : {};

      // Ensure every cart item has a default quantity of 1 if not already set
      for (var item in cartItems) {
        quantities.putIfAbsent(item.bookName!, () => 1);
      }

      // Initially, all items are shown (no filter)
      filteredItems = List.from(cartItems);
    });
  }

  /// Update cart items and quantities in SharedPreferences
  Future<void> _updateCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> updatedItems = cartItems.map((item) => jsonEncode(item.toJson(""))).toList();
    String updatedQuantities = jsonEncode(quantities);
    await prefs.setStringList('cart', updatedItems);
    await prefs.setString('quantities', updatedQuantities);
  }

  /// Remove an item from the cart
  Future<void> _removeItem(BulkModel product) async {
    setState(() {
      cartItems.remove(product);
      quantities.remove(product.bookName);
      filteredItems.remove(product); // Also remove from filtered list
    });
    await _updateCart();
  }
  /// Calculate the total price based on quantities
  double getTotalPrice() {
    return cartItems.fold(0, (total, item) {
      return total + (item.grandtotalcost! * (quantities[item.bookName] ?? 1));
    });
  }


  /// Filter the cart items based on the search query
  void _filterCartItems(String query) {
    setState(() {
      searchQuery = query;
      if (query.isEmpty) {
        filteredItems = List.from(cartItems);
      } else {
        filteredItems = cartItems
            .where((item) => item.bookName!.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        title: const Text(
          "Cart List",
          style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Color(0xff1E1A15)),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child:
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                onChanged: _filterCartItems,
                decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding:
                    EdgeInsets.symmetric(horizontal: 9, vertical: 14),
                    prefixIcon: Icon(
                      Icons.search,
                      size: 20,
                      color: Colors.grey,
                    ),
                    hintText: 'Search by Book Name',
                    hintStyle: TextStyle(color: Colors.grey)),
              ),
            ),
          ),
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: 16.0),
          //   child: TextField(
          //     onChanged: _filterCartItems,
          //     decoration: InputDecoration(
          //       hintText: 'Search by Book Name',
          //       prefixIcon: const Icon(Icons.search),
          //       border: OutlineInputBorder(
          //         borderRadius: BorderRadius.circular(8),
          //       ),
          //     ),
          //   ),
          // ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: filteredItems.isEmpty
                ? Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Image.asset(
                    "assets/images/notfounbd.png",
                    width: 80,
                    height: 80,
                  ),
                ),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    'No book in the cart.',
                    style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            )
                : ListView.builder(
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                final product = filteredItems[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 9.0, vertical: 4),
                  child: Card(
                    color: Colors.white,
                    elevation: 4,
                    child: ListTile(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                BookDetailScreen(product: product),
                          ),
                        );
                      },
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: Image.network(
                          product.productImage!,
                          width: 50,
                          height: 50,
                          fit: BoxFit.fill,
                        ),
                      ),
                      title: Text(
                        product.bookName!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                            fontWeight: FontWeight.w300),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Price: Rs ${product.grandtotalcost}",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 12,
                                color: Colors.blue,
                                fontWeight: FontWeight.w200),
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: () {
                                  if (quantities[product.bookName]! > 1) {
                                    setState(() {
                                      quantities[product.bookName!] =
                                          quantities[product.bookName]! -
                                              1;
                                    });
                                    _updateCart();
                                  }
                                },
                              ),
                              Text(quantities[product.bookName]?.toString() ?? "1"),
                              IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: () {
                                  setState(() {
                                    quantities[product.bookName!] =
                                        quantities[product.bookName]! + 1;
                                  });
                                  _updateCart();
                                },
                              ),
                            ],
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete,
                                color: Colors.red),
                            onPressed: () => _removeItem(product),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              "Total Price: Rs ${getTotalPrice().toStringAsFixed(0)} PKR",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold,
              color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}



