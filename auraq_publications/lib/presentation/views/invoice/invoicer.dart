
import 'package:auraq_publications/model/user_model_chat.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../model/bulk_model.dart';
import '../../../services/calculator_services.dart';
import 'invoices.dart';

class Invoicer extends StatefulWidget {
  final BulkModel model;
  final bool isUpdateMode;
  final UserModelChat userModel;
  final User firebaseUser;

  const Invoicer({super.key, required this.model, required this.isUpdateMode, required this.userModel, required this.firebaseUser});

 

  @override
  State<Invoicer> createState() => _InvoicerState();
}

class _InvoicerState extends State<Invoicer> {
  TextEditingController firstItemController = TextEditingController();
  TextEditingController firstQuantityController = TextEditingController();
  TextEditingController firstPriceController = TextEditingController();

  TextEditingController secondItemController = TextEditingController();
  TextEditingController secondQuantityController = TextEditingController();
  TextEditingController secondPriceController = TextEditingController();

  TextEditingController thirdItemController = TextEditingController();
  TextEditingController thirdQuantityController = TextEditingController();
  TextEditingController thirdPriceController = TextEditingController();

  TextEditingController fourthItemController = TextEditingController();
  TextEditingController fourthQuantityController = TextEditingController();
  TextEditingController fourthPriceController = TextEditingController();

  TextEditingController fifthItemController = TextEditingController();
  TextEditingController fifthQuantityController = TextEditingController();
  TextEditingController fifthPriceController = TextEditingController();

  TextEditingController sixItemController = TextEditingController();
  TextEditingController sixQuantityController = TextEditingController();
  TextEditingController sixPriceController = TextEditingController();

  TextEditingController sevenItemController = TextEditingController();
  TextEditingController sevenQuantityController = TextEditingController();
  TextEditingController sevenPriceController = TextEditingController();

  TextEditingController addressController = TextEditingController();
  TextEditingController nameController = TextEditingController();

  bool isLoading = false;
  int invoiceNo = 1110;

