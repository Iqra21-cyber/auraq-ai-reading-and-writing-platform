// import 'package:auraq_publications/presentation/views/invoice/six_book_invoice.dart';
// import 'package:auraq_publications/presentation/views/invoice/three_book_invocie.dart';
// import 'package:auraq_publications/presentation/views/invoice/two_book_invoice.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';

// import '../../../model/bulk_model.dart';
// import '../bottom_navigation_bar/bottom_navigation_bar.dart';
// import 'five_book_ivoice.dart';
// import 'four_book_invoice.dart';
// import 'invoicer.dart';
// import 'one_book_invoice.dart';

// class SelectInvoice extends StatefulWidget{
//   final BulkModel model;
//   final bool isUpdateMode;
//   final int selectedCategory;

//   const SelectInvoice({super.key, required this.model, required this.isUpdateMode,  this.selectedCategory = 1});


//   @override
//   State<SelectInvoice> createState() => _SelectInvoiceState();
// }

// class _SelectInvoiceState extends State<SelectInvoice> {
//   int? selectedCategory;

//   @override
//   void initState() {
//     if(widget.isUpdateMode == true) {
//       // // selectedCategory = 1;  // Example default value, can be set dynamically
//       // _navigateToInvoiceScreen(selectedCategory!);
//       _navigateToInvoiceScreen(widget.selectedCategory);
//     }
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//      return Scaffold(
//        extendBodyBehindAppBar: true,
//        appBar: AppBar(
//          backgroundColor: Colors.transparent,
//          elevation : 0,
//          title: Text(
//            'Invoice Selector',
//            style: TextStyle(
//                fontSize: 22,
//                fontWeight: FontWeight.w600,
//                color: Color(0xff1E1A15)),
//          ),
//          centerTitle: true,
//          leading: IconButton(
//              onPressed: () {
//                Navigator.pop(context);
//                // Navigator.push(context,
//                //     MaterialPageRoute(builder: (context) => NavigationScreen()));
//              },
//              icon: Icon(
//                Icons.arrow_back,
//                color: Colors.black,
//              )),
//        ),
//        body: _getBody(context),
//      );
//   }

//   Widget _getBody(BuildContext context) {
//     return Container(
//      decoration: BoxDecoration(
//        image: DecorationImage(image: AssetImage('assets/images/imgbg.png'), fit: BoxFit.cover),
//      ),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Center(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 28),
//               child: Container(
//                 width: double.infinity,
//                 height: 48,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: DropdownButtonFormField<int>(
//                   value: selectedCategory,
//                   hint: Text(
//                     'For how many books you want to generate invoice?',
//                     style: TextStyle(fontSize: 10, color: Colors.black),
//                   ),
//                   decoration: InputDecoration(
//                     contentPadding:
//                     EdgeInsets.symmetric(horizontal: 12, vertical: 15),
//                     enabledBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide(
//                         color: Colors.black, // Border color is black
//                         width: 0.5, // Border width is 0.5px
//                       ),
//                     ),
//                     // Border when the TextField is focused
//                     focusedBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                       borderSide: BorderSide(
//                         color: Theme.of(context)
//                             .primaryColor, // Default color (theme-based)
//                         width: 0.5, // Border width remains 0.5px
//                       ),
//                     ),
//                   ),
//                   items:
//                   <int>[1, 2, 3, 4, 5, 6, 7].map((int valuetype) {
//                     return DropdownMenuItem<int>(
//                       value: valuetype,
//                       child: Text(valuetype.toString()),
//                     );
//                   }).toList(),
//                   onChanged: (newValue) {
//                     setState(() {
//                       selectedCategory = newValue!;
//                     });
//                     _navigateToInvoiceScreen(newValue!);
//                   },
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
// }

//   // void _navigateToInvoiceScreen(int selectedCategory) {
//   //   switch (selectedCategory) {
//   //     case 1:
//   //       Navigator.push(context,
//   //           MaterialPageRoute(builder: (context) => OneBookInvoice(model: BulkModel(), isUpdateMode: false)));
//   //       break;
//   //     case 2:
//   //       Navigator.push(context,
//   //           MaterialPageRoute(builder: (context) => TwoBookInvoice(model: BulkModel(), isUpdateMode: false)));
//   //       break;
//   //   // Add cases for other numbers
//   //     case 3 :
//   //       Navigator.push(context, MaterialPageRoute(builder: (context) => ThreeBookInvoice(model: BulkModel(), isUpdateMode: false
//   //       )));
//   //       break;
//   //     case 4 :
//   //       Navigator.push(context, MaterialPageRoute(builder: (context) =>
//   //    FourBookInvoice(model: BulkModel(), isUpdateMode: false)));
//   //       break;
//   //     case 5 :
//   //       Navigator.push(context, MaterialPageRoute(builder: (context) =>
//   //       FiveBookInvoice(model: BulkModel(), isUpdateMode: false)));
//   //       break;
//   //     case 6 :
//   //       Navigator.push(context, MaterialPageRoute(builder: (context) =>
//   //           SixBookInvoice(model: BulkModel(), isUpdateMode: false)));
//   //       break;
//   //     case 7 :
//   //       Navigator.push(context, MaterialPageRoute(builder: (context) =>
//   //       Invoicer(model: BulkModel(), isUpdateMode: false)));
//   //     default:
//   //     // Handle if there's no matching case
//   //     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Selected Value can't be empty!")));
//   //       break;
//   //   }
//   // }
//   void _navigateToInvoiceScreen(int selectedCategory) {
//     if (widget.isUpdateMode) {
//       switch (selectedCategory) {
//         case 1:
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   OneBookInvoice(model: widget.model, isUpdateMode: true),
//             ),
//           );
//           break;
//         case 2:
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   TwoBookInvoice(model: widget.model, isUpdateMode: true),
//             ),
//           );
//           break;
//         case 3:
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   ThreeBookInvoice(model: widget.model, isUpdateMode: true),
//             ),
//           );
//           break;
//         case 4:
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   FourBookInvoice(model: widget.model, isUpdateMode: true),
//             ),
//           );
//           break;
//         case 5:
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   FiveBookInvoice(model: widget.model, isUpdateMode: true),
//             ),
//           );
//           break;
//         case 6:
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   SixBookInvoice(model: widget.model, isUpdateMode: true),
//             ),
//           );
//           break;
//         case 7:
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   Invoicer(model: widget.model, isUpdateMode: true),
//             ),
//           );
//           break;
//         default:
//           ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//               content: Text("Invalid selection!")));
//           break;
//       }
//     } else {
//       // Non-update mode navigation
//       switch (selectedCategory) {
//         case 1:
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   OneBookInvoice(model: widget.model, isUpdateMode: false),
//             ),
//           );
//           break;
//         case 2:
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   TwoBookInvoice(model: widget.model, isUpdateMode: false),
//             ),
//           );
//           break;
//         case 3:
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   ThreeBookInvoice(model: widget.model, isUpdateMode: false),
//             ),
//           );
//           break;
//         case 4:
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   FourBookInvoice(model: widget.model, isUpdateMode: false),
//             ),
//           );
//           break;
//         case 5:
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   FiveBookInvoice(model: widget.model, isUpdateMode: false),
//             ),
//           );
//           break;
//         case 6:
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   SixBookInvoice(model: widget.model, isUpdateMode: false),
//             ),
//           );
//           break;
//         case 7:
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) =>
//                   Invoicer(model: widget.model, isUpdateMode: false),
//             ),
//           );
//           break;
//         default:
//           ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//               content: Text("Selected Value can't be empty!")));
//           break;
//       }
//     }
//   }

// }