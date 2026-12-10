
import 'package:auraq_publications/model/user_model_chat.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../model/bulk_model.dart';
import '../../../services/calculator_services.dart';
import '../bottom_navigation_bar/bottom_navigation_bar.dart';
import 'invoicer.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Invoices extends StatefulWidget {
    final UserModelChat userModel;
  final User firebaseUser;

  const Invoices({super.key, required this.userModel, required this.firebaseUser});
  @override
  State<Invoices> createState() => _InvoicesState();
}

class _InvoicesState extends State<Invoices> {
  final TextEditingController _searchController = TextEditingController();
  bool isSearching = false;
  String searchQuery = "";
  List<int> serialNumber = [1, 2, 3, 4, 5, 6, 7];
  static const int initialInvoiceNo = 1110;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.only(top: 4.8),
          child: Text(
            'Invoices',
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Color(0xff1E1A15)),
          ),
        ),
        centerTitle: true,
        leading: IconButton(
            onPressed: () {
              // Navigator.pop(context);
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => NavigationScreen(
                    userModel: widget.userModel,
                    firebaseUser : widget.firebaseUser
                  )));
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
            )),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                controller: _searchController,
                decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 9, vertical: 14),
                    prefixIcon: Icon(
                      Icons.search,
                      size: 20,
                      color: Colors.grey,
                    ),
                    hintText: 'Search',
                    hintStyle: TextStyle(color: Colors.grey)),
              ),
            ),
          ),
          Expanded(child: _getBody(context)),
        ],
      ),
    );
  }

  Widget _getBody(BuildContext context) {
    return StreamProvider<List<BulkModel>?>.value(
      value: CalculatorServices()
          .getAllInvoices(FirebaseAuth.instance.currentUser!.uid.toString()),
      initialData: null,
      builder: (context, child) {
      final invoices = context.watch<List<BulkModel>?>(); // Watch nullable type
      
      // Show loader while data is loading
      if (invoices == null) {
        return _buildColorfulLoader();
      }

      List<BulkModel> filteredInvoices = invoices.where((invoiceList) {
        return invoiceList.authorName?.toLowerCase().contains(searchQuery.toLowerCase()) ?? false;
      }).toList();

      if (filteredInvoices.isEmpty) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                "assets/images/notfounbd.png",
                width: 80,
                height: 80,
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: Text('No invoice found',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.w600
                ),
              ),
            ),
          ],
        );
      }
        return ListView.builder(
            itemCount: filteredInvoices.length,
            itemBuilder: (context, i) {
              BulkModel invoiceList = filteredInvoices[i];

              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset(
                          'assets/images/logo_two-removebg-preview.png',
                          width: 90,
                          height: 90,
                        ),
                         Expanded(
                           child: Row(
                             crossAxisAlignment: CrossAxisAlignment.start,
                             mainAxisAlignment: MainAxisAlignment.end,
                             children: [
                               Column(
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 children: [
                                   Center(
                                     child: Text(
                                       'Auraq Publications',
                                       style: TextStyle(
                                           fontSize: 17,
                                           color: Colors.black,
                                           fontWeight: FontWeight.w600),
                                       textAlign: TextAlign.center,
                                     ),
                                   ),
                                   Text(
                                     'Address: BS-06, Satti Plaza,\nStadium Road, Rawalpindi,\nPunjab, Pakistan.',
                                     textAlign: TextAlign.justify,
                                     style: TextStyle(color: Colors.blue),
                                   ),
                                 ],
                               ),
                               PopupMenuButton<String>(
                                 color: Colors.white,
                                 onSelected: (String value){
                                   if(value == 'Edit') {
                                     Navigator.push(
                                         context,
                                         MaterialPageRoute(
                                             builder: (context) =>
                                                 Invoicer(
                                                  userModel: widget.userModel,
                                                  firebaseUser: widget.firebaseUser,
                                                     model: invoiceList,
                                                     isUpdateMode: true)));

                                   }else if(value == 'Delete')
                                   {
                                     showDialog(
                                         context: context,
                                         barrierDismissible: false,
                                         builder: (context) {
                                           return Container(
                                             child: AlertDialog(
                                               backgroundColor: Colors.white,
                                               title:

                                               Center(
                                                 child: Column(
                                                   mainAxisSize:
                                                   MainAxisSize.min,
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
                                                       'Are you sure you want to delete this invoice?',
                                                       style: TextStyle(
                                                           fontSize: 18,
                                                           fontWeight:
                                                           FontWeight
                                                               .w500,
                                                           color: Color(
                                                               0xff1E1A15)),
                                                     ),
                                                   ],
                                                 ),
                                               ),
                                               actions: [
                                                 Padding(
                                                   padding:
                                                   const EdgeInsets
                                                       .only(top: 38),
                                                   child: Row(
                                                     mainAxisAlignment:
                                                     MainAxisAlignment
                                                         .spaceBetween,
                                                     children: [
                                                       TextButton(
                                                           onPressed: () {
                                                             Navigator.pop(
                                                                 context);
                                                           },
                                                           child: Text(
                                                             'Cancel',
                                                             style: TextStyle(
                                                                 fontSize:
                                                                 18,
                                                                 fontWeight:
                                                                 FontWeight
                                                                     .w600,
                                                                 color: Color(
                                                                     0xff979797)),
                                                           )),
                                                       TextButton(
                                                           onPressed: () {
                                                             Navigator.pop(
                                                                 context);
                                                             CalculatorServices().deleteInvoice(
                                                                 invoiceList
                                                                     .docId
                                                                     .toString());
                                                           },
                                                           child: Text(
                                                             'Delete',
                                                             style: TextStyle(
                                                                 fontSize:
                                                                 18,
                                                                 fontWeight:
                                                                 FontWeight
                                                                     .w600,
                                                                 color: Color(
                                                                     0xffEA4235)),
                                                           )),
                                                     ],
                                                   ),
                                                 ),
                                               ],
                                             ),
                                           );
                                         });

                                   }else if(value == 'Share'){
                                     final String invoiceDetails = '''
        Invoice Details:
        ID: ${invoiceList.invoiceNo}
        Amount: ${invoiceList.totalcost}
        Date: ${invoiceList.createdAtDate.toString()}
      ''';
                                     Share.share(invoiceDetails, subject: 'Invoice Share');
                                   }
                                 },
                                 itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                                   const PopupMenuItem<String>(
                                     value: 'Edit',
                                     child: Text('Edit'),),
                                   const PopupMenuItem<String>(
                                     value: 'Delete',
                                     child: Text('Delete'),),
                                   const PopupMenuItem<String>(
                                       value: 'Share',
                                       child: Text('Share')),
                                 ],
                                 child: Icon(Icons.more_vert),

                               ),
                             ],
                           ),
                         ),
                      ],
                    ),




                    SizedBox(
                      height: 15,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                              child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                invoiceList.authorName.toString(),
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                invoiceList.authorCity.toString(),
                                style: TextStyle(color: Colors.blue),
                              ),
                            ],
                          )),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Invoice No :  ',
                                    textAlign: TextAlign.end,
                                    style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
                                  ),
                                  Text(
                                    'Issue Date :  ',
                                    textAlign: TextAlign.end,
                                    style: TextStyle(color: Colors.black,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  Text(
                                    'Due Date   :  ',
                                    textAlign: TextAlign.end,
                                    style: TextStyle(color: Colors.black,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                              SizedBox(
                                width: 6,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    invoiceList.invoiceNo.toString(),
                                    textAlign: TextAlign.end,
                                    style: TextStyle(color: Colors.blue),
                                  ),
                                  Text(
                                    invoiceList.createdAtDate.toString(),
                                    textAlign: TextAlign.end,
                                    style: TextStyle(color: Colors.blue),
                                  ),
                                  Text(
                                    invoiceList.aboutBook.toString(),
                                    textAlign: TextAlign.end,
                                    style: TextStyle(color: Colors.blue),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 8,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                  child: Text(
                                'SNo',
                                style: TextStyle(color: Colors.white),
                              )),
                              Expanded(
                                  child: Text(
                                'Book Name',
                                style: TextStyle(color: Colors.white),
                              )),
                              Expanded(
                                  child: Text(
                                'Quantity',
                                textAlign: TextAlign.end,
                                style: TextStyle(color: Colors.white),
                              )),
                              Expanded(
                                  child: Text(
                                'Price',
                                textAlign: TextAlign.end,
                                style: TextStyle(color: Colors.white),
                              )),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 13,
                        ),


                        Container(
                          padding:
                              EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: Text('1', style: TextStyle(color: Colors.black),)),
                              Expanded(
                                  child:
                                      Text(invoiceList.firstItem.toString(),
                                        style: TextStyle(color: Colors.black),)),
                              Expanded(
                                  child: Text(
                                    NumberFormat("#,##0").format(invoiceList.firstQuantity),
                                      // NumberFormat.format(invoiceList.firstQuantity),
                                      style: TextStyle(color: Colors.black),
                                      textAlign: TextAlign.end)),
                              Expanded(
                                  child: Text(
              NumberFormat("#,##0").format(invoiceList.pricefirst),
                                      style: TextStyle(color: Colors.black),
                                      textAlign: TextAlign.end)),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 9,
                        ),


                        Container(
                          padding:
                          EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: Text('2',style: TextStyle(color: Colors.black),)),
                              Expanded(
                                  child:
                                  Text(invoiceList.secondItem.toString(),
                                    style: TextStyle(color: Colors.black),)),
                              Expanded(
                                  child: Text(
              NumberFormat("#,##0").format(invoiceList.secondQuantity),
                                      style: TextStyle(color: Colors.black),
                                      textAlign: TextAlign.end)),
                              Expanded(
                                  child: Text(
              NumberFormat("#,##0").format(invoiceList.pricetwo),
                                      style: TextStyle(color: Colors.black),
                                      textAlign: TextAlign.end)),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 9,
                        ),
                        Container(
                          padding:
                          EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: Text('3', style: TextStyle(color: Colors.black),),
                              ),
                              Expanded(
                                  child:
                                  Text(

                                    invoiceList.thirdItem.toString(),style: TextStyle(color: Colors.black),
                                  )),
                              Expanded(
                                  child: Text(
              NumberFormat("#,##0").format(invoiceList.thirdQuantity),

                                      style: TextStyle(color: Colors.black),
                                      textAlign: TextAlign.end)),
                              Expanded(
                                  child: Text(
                                    NumberFormat("#,##0").format(invoiceList.pricethree),

                                    textAlign: TextAlign.end,
                                  )),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 9,
                        ),
                        Container(
                          padding:
                          EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: Text('4', style: TextStyle(color: Colors.black),)),
                              Expanded(
                                  child:
                                  Text(

                                    invoiceList.fourthItem.toString(),
                                    style: TextStyle(color: Colors.black),)),
                              Expanded(
                                  child: Text(
                                      NumberFormat("#,##0").format(invoiceList.fourthQuantity),

                                      style: TextStyle(color: Colors.black),
                                      textAlign: TextAlign.end)),
                              Expanded(
                                  child: Text(
                                      NumberFormat("#,##0").format(invoiceList.pricefour),

                                      style: TextStyle(color: Colors.black),
                                      textAlign: TextAlign.end)),

                              // Text('Total'),
                              // Text(invoiceList.totalcost!.toStringAsFixed(0)),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 9,
                        ),
                        Container(
                          padding:
                          EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: Text('5', style: TextStyle(color: Colors.black),)),
                              Expanded(
                                  child:
                                  Text(

                                    invoiceList.fifthItem.toString(),
                                    style: TextStyle(color: Colors.black),)),
                              Expanded(
                                  child: Text(
                                      NumberFormat("#,##0").format(invoiceList.fifthQuantity),

                                      style: TextStyle(color: Colors.black),
                                      textAlign: TextAlign.end)),
                              Expanded(
                                child: Text(
                                    NumberFormat("#,##0").format(invoiceList.pricefive),

                                    style: TextStyle(color: Colors.black),
                                    textAlign: TextAlign.end),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 9,
                        ),
                        Container(
                          padding:
                          EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: Text('6', style: TextStyle(color: Colors.black),)),
                              Expanded(
                                  child: Text(

                                    invoiceList.sixItem.toString(),
                                    style: TextStyle(color: Colors.black),)),
                              Expanded(
                                  child: Text(
                                      NumberFormat("#,##0").format(invoiceList.sixQuantity),

                                      style: TextStyle(color: Colors.black),
                                      textAlign: TextAlign.end)),
                              Expanded(
                                  child: Text(
                                      NumberFormat("#,##0").format(invoiceList.pricesix),
                                      style: TextStyle(color: Colors.black),
                                      textAlign: TextAlign.end)),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 9,
                        ),
                        Container(
                          padding:
                          EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: Text('7', style: TextStyle(color: Colors.black),)),
                              Expanded(
                                  child:
                                  Text(

                                    invoiceList.sevenItem.toString(),
                                    style: TextStyle(color: Colors.black),)),
                              Expanded(
                                  child: Text(
                                      NumberFormat("#,##0").format(invoiceList.sevenQuantity),
                                      style: TextStyle(color: Colors.black),
                                      textAlign: TextAlign.end)),
                              Expanded(
                                  child: Text(
                                      NumberFormat("#,##0").format(invoiceList.priceseven),
                                      style: TextStyle(color: Colors.black),
                                      textAlign: TextAlign.end)),
                            ],
                          ),
                        ),

                        SizedBox(
                          height: 13,
                        ),
                        Container(
                          padding:
                          EdgeInsets.symmetric(horizontal: 8, vertical: 7),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                  child: Text(
                                    'Total Price(PKR)',
                                    style: TextStyle(color: Colors.white),
                                  )),

                              Expanded(
                                  child: Text(
                                    NumberFormat("#,##0").format(invoiceList.totalcost),
                                    style: TextStyle(color: Colors.white),
                                    textAlign: TextAlign.end,

                                  )),
                            ],
                          ),
                        ),



                        SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Terms and Conditions',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    '1. ',
                                    style: TextStyle(color: Colors.black),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Payment is due within 30 days of the invoice date.',
                                      style: TextStyle(color: Colors.blue),
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text(
                                    '2. ',
                                    style: TextStyle(color: Colors.black),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'Returns and refunds are accepted at any time for a lifetime.',
                                      style: TextStyle(color: Colors.blue),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Divider(
                        thickness: 0.5,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              );
            });
      },
    );
  }
        Widget _buildColorfulLoader() {
  final colors = [Colors.green, Colors.red, Colors.yellow, Colors.blue];
  final color = colors[DateTime.now().second % colors.length];

  return Center(
    child: CircularProgressIndicator(
      valueColor: AlwaysStoppedAnimation<Color>(color),
    ),
  );
}
}