  @override
  void initState() {
    super.initState();
    if (widget.isUpdateMode == true) {
      firstItemController =
          TextEditingController(text: widget.model.firstItem.toString());
      secondItemController =
          TextEditingController(text: widget.model.secondItem.toString());
      thirdItemController =
          TextEditingController(text: widget.model.thirdItem.toString());
      fourthItemController =
          TextEditingController(text: widget.model.fourthItem.toString());
      fifthItemController =
          TextEditingController(text: widget.model.fifthItem.toString());
      sixItemController =
          TextEditingController(text: widget.model.sixItem.toString());
      sevenItemController =
          TextEditingController(text: widget.model.sevenItem.toString());
      firstQuantityController =
          TextEditingController(text: widget.model.firstQuantity.toString());
      secondQuantityController =
          TextEditingController(text: widget.model.secondQuantity.toString());
      thirdQuantityController =
          TextEditingController(text: widget.model.thirdQuantity.toString());
      fourthQuantityController =
          TextEditingController(text: widget.model.fourthQuantity.toString());
      fifthQuantityController =
          TextEditingController(text: widget.model.fifthQuantity.toString());
      sixQuantityController =
          TextEditingController(text: widget.model.sixQuantity.toString());
      sevenQuantityController =
          TextEditingController(text: widget.model.sevenQuantity.toString());
      firstPriceController =
          TextEditingController(text: widget.model.pricefirst.toString());
      secondPriceController =
          TextEditingController(text: widget.model.pricetwo.toString());
      thirdPriceController =
          TextEditingController(text: widget.model.pricethree.toString());
      fourthPriceController =
          TextEditingController(text: widget.model.pricefour.toString());
      fifthPriceController =
          TextEditingController(text: widget.model.pricefive.toString());
      sixPriceController =
          TextEditingController(text: widget.model.pricesix.toString());
      sevenPriceController =
          TextEditingController(text: widget.model.priceseven.toString());
      addressController =
          TextEditingController(text: widget.model.authorCity.toString());
      nameController =
          TextEditingController(text: widget.model.authorName.toString());
    }
    _loadInvoiceNumber();
  }




// Load the invoice number from SharedPreferences
  void _loadInvoiceNumber() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      invoiceNo = prefs.getInt('invoice_number') ??
          1110; // Start from 1110 if not found
    });
  }

  //
  // Save and increment the invoice number
  void _incrementInvoiceNumber() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      invoiceNo++; // Increment the invoice number
      prefs.setInt('invoice_number', invoiceNo); // Save the new invoice number
    });
  }
  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: isLoading,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Padding(
            padding: const EdgeInsets.only(top: 4.8),
            child: Text(
              'Generate Invoice',
              style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff1E1A15)),
            ),
          ),
          centerTitle: true,
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
                // Navigator.push(
                //     context,
                //     MaterialPageRoute(
                //         builder: (context) => NavigationScreen()));
              },
              icon: Icon(
                Icons.arrow_back,
                color: Colors.black,
              )),
        ),
        body: _getBody(context),
      ),
    );
  }

  Widget _getBody(BuildContext context) {
    return SizedBox.expand(
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20,
              ),


              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  height: 38,
                  child: TextField(
                    controller: nameController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 7),

                      label: Text('Enter Name', style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.person,
                            color: Colors.grey,
                          )),
                      // Initial border when the TextField is not focused
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Colors.black, // Border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),
                      // Border when the TextField is focused
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width: 0.5, // Border width remains 0.5px
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  height: 38,
                  child: TextField(
                    controller: firstItemController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 4.5),

                      label: Text('First Book Name', style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.book,
                            color: Colors.grey,
                          )),
                      // Initial border when the TextField is not focused
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Colors.black, // Border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),
                      // Border when the TextField is focused
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width: 0.5, // Border width remains 0.5px
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 12,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Row(
                  children: [
                    ...List.generate(
                        2,
                        (index) => Expanded(
                            child: index == 0
                                ? Container(
                                    margin: EdgeInsets.only(right: 9),
                                    width: double.infinity,
                                    color: Colors.white,
                                    height: 38,
                                    child: TextField(
                                      controller: firstQuantityController,
                                      keyboardType: TextInputType.number,
                                      decoration: InputDecoration(
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 7),

                                        label: Text('Quantity', style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          color: Colors.grey,
                                          fontSize: 14,
                                        ),),
                                        prefixIcon: Container(
                                            width: 24,
                                            height: 24,
                                            child: Icon(
                                              Icons.shopping_cart,
                                              color: Colors.grey,
                                            )),
                                        // Initial border when the TextField is not focused
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(0),
                                          borderSide: BorderSide(
                                            color: Colors
                                                .black, // Border color is black
                                            width: 0.5, // Border width is 0.5px
                                          ),
                                        ),
                                        // Border when the TextField is focused
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(0),
                                          borderSide: BorderSide(
                                            color: Theme.of(context).primaryColor,
                                            // Default color (theme-based)
                                            width:
                                                0.5, // Border width remains 0.5px
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                : Container(
                                    width: double.infinity,
                                    color: Colors.white,
                                    height: 38,
                                    child: TextField(
                                      controller: firstPriceController,
                                      keyboardType: TextInputType.number,
                                      decoration: InputDecoration(
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 7),

                                        label: Text('Price', style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          color: Colors.grey,
                                          fontSize: 14,
                                        ),),
                                        prefixIcon: Container(
                                            width: 24,
                                            height: 24,
                                            child: Icon(
                                              Icons.monetization_on_outlined,
                                              color: Colors.grey,
                                            )),
                                        // Initial border when the TextField is not focused
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(0),
                                          borderSide: BorderSide(
                                            color: Colors
                                                .black, // Border color is black
                                            width: 0.5, // Border width is 0.5px
                                          ),
                                        ),
                                        // Border when the TextField is focused
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(0),
                                          borderSide: BorderSide(
                                            color: Theme.of(context).primaryColor,
                                            // Default color (theme-based)
                                            width:
                                                0.5, // Border width remains 0.5px
                                          ),
                                        ),
                                      ),
                                    ),
                                  ))),
                  ],
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  height: 38,
                  child: TextField(
                    controller: secondItemController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 4.5),

                      label: Text('Second Book Name', style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.book,
                            color: Colors.grey,
                          )),
                      // Initial border when the TextField is not focused
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Colors.black, // Border color is black

                          width: 0.5, // Border width is 0.5px
                        ),
                      ),
                      // Border when the TextField is focused
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width: 0.5, // Border width remains 0.5px
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 12,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Row(
                  children: [
                    ...List.generate(
                        2,
                        (index) => Expanded(
                              child: index == 0
                                  ? Container(
                                      margin: EdgeInsets.only(right: 9),
                                      width: double.infinity,
                                      color: Colors.white,
                                      height: 38,
                                      child: TextField(
                                        controller: secondQuantityController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 7),

                                          label: Text('Quantity', style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),),
                                          prefixIcon: Container(
                                              width: 24,
                                              height: 24,
                                              child: Icon(
                                                Icons.shopping_cart,
                                                color: Colors.grey,
                                              )),
                                          // Initial border when the TextField is not focused
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Colors
                                                  .black, // Border color is black
                                              width: 0.5, // Border width is 0.5px
                                            ),
                                          ),
                                          // Border when the TextField is focused
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Theme.of(context)
                                                  .primaryColor, // Default color (theme-based)
                                              width:
                                                  0.5, // Border width remains 0.5px
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  : Container(
                                      width: double.infinity,
                                      color: Colors.white,
                                      height: 38,
                                      child: TextField(
                                        controller: secondPriceController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 7),

                                          label: Text('Price', style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),),
                                          prefixIcon: Container(
                                              width: 24,
                                              height: 24,
                                              child: Icon(
                                                Icons.monetization_on_outlined,
                                                color: Colors.grey,
                                              )),
                                          // Initial border when the TextField is not focused
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Colors
                                                  .black, // Border color is black
                                              width: 0.5, // Border width is 0.5px
                                            ),
                                          ),
                                          // Border when the TextField is focused
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Theme.of(context)
                                                  .primaryColor, // Default color (theme-based)
                                              width:
                                                  0.5, // Border width remains 0.5px
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                            )),
                  ],
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  height: 38,
                  child: TextField(
                    controller: thirdItemController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 4.5),

                      label: Text('Third Book Name', style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.book,
                            color: Colors.grey,
                          )),
                      // Initial border when the TextField is not focused
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Colors.black, // Border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),
                      // Border when the TextField is focused
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width: 0.5, // Border width remains 0.5px
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 12,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Row(
                  children: [
                    ...List.generate(
                        2,
                        (index) => Expanded(
                              child: index == 0
                                  ? Container(
                                      margin: EdgeInsets.only(right: 9),
                                      width: double.infinity,
                                      color: Colors.white,
                                      height: 38,
                                      child: TextField(
                                        controller: thirdQuantityController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 7),

                                          label: Text('Quantity', style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),),
                                          prefixIcon: Container(
                                              width: 24,
                                              height: 24,
                                              child: Icon(
                                                Icons.shopping_cart,
                                                color: Colors.grey,
                                              )),
                                          // Initial border when the TextField is not focused
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Colors
                                                  .black, // Border color is black
                                              width: 0.5, // Border width is 0.5px
                                            ),
                                          ),
                                          // Border when the TextField is focused
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Theme.of(context)
                                                  .primaryColor, // Default color (theme-based)
                                              width:
                                                  0.5, // Border width remains 0.5px
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  : Container(
                                      width: double.infinity,
                                      color: Colors.white,
                                      height: 38,
                                      child: TextField(
                                        controller: thirdPriceController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 7),

                                          label: Text('Price', style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),),
                                          prefixIcon: Container(
                                              width: 24,
                                              height: 24,
                                              child: Icon(
                                                Icons.monetization_on_outlined,
                                                color: Colors.grey,
                                              )),
                                          // Initial border when the TextField is not focused
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Colors
                                                  .black, // Border color is black
                                              width: 0.5, // Border width is 0.5px
                                            ),
                                          ),
                                          // Border when the TextField is focused
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Theme.of(context)
                                                  .primaryColor, // Default color (theme-based)
                                              width:
                                                  0.5, // Border width remains 0.5px
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                            )),
                  ],
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  height: 38,
                  child: TextField(
                    controller: fourthItemController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 4.5),

                      label: Text('Fourth Book Name', style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.book,
                            color: Colors.grey,
                          )),
                      // Initial border when the TextField is not focused
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Colors.black, // Border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),
                      // Border when the TextField is focused
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width: 0.5, // Border width remains 0.5px
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 12,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Row(
                  children: [
                    ...List.generate(
                        2,
                        (index) => Expanded(
                              child: index == 0
                                  ? Container(
                                      margin: EdgeInsets.only(right: 9),
                                      width: double.infinity,
                                      color: Colors.white,
                                      height: 38,
                                      child: TextField(
                                        controller: fourthQuantityController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 7),

                                          label: Text('Quantity', style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),),
                                          prefixIcon: Container(
                                              width: 24,
                                              height: 24,
                                              child: Icon(
                                                Icons.shopping_cart,
                                                color: Colors.grey,
                                              )),
                                          // Initial border when the TextField is not focused
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Colors
                                                  .black, // Border color is black
                                              width: 0.5, // Border width is 0.5px
                                            ),
                                          ),
                                          // Border when the TextField is focused
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Theme.of(context)
                                                  .primaryColor, // Default color (theme-based)
                                              width:
                                                  0.5, // Border width remains 0.5px
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  : Container(
                                      width: double.infinity,
                                      color: Colors.white,
                                      height: 38,
                                      child: TextField(
                                        controller: fourthPriceController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 7),
                                          label: Text('Price', style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),),
                                          prefixIcon: Container(
                                              width: 24,
                                              height: 24,
                                              child: Icon(
                                                Icons.monetization_on_outlined,
                                                color: Colors.grey,
                                              )),
                                          // Initial border when the TextField is not focused
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Colors
                                                  .black, // Border color is black
                                              width: 0.5, // Border width is 0.5px
                                            ),
                                          ),
                                          // Border when the TextField is focused
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Theme.of(context)
                                                  .primaryColor, // Default color (theme-based)
                                              width:
                                                  0.5, // Border width remains 0.5px
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                            )),
                  ],
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  height: 38,
                  child: TextField(
                    controller: fifthItemController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 4.5),

                      label: Text('Fifth Book Name', style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.book,
                            color: Colors.grey,
                          )),
                      // Initial border when the TextField is not focused
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Colors.black, // Border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),
                      // Border when the TextField is focused
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width: 0.5, // Border width remains 0.5px
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 12,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Row(
                  children: [
                    ...List.generate(
                        2,
                        (index) => Expanded(
                            child: index == 0
                                ? Container(
                                    margin: EdgeInsets.only(right: 9),
                                    width: double.infinity,
                                    color: Colors.white,
                                    height: 38,
                                    child: TextField(
                                      controller: fifthQuantityController,
                                      keyboardType: TextInputType.number,
                                      decoration: InputDecoration(
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 7),


                                        label: Text('Quantity', style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          color: Colors.grey,
                                          fontSize: 14,
                                        ),),
                                        prefixIcon: Container(
                                            width: 24,
                                            height: 24,
                                            child: Icon(
                                              Icons.shopping_cart,
                                              color: Colors.grey,
                                            )),
                                        // Initial border when the TextField is not focused
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(0),
                                          borderSide: BorderSide(
                                            color: Colors
                                                .black, // Border color is black
                                            width: 0.5, // Border width is 0.5px
                                          ),
                                        ),
                                        // Border when the TextField is focused
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(0),
                                          borderSide: BorderSide(
                                            color: Theme.of(context)
                                                .primaryColor, // Default color (theme-based)
                                            width:
                                                0.5, // Border width remains 0.5px
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                : Container(
                                    width: double.infinity,
                                    color: Colors.white,
                                    height: 38,
                                    child: TextField(
                                      controller: fifthPriceController,
                                      keyboardType: TextInputType.number,
                                      decoration: InputDecoration(
                                        contentPadding: EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 7),


                                        label: Text('Price', style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          color: Colors.grey,
                                          fontSize: 14,
                                        ),),
                                        prefixIcon: Container(
                                            width: 24,
                                            height: 24,
                                            child: Icon(
                                              Icons.monetization_on_outlined,
                                              color: Colors.grey,
                                            )),
                                        // Initial border when the TextField is not focused
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(0),
                                          borderSide: BorderSide(
                                            color: Colors
                                                .black, // Border color is black
                                            width: 0.5, // Border width is 0.5px
                                          ),
                                        ),
                                        // Border when the TextField is focused
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(0),
                                          borderSide: BorderSide(
                                            color: Theme.of(context)
                                                .primaryColor, // Default color (theme-based)
                                            width:
                                                0.5, // Border width remains 0.5px
                                          ),
                                        ),
                                      ),
                                    ),
                                  ))),
                  ],
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  height: 38,
                  child: TextField(
                    controller: sixItemController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 4.5),

                      label: Text('Six Book Name', style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.book,
                            color: Colors.grey,
                          )),
                      // Initial border when the TextField is not focused
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Colors.black, // Border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),
                      // Border when the TextField is focused
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width: 0.5, // Border width remains 0.5px
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 12,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Row(
                  children: [
                    ...List.generate(
                        2,
                        (index) => Expanded(
                              child: index == 0
                                  ? Container(
                                      margin: EdgeInsets.only(right: 9),
                                      width: double.infinity,
                                      color: Colors.white,
                                      height: 38,
                                      child: TextField(
                                        controller: sixQuantityController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 7),

                                          label: Text('Quantity', style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),),
                                          prefixIcon: Container(
                                              width: 24,
                                              height: 24,
                                              child: Icon(
                                                Icons.shopping_cart,
                                                color: Colors.grey,
                                              )),
                                          // Initial border when the TextField is not focused
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Colors
                                                  .black, // Border color is black
                                              width: 0.5, // Border width is 0.5px
                                            ),
                                          ),
                                          // Border when the TextField is focused
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Theme.of(context)
                                                  .primaryColor, // Default color (theme-based)
                                              width:
                                                  0.5, // Border width remains 0.5px
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  : Container(
                                      width: double.infinity,
                                      color: Colors.white,
                                      height: 38,
                                      child: TextField(
                                        controller: sixPriceController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 7),

                                          label: Text('Price', style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),),
                                          prefixIcon: Container(
                                              width: 24,
                                              height: 24,
                                              child: Icon(
                                                Icons.monetization_on_outlined,
                                                color: Colors.grey,
                                              )),
                                          // Initial border when the TextField is not focused
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Colors
                                                  .black, // Border color is black
                                              width: 0.5, // Border width is 0.5px
                                            ),
                                          ),
                                          // Border when the TextField is focused
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Theme.of(context)
                                                  .primaryColor, // Default color (theme-based)
                                              width:
                                                  0.5, // Border width remains 0.5px
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                            )),
                  ],
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  height: 38,
                  child: TextField(
                    controller: sevenItemController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 4.5),

                      label: Text('Seven Book Name', style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.book,
                            color: Colors.grey,
                          )),
                      // Initial border when the TextField is not focused
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Colors.black, // Border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),
                      // Border when the TextField is focused
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width: 0.5, // Border width remains 0.5px
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 12,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Row(
                  children: [
                    ...List.generate(
                        2,
                        (index) => Expanded(
                              child: index == 0
                                  ? Container(
                                      margin: EdgeInsets.only(right: 9),
                                      width: double.infinity,
                                      color: Colors.white,
                                      height: 38,
                                      child: TextField(
                                        controller: sevenQuantityController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 7),

                                          label: Text('Quantity', style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),),
                                          prefixIcon: Container(
                                              width: 24,
                                              height: 24,
                                              child: Icon(
                                                Icons.shopping_cart,
                                                color: Colors.grey,
                                              )),
                                          // Initial border when the TextField is not focused
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Colors
                                                  .black, // Border color is black
                                              width: 0.5, // Border width is 0.5px
                                            ),
                                          ),
                                          // Border when the TextField is focused
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Theme.of(context)
                                                  .primaryColor, // Default color (theme-based)
                                              width:
                                                  0.5, // Border width remains 0.5px
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
                                  : Container(
                                      width: double.infinity,
                                      color: Colors.white,
                                      height: 38,
                                      child: TextField(
                                        controller: sevenPriceController,
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 7),
                                          label: Text('Price', style: TextStyle(
                                            fontWeight: FontWeight.w400,
                                            color: Colors.grey,
                                            fontSize: 14,
                                          ),),
                                          prefixIcon: Container(
                                              width: 24,
                                              height: 24,
                                              child: Icon(
                                                Icons.monetization_on_outlined,
                                                color: Colors.grey,
                                              )),
                                          // Initial border when the TextField is not focused
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Colors
                                                  .black, // Border color is black
                                              width: 0.5, // Border width is 0.5px
                                            ),
                                          ),
                                          // Border when the TextField is focused
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(0),
                                            borderSide: BorderSide(
                                              color: Theme.of(context)
                                                  .primaryColor, // Default color (theme-based)
                                              width:
                                                  0.5, // Border width remains 0.5px
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                            )),
                  ],
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      // border: Border.all(color: Colors.black, width: 0.5)
                  ),
                  height: 80,
                  child: TextField(
                    controller: addressController,
                    keyboardType: TextInputType.multiline,
                    maxLines: null,
                    // Allows text to wrap and go to the next line
                    minLines: 1,
                    decoration: InputDecoration(

                      // border: InputBorder.none,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Colors
                              .black, // Border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),
                      // Border when the TextField is focused
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default color (theme-based)
                          width:
                          0.5, // Border width remains 0.5px
                        ),
                      ),
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 15),

                      label: Text('Address', style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.location_on_sharp,
                            color: Colors.grey,
                          )),
                      // Initial border when the TextField is not focused
                    ),
                  ),
                ),
              ),



              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (nameController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Name can not be empty")));
                        return;
                      }
                      if (firstItemController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter all required fields")));
                        return;
                      }
                      if (secondItemController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter all required fields")));
                        return;
                      }
                      if (thirdItemController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter all required fields")));
                        return;
                      }
                      if (fourthItemController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter all required fields")));
                        return;
                      }
                      if (fifthItemController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter all required fields")));
                        return;
                      }
                      if (sixItemController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter all required fields")));
                        return;
                      }
                      if (sevenItemController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter all required fields")));
                        return;
                      }
                      if (firstQuantityController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter all required fields")));
                        return;
                      }
                      if (secondQuantityController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter all required fields")));
                        return;
                      }
                      if (thirdQuantityController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter all required fields")));
                        return;
                      }
                      if (fourthQuantityController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter all required fields")));
                        return;
                      }
                      if (fifthQuantityController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter all required fields")));
                        return;
                      }
                      if (sixQuantityController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter all required fields")));
                        return;
                      }
                      if (sevenQuantityController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Enter all required fields")));
                        return;
                      }
                      if (firstPriceController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Enter all required fields')));
                      }
                      if (secondPriceController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Enter all required fields')));
                      }
                      if (thirdPriceController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Enter all required fields')));
                      }
                      if (fourthPriceController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Enter all required fields')));
                      }
                      if (sixPriceController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Enter all required fields')));
                      }
                      if (sevenPriceController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Enter all required fields')));
                      }
                      if (addressController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Address can not be empty')));
                      }
                      // if (!isNumeric(firstQuantityController.text)) {
                      //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      //       content: Text("Quantity must be a valid number")));
                      //   return;
                      // }

                      // if (secondQuantityController.text.isNotEmpty &&
                      //     !isNumeric(secondQuantityController.text)) {
                      //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      //       content: Text("Quantity must be a valid number")));
                      //   return;
                      // }

        //     if (thirdQuantityController.text.isNotEmpty &&
        //         !isNumeric(thirdQuantityController.text)) {
        //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        //           content: Text("Quantity must be a valid number")));
        //       return;
        //     }
        //     if (fourthQuantityController.text.isNotEmpty &&
        //         !isNumeric(fourthQuantityController.text)) {
        //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        //           content: Text("Quantity must be a valid number")));
        //       return;
        //     }
        //     if (fifthQuantityController.text.isNotEmpty &&
        //         !isNumeric(fifthQuantityController.text)) {
        //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        //           content: Text("Quantity must be a valid number")));
        //       return;
        //     }
        //
        //     if (sixQuantityController.text.isNotEmpty &&
        //         !isNumeric(sixQuantityController.text)) {
        //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        //           content: Text("Quantity must be a valid number")));
        //       return;
        //     }
        //
        //
        // if (firstPriceController.text.isEmpty) {
        // ScaffoldMessenger.of(context).showSnackBar(
        // SnackBar(content: Text('Book price can not be empty')));
        // return;
        // }
        //
        //     if (!isNumeric(firstPriceController.text)) {
        //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        //           content: Text("Price must be a valid number")));
        //       return;
        //     }
        //     if (secondPriceController.text.isNotEmpty &&
        //         !isNumeric(secondPriceController.text)) {
        //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        //           content: Text("Price must be a valid number")));
        //       return;
        //     }
        //
        //     if (thirdPriceController.text.isNotEmpty &&
        //         !isNumeric(thirdPriceController.text)) {
        //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        //           content: Text("Price must be a valid number")));
        //       return;
        //     }
        //     if (fourthPriceController.text.isNotEmpty &&
        //         !isNumeric(fourthPriceController.text)) {
        //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        //           content: Text("Price must be a valid number")));
        //       return;
        //     }
        //     if (fifthPriceController.text.isNotEmpty &&
        //         !isNumeric(fifthPriceController.text)) {
        //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        //           content: Text("Price must be a valid number")));
        //       return;
        //     }
        //     if (sixPriceController.text.isNotEmpty &&
        //         !isNumeric(sixPriceController.text)) {
        //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        //           content: Text("Price must be a valid number")));
        //       return;
        //     }
        //     if (sevenPriceController.text.isNotEmpty &&
        //         !isNumeric(sevenPriceController.text)) {
        //       ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        //           content: Text("Price must be a valid number")));
        //       return;
        //     }
                      try {
                        isLoading = true;
                        setState(() {});
                        var p1 = firstPriceController.text;
                        var dp1 = int.parse(p1);
                        var p2 = secondPriceController.text;
                        var dp2 = double.parse(p2);
                        var p3 = thirdPriceController.text;
                        var dp3 = double.parse(p3);
                        var p4 = fourthPriceController.text;
                        var dp4 = double.parse(p4);
                        var p5 = fifthPriceController.text;
                        var dp5 = double.parse(p5);
                        var p6 = sixPriceController.text;
                        var dp6 = double.parse(p6);
                        var p7 = sevenPriceController.text;
                        var dp7 = double.parse(p7);
                        var totalPrice = dp1 + dp2 + dp3 + dp4 + dp5 + dp6 + dp7;
                        if (widget.isUpdateMode) {
                          await CalculatorServices()
                              .updateInvoice(
                            BulkModel(
                              docId: widget.model.docId.toString(),
                              firstItem: firstItemController.text.toString(),
                              secondItem: secondItemController.text.toString(),
                              thirdItem: thirdItemController.text.toString(),
                              fourthItem: fourthItemController.text.toString(),
                              fifthItem: fifthItemController.text.toString(),
                              sixItem: sixItemController.text.toString(),
                              sevenItem: sevenItemController.text.toString(),
                              authorCity: addressController.text.toString(),
                              firstQuantity: int.parse(
                                  firstQuantityController.text.toString()),
                              secondQuantity: int.parse(
                                  secondQuantityController.text.toString()),
                              thirdQuantity: int.parse(
                                  thirdQuantityController.text.toString()),
                              fourthQuantity: int.parse(
                                  fourthQuantityController.text.toString()),
                              fifthQuantity: int.parse(
                                  fifthQuantityController.text.toString()),
                              sixQuantity:
                                  int.parse(sixQuantityController.text.toString()),
                              sevenQuantity: int.parse(
                                  sevenQuantityController.text.toString()),
                              pricefirst:
                                  int.parse(firstPriceController.text.toString()),
                              pricetwo: double.parse(
                                  secondPriceController.text.toString()),
                              pricethree: double.parse(
                                  thirdPriceController.text.toString()),
                              pricefour: double.parse(
                                  fourthPriceController.text.toString()),
                              pricefive: double.parse(
                                  fifthPriceController.text.toString()),
                              pricesix:
                                  double.parse(sixPriceController.text.toString()),
                              priceseven: double.parse(
                                  sevenPriceController.text.toString()),
                              authorName: nameController.text.toString(),

                              createdAt: DateTime.now().millisecondsSinceEpoch,
                              // Keep original timestamp
                              createdAtDate:
                                  DateFormat('dd-MMM-yyyy').format(DateTime.now()),
                              aboutBook: DateFormat('dd-MMM-yyyy')
                                  .format(DateTime.now().add(Duration(days: 30))),
                              totalcost: totalPrice,
                              userID:
                                  FirebaseAuth.instance.currentUser!.uid.toString(),
                            ),
                          )
                              .then((value) {
                            isLoading = false;
                            setState(() {});
                            {
                              showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (context) {
                                    return Container(
                                      child: AlertDialog(
                                        backgroundColor: Colors.white,
                                        title: Center(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Image.asset(
                                                "assets/images/logo_two-removebg-preview.png",
                                                width: 70,
                                                height: 70,
                                              ),
                                              SizedBox(
                                                height: 8,
                                              ),
                                              Text(
                                                'Invoice has been updated successfully!',
                                                style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.w500,
                                                    color: Color(0xff1E1A15)),
                                              ),
                                            ],
                                          ),
                                        ),
                                        actions: [
                                          Padding(
                                            padding: const EdgeInsets.only(top: 38),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                TextButton(
                                                    onPressed: () {
                                                      Navigator.pop(context);
                                                    },
                                                    child: Text(
                                                      'Cancel',
                                                      style: TextStyle(
                                                          fontSize: 18,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors.grey),
                                                    )),
                                                TextButton(
                                                    onPressed: () {
                                                      Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) =>
                                                                  Invoices(
                                                                    userModel: widget.userModel,
                                                                    firebaseUser: widget.firebaseUser,
                                                                  )));
                                                    },
                                                    child: Text(
                                                      'OK',
                                                      style: TextStyle(
                                                          fontSize: 18,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors.black),
                                                    )),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  });
                            }
                          });
                        } else {
                          isLoading = true;
                          setState(() {});
                          _incrementInvoiceNumber();
                          await CalculatorServices()
                              .createNewInvoice(BulkModel(
                            docId: widget.model.docId.toString(),
                            firstItem: firstItemController.text.toString(),
                            secondItem: secondItemController.text.toString(),
                            thirdItem: thirdItemController.text.toString(),
                            fourthItem: fourthItemController.text.toString(),
                            fifthItem: fifthItemController.text.toString(),
                            sixItem: sixItemController.text.toString(),
                            sevenItem: sevenItemController.text.toString(),
                            authorCity: addressController.text.toString(),
                            firstQuantity:
                                int.parse(firstQuantityController.text.toString()),
                            secondQuantity:
                                int.parse(secondQuantityController.text.toString()),
                            thirdQuantity:
                                int.parse(thirdQuantityController.text.toString()),
                            fourthQuantity:
                                int.parse(fourthQuantityController.text.toString()),
                            fifthQuantity:
                                int.parse(fifthQuantityController.text.toString()),
                            sixQuantity:
                                int.parse(sixQuantityController.text.toString()),
                            sevenQuantity:
                                int.parse(sevenQuantityController.text.toString()),
                            pricefirst:
                                int.parse(firstPriceController.text.toString()),
                            pricetwo:
                                double.parse(secondPriceController.text.toString()),
                            pricethree:
                                double.parse(thirdPriceController.text.toString()),
                            pricefour:
                                double.parse(fourthPriceController.text.toString()),
                            pricefive:
                                double.parse(fifthPriceController.text.toString()),
                            pricesix:
                                double.parse(sixPriceController.text.toString()),
                            priceseven:
                                double.parse(sevenPriceController.text.toString()),
                            totalcost: totalPrice,
                            invoiceNo: invoiceNo,
                            authorName: nameController.text.toString(),
                            createdAt: DateTime.now().millisecondsSinceEpoch,
                            // Keep original timestamp
                            createdAtDate:
                                DateFormat('dd-MMM-yyyy').format(DateTime.now()),
                            aboutBook: DateFormat('dd-MMM-yyyy')
                                .format(DateTime.now().add(Duration(days: 30))),
                            userID:
                                FirebaseAuth.instance.currentUser!.uid.toString(),
                          ))
                              .then((value) {
                            isLoading = false;
                            setState(() {});

                            {
                              showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (context) {
                                    return Container(
                                      child: AlertDialog(
                                        title: Center(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Image.asset(
                                                "assets/images/logo_two-removebg-preview.png",
                                                width: 70,
                                                height: 70,
                                              ),
                                              SizedBox(
                                                height: 8,
                                              ),
                                              Text(
                                                'Invoice has been generated successfully!',
                                                style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.w500,
                                                    color: Color(0xff1E1A15)),
                                              ),
                                            ],
                                          ),
                                        ),
                                        actions: [
                                          Padding(
                                            padding: const EdgeInsets.only(top: 38),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                TextButton(
                                                    onPressed: () {
                                                      Navigator.pop(context);
                                                    },
                                                    child: Text(
                                                      'Cancel',
                                                      style: TextStyle(
                                                          fontSize: 18,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors.grey),
                                                    )),
                                                TextButton(
                                                    onPressed: () {
                                                      Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                              builder: (context) =>
                                                                  Invoices(
                                                                    userModel: widget.userModel,
                                                                    firebaseUser: widget.firebaseUser,
                                                                  )));
                                                    },
                                                    child: Text(
                                                      'OK',
                                                      style: TextStyle(
                                                          fontSize: 18,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          color: Colors.black),
                                                    )),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  });
                            }
                          });
                        }
                      } catch (e) {
                        isLoading = false;
                        setState(() {});
                        ScaffoldMessenger.of(context)
                            .showSnackBar(SnackBar(content: Text(e.toString())));
                      }
                    },
                    child: Ink(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: [
                          Color(0xff6a11cb),
                          Color(0xff2575fc),
                        ], begin: Alignment.topLeft, end: Alignment.centerRight),
                        borderRadius: BorderRadius.circular(0),
                        border: Border.all(color: Colors.white, width: 1),
                      ),
                      child: Container(
                          alignment: Alignment.center,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              widget.isUpdateMode == true
                                  ? Icon(
                                      Icons.edit,
                                      color: Colors.white,
                                    )
                                  : Icon(
                                      Icons.inventory,
                                      color: Colors.white,
                                    ),
                              SizedBox(
                                width: 8,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 3.7),
                                child: Text(
                                  widget.isUpdateMode == true
                                      ? 'EDIT INVOICE'
                                      : 'GENERATE INVOICE',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600),
                                ),
                              ),
                            ],
                          )),
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      maximumSize: Size(double.infinity, 54),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(0),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
