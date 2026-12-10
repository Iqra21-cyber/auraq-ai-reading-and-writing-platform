import 'dart:convert';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../model/bulk_model.dart';
import '../../../shared_preferences/cart_manager.dart';
import '../../../shared_preferences/cart_screen/cart_screen.dart';
import '../../../shared_preferences/product_model.dart';

class BookDetailScreen extends StatefulWidget {
  final BulkModel product;
  const BookDetailScreen({super.key, required this.product});
  @override
  State<BookDetailScreen> createState() => _BookDetailScreenState();
}
class _BookDetailScreenState extends State<BookDetailScreen> {

  bool isAddedToCart = false;

  @override
  void initState() {
    super.initState();
    _checkIfInCart();
  }

  Future<void> _checkIfInCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? cartItems = prefs.getStringList('cart') ?? [];
    setState(() {
      isAddedToCart = cartItems.any((item) {
        final product = BulkModel.fromJson(jsonDecode(item));
        return product.bookName == widget.product.bookName;
      });
    });
  }

  Future<void> _addToCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? cartItems = prefs.getStringList('cart') ?? [];

    if (!isAddedToCart) {
      cartItems.add(jsonEncode(widget.product.toJson("")));
      await prefs.setStringList('cart', cartItems);
      setState(() {
        isAddedToCart = true;
      });
    }

    // Navigate to CartScreen and refresh on return
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CartScreen()),
    );

    _checkIfInCart(); // Re-check if product is in cart
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          widget.product.bookName.toString(),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: Colors.blue,
      //   onPressed: () {}, child: Icon(Icons.shopping_cart,
      // color: Colors.white,),),
      floatingActionButton: FloatingActionButton(
        elevation: 0,
        backgroundColor: isAddedToCart ? Colors.green : Colors.blue,
        onPressed: _addToCart,
        child: Icon(
          Icons.shopping_cart,
          color: Colors.white,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: CachedNetworkImage(
                    width: double.infinity,
                    height: 300,
                    imageUrl: widget.product.productImage.toString(),
                    fit: BoxFit.fill,
                    placeholder: (context, url) => Image.asset(
                      'assets/images/logo_two-removebg-preview.png',
                      fit: BoxFit.fill,
                      width: double.infinity,
                    ),
                    errorWidget: (context, url, error) => Image.asset(
                      'assets/images/logo_two-removebg-preview.png',
                      fit: BoxFit.fill,
                      width: double.infinity,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // _buildInfoRow(
              //   iconPath: 'assets/images/titlelogo.png',
              //   label: 'Name',
              //   value: widget.product.bookName.toString(),
              // ),
              Container(
                decoration: BoxDecoration(
                    color: Color(0xffF7F8FA),
                    borderRadius: BorderRadius.circular(10)),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image.asset(
                      'assets/images/titlelogo.png',
                      width: 24,
                      height: 24,
                      color: Color(0xff323232),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Expanded(
                      child: RichText(
                        textAlign: TextAlign.justify,
                        text: TextSpan(children: [
                          TextSpan(
                            text: "Name : ",
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff1E1A15)),
                          ),
                          TextSpan(
                            text: widget.product.bookName.toString(), style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Colors.blueAccent),
                          ), // fontStyle: FontStyle.italic,
                        ]),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              // _buildInfoRow(
              //   iconPath: 'assets/images/profileicon.png',
              //   label: "Author's Name",
              //   value: widget.product.authorName.toString(),
              // ),
              Container(
                decoration: BoxDecoration(
                    color: Color(0xffF7F8FA),
                    borderRadius: BorderRadius.circular(10)),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image.asset(
                      'assets/images/profileicon.png',
                      width: 24,
                      height: 24,
                      color: Color(0xff323232),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Expanded(
                      child: RichText(
                        textAlign: TextAlign.justify,
                        text: TextSpan(children: [
                          TextSpan(
                            text: "Author's Name : ",
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff1E1A15)),
                          ),
                          TextSpan(
                            text: widget.product.authorName.toString(), style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.blueAccent),
                          ), // fontStyle: FontStyle.italic,
                        ]),
                      ),
                    )
                  ],
                ),
              ),

              SizedBox(
                height: 10,
              ),
              Container(
                decoration: BoxDecoration(
                    color: Color(0xffF7F8FA),
                    borderRadius: BorderRadius.circular(10)),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Image.asset(
                      'assets/images/description.png',
                      width: 24,
                      height: 24,
                      color: Color(0xff323232),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Expanded(
                      child: RichText(
                        textAlign: TextAlign.justify,
                        text: TextSpan(children: [
                          TextSpan(
                            text: "Description : ",
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff1E1A15)),
                          ),
                          TextSpan(
                            text:
                                'Auraq Publications is one of the Pakistan’s well-functioning publishing house. Our aim is to facilitate writers in getting their words out there. We believe that any writer can become an author as long as they have proper help and support from an established publishing organization.',
                            style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Colors.blueAccent),
                          ), // fontStyle: FontStyle.italic,
                        ]),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 10),
              _buildInfoRow(
                iconPath: 'assets/images/pricebook.png',
                label: 'Price',
                value: 'Rs: ${widget.product.grandtotalcost} PKR',
              ),
              const SizedBox(height: 10),
              _buildInfoRow(
                iconPath: 'assets/images/quantity.png',
                label: 'Available Quantity',
                value: widget.product.paperType.toString(),
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildInfoRow({
    required String iconPath,
    required String label,
    required String value,
    bool isDescriptionRow = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffF7F8FA),
        borderRadius: BorderRadius.circular(10),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      child: Row(
        crossAxisAlignment: isDescriptionRow
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        mainAxisAlignment: isDescriptionRow
            ? MainAxisAlignment.start
            : MainAxisAlignment.start,
        children: [
          Image.asset(
            iconPath,
            width: 24,
            height: 24,
            color: const Color(0xff323232),
          ),
          const SizedBox(width: 5),
          Text(
            "$label : ",
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xff1E1A15),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.blueAccent,
              ),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }
}
