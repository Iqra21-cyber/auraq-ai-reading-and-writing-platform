import 'dart:convert';
import 'dart:math';
import 'package:auraq_publications/key_constants/key_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:intl/intl.dart';
import 'detail_screen.dart';
import 'package:http/http.dart' as http;
import '../../../services/banner.dart';


// class PaymentScreen extends StatefulWidget {
//   final Book book;
//   const PaymentScreen({super.key, required this.book});
//   @override
//   _PaymentScreenState createState() => _PaymentScreenState();
// }
// class _PaymentScreenState extends State<PaymentScreen> {
//   int _selectedMethod = 0;
//   final _formKey = GlobalKey<FormState>();
//   final _cardController = TextEditingController();
//   final _cvvController = TextEditingController();
//   final _phoneController = TextEditingController();
//   final _pinController = TextEditingController();
//   Map<String, dynamic>? paymentIntent;
//   // Add these validation functions
//   bool _isValidPhone(String phone) {
//     return RegExp(r'^03[0-9]{9}$').hasMatch(phone);
//   }
//   bool _isValidPin(String pin) {
//     return pin.length >= 4 && pin.length <= 6;
//   }
//   bool _isValidEmail(String email) {
//     return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
//   }
//   bool _isValidAccount(String account) {
//     return account.length >= 9;
//   }
//   bool _isValidIBAN(String iban) {
//     return iban.length >= 16;
//   }
//   double get _parsedPrice {
//     try {
//       // Remove all non-numeric characters except digits and decimal point
//       String cleanPrice = widget.book.tag.replaceAll(RegExp(r'[^0-9]'), '');
//       return double.parse(cleanPrice);
//     } catch (e) {
//       print("Error parsing price: $e");
//       return 0.0; // Default value or handle error appropriately
//     }
//   }
//   final List<PaymentMethod> _paymentMethods = [
//     PaymentMethod(
//       name: 'JazzCash',
//       icon: Icons.phone_android,
//       color: const Color(0xFFF6851F),
//       fields: {'phone': 'Phone Number', 'pin': 'PIN'},
//     ),
//     PaymentMethod(
//       name: 'EasyPaisa',
//       icon: Icons.phone_iphone,
//       color: const Color(0xFF00A79D),
//       fields: {'phone': 'Phone Number', 'pin': 'PIN'},
//     ),
//     PaymentMethod(
//       name: 'PayPal',
//       icon: Icons.payment,
//       color: const Color(0xFF003087),
//       fields: {'email': 'Email', 'password': 'Password'},
//     ),
//     PaymentMethod(
//       name: 'Bank Transfer',
//       icon: Icons.account_balance,
//       // color: const Color(0xFF2D2F41),
//       color:  Colors.blue,
//       fields: {'account': 'Account Number', 'iban': 'IBAN'},
//     ),
//   ];
//   @override
//   Widget build(BuildContext context) {
//     final currencyFormat = NumberFormat.currency(symbol: 'Rs ', decimalDigits: 0);
//     final price = _parsedPrice;

//     final formattedPrice = currencyFormat.format(_parsedPrice);
//     // final price = widget.book.tag.replaceAll('Rs ', '');

//     return Scaffold(
//       backgroundColor: const Color(0xFF2D2F41),
//       appBar: AppBar(
//         leading: IconButton(onPressed: (){
//           Navigator.pop(context);
//         }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
//         title: const Text('Payment Gateway', style: TextStyle(color: Colors.white),),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             _buildBookCard(currencyFormat, price),
//             const SizedBox(height: 30),
//             _buildPaymentMethods(),
//             const SizedBox(height: 30),
//             _buildPaymentForm(),
//             const SizedBox(height: 30),
//             _buildPayButton(price),
//           ],
//         ),
//       ),
//     );
//   }
//   Widget _buildBookCard(NumberFormat format, double price) {
//     final formattedPrice = format.format(price);
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.purple.withOpacity(0.3),
//             blurRadius: 10,
//             offset: const Offset(0, 5),
//           )
//         ],
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(12),
//                 child: Image.asset(
//                   widget.book.imageUrl,
//                   width: 80,
//                   height: 120,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               const SizedBox(width: 20),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       widget.book.title,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       widget.book.author,
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.8),
//                         fontSize: 16,
//                       ),
//                     ),
//                     const SizedBox(height: 15),
//                     Text(
//                       '$formattedPrice PKR',
//                       style: TextStyle(
//                         color: Colors.amber,
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
//           const Divider(color: Colors.white24),
//           const SizedBox(height: 10),
//           const Text(
//             'Secure Payment Gateway',
//             style: TextStyle(
//               color: Colors.white70,
//               fontSize: 14,
//               fontWeight: FontWeight.w300,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPaymentMethods() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           'Select Payment Method',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         const SizedBox(height: 15),
//         SizedBox(
//           height: 100,
//           child: ListView.separated(
//             scrollDirection: Axis.horizontal,
//             itemCount: _paymentMethods.length,
//             separatorBuilder: (_, __) => const SizedBox(width: 15),
//             itemBuilder: (context, index) {
//               final method = _paymentMethods[index];
//               return GestureDetector(
//                 onTap: () => setState(() => _selectedMethod = index),
//                 child: Container(
//                   width: 120,
//                   padding: const EdgeInsets.all(15),
//                   decoration: BoxDecoration(
//                     color: method.color.withOpacity(
//                         _selectedMethod == index ? 1 : 0.3),
//                     borderRadius: BorderRadius.circular(15),
//                     border: Border.all(
//                       color: _selectedMethod == index
//                           ? Colors.amber
//                           : Colors.transparent,
//                       width: 2,
//                     ),
//                   ),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(method.icon, color: Colors.white, size: 30),
//                       const SizedBox(height: 8),
//                       SizedBox(
//                         width: 110, // Slightly less than container width
//                         child: Text(
//                           method.name,
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontWeight: FontWeight.bold,
//                             fontSize: 14, // Reduced font size
//                           ),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                           textAlign: TextAlign.center,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//   Widget _buildPaymentForm() {
//     final currentMethod = _paymentMethods[_selectedMethod];

//     return Form(
//       key: _formKey,
//       child: Column(
//         children: [
//           ...currentMethod.fields.entries.map((entry) {
//             return Padding(
//               padding: const EdgeInsets.only(bottom: 20),
//               child: TextFormField(
//                 controller: _getController(entry.key),
//                 obscureText: entry.key == 'pin' || entry.key == 'password',
//                 style: const TextStyle(color: Colors.white),
//                 decoration: InputDecoration(
//                   labelText: entry.value,
//                   labelStyle: const TextStyle(color: Colors.white70),
//                   filled: true,
//                   fillColor: Colors.white10,
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(10),
//                     borderSide: BorderSide.none,
//                   ),
//                   prefixIcon: _getFieldIcon(entry.key),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return 'This field is required';
//                   }
//                   return null;
//                 },
//               ),
//             );
//           }).toList(),
//         ],
//       ),
//     );
//   }
//   Icon _getFieldIcon(String key) {
//     switch (key) {
//       case 'phone':
//         return const Icon(Icons.phone, color: Colors.white70);
//       case 'pin':
//         return const Icon(Icons.lock, color: Colors.white70);
//       case 'email':
//         return const Icon(Icons.email, color: Colors.white70);
//       case 'password':
//         return const Icon(Icons.password, color: Colors.white70);
//       default:
//         return const Icon(Icons.payment, color: Colors.white70);
//     }
//   }

//   TextEditingController _getController(String key) {
//     switch (key) {
//       case 'phone':
//         return _phoneController;
//       case 'pin':
//         return _pinController;
//       case 'email':
//         return _cardController;
//       case 'password':
//         return _cvvController;
//       default:
//         return _cardController;
//     }
//   }

//   // Update the pay button method
//   Widget _buildPayButton(double price) {
//     final formattedPrice = NumberFormat.currency(symbol: 'Rs ', decimalDigits: 0).format(price);

//     return SizedBox(
//       width: double.infinity,
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: Colors.amber,
//           padding: const EdgeInsets.symmetric(vertical: 18),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(15),
//           ),
//         ),
//         onPressed: _processPayment,
//         child: Text(
//           'Pay $formattedPrice PKR',
//           style: const TextStyle(
//             color: Colors.black,
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }

//   void _processPayment() async {
//     if (_parsedPrice <= 0) {
//       showDialog(
//           context: context,
//           builder: (context) => AlertDialog(
//             title: Text('Invalid Price'),
//             content: Text('Could not process payment due to invalid pricing'),
//             actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('OK'))],
//           )
//       );

//       return;
//     }
//     if (_formKey.currentState!.validate()) {
//       // Simulate payment processing
//       showDialog(

//         context: context,
//         barrierDismissible: false,
//         builder: (context) => const Center(
//           child: CircularProgressIndicator(color: Colors.amber),
//         ),
//       );

//       // Simulate API call delay
//       await Future.delayed(const Duration(seconds: 2));

//       Navigator.pop(context); // Close loading dialog

//       // Show success dialog
//       showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//           backgroundColor: Colors.white,
//           title: const Text('Payment Successful'),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               GestureDetector(
//                 onTap: (){
//                   makePayment();
//                 },
//                 child: const Icon(Icons.check_circle,
//                     color: Colors.green, size: 60),
//               ),
//               const SizedBox(height: 20),
//               Text(
//                 ' ${widget.book.tag} transferred to:\n'
//                     'JazzCash Account:\n+92 320 7539323\n'
//                     'Account Holder: Usman Khalid',
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(fontSize: 16),
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 // Navigator.popUntil(context, (route) => route.isFirst);
//                 Navigator.pop(context);
//               },
//               child: const Text('Cancel', style: TextStyle(),),
//             ),
//             TextButton(
//               onPressed: () {
//                 // Navigator.popUntil(context, (route) => route.isFirst);
//                 Navigator.pop(context);
//                 Navigator.pop(context);
//               },
//               child: const Text('Confirm'),
//             ),
//           ],
//         ),
//       );
//     }
//   }
// // void _processPayment() async {
// //   if (_formKey.currentState!.validate()) {
// //     final method = _paymentMethods[_selectedMethod];
// //     String? errorMessage;
// //
// //     // Method-specific validation
// //     switch (method.name) {
// //       case 'JazzCash':
// //       case 'EasyPaisa':
// //         if (!_isValidPhone(_phoneController.text)) {
// //           errorMessage = 'Invalid phone number (03XXXXXXXXX)';
// //         } else if (!_isValidPin(_pinController.text)) {
// //           errorMessage = 'PIN must be 4-6 digits';
// //         }
// //         break;
// //       case 'PayPal':
// //         if (!_isValidEmail(_cardController.text)) {
// //           errorMessage = 'Invalid email address';
// //         } else if (_cvvController.text.isEmpty) {
// //           errorMessage = 'Password required';
// //         }
// //         break;
// //       case 'Bank Transfer':
// //         if (!_isValidAccount(_phoneController.text)) {
// //           errorMessage = 'Invalid account number';
// //         } else if (!_isValidIBAN(_pinController.text)) {
// //           errorMessage = 'Invalid IBAN number';
// //         }
// //         break;
// //     }
// //
// //     if (errorMessage != null) {
// //       showDialog(
// //         context: context,
// //         builder: (context) => AlertDialog(
// //           title: Text('Validation Error'),
// //           content: Text(errorMessage!),
// //           actions: [
// //             TextButton(
// //               onPressed: () => Navigator.pop(context),
// //               child: Text('OK'),
// //             )
// //           ],
// //         ),
// //       );
// //       return;
// //     }
// //
// //     // Show processing indicator
// //     showDialog(
// //       context: context,
// //       barrierDismissible: false,
// //       builder: (context) => Center(
// //         child: CircularProgressIndicator(color: Colors.amber),
// //       ),
// //     );
// //
// //     // Simulate payment processing
// //     await Future.delayed(Duration(seconds: 2));
// //     Navigator.pop(context); // Close loading
// //
// //     // Show success dialog
// //     showDialog(
// //       context: context,
// //       builder: (context) => AlertDialog(
// //         title: Text('Payment Successful'),
// //         content: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             Icon(Icons.check_circle, color: Colors.green, size: 60),
// //             SizedBox(height: 20),
// //             Text(
// //               'Rs ${_parsedPrice.toStringAsFixed(0)} successfully transferred to:\n'
// //                   'JazzCash Account: +92 320 7539323\n'
// //                   'Account Holder: Usman Khalid',
// //               textAlign: TextAlign.center,
// //               style: TextStyle(fontSize: 16),
// //             ),
// //             SizedBox(height: 10),
// //             Text(
// //               'Transaction ID: ${DateTime.now().millisecondsSinceEpoch}',
// //               style: TextStyle(fontSize: 12, color: Colors.grey),
// //             ),
// //           ],
// //         ),
// //         actions: [
// //           TextButton(
// //             onPressed: () {
// //               Navigator.popUntil(context, (route) => route.isFirst);
// //             },
// //             child: Text('OK'),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
//   Future<void> makePayment() async{
//     try{
//       paymentIntent = await createPaymentIntent('1000','PKR');
//       await Stripe.instance.initPaymentSheet(paymentSheetParameters: SetupPaymentSheetParameters(
//           customFlow: true,
//           merchantDisplayName: 'Usman Khalid',
//           paymentIntentClientSecret: paymentIntent!['client_secret'],
//           googlePay: const PaymentSheetGooglePay(
//             merchantCountryCode: 'PK',
//             currencyCode: 'PKR',
//             testEnv: true,
//           )
//       ));
//       await displayPaymentSheet();
//     }catch(e){

//     }
//   }

//   createPaymentIntent(String amount, String currency) async{
//     try{
//       Map<String, dynamic> body = {
//         'currency' : currency,
//         'amount': ((int.parse(amount)) * 100).toString(),
//         'payment_method_types[]' : 'card',
//       };
//       var response = await http.post(
//           Uri.parse('https://api.stripe.com/v1/payment_intents'),
//           body: body,
//           headers: {
//             'Authorization': 'Bearer ${secret_key}',
//             'Content-Type': 'application/x-www-form-urlencoded'
//           });

//       return jsonDecode(response.body);

//     }catch(e){
//       print(e.toString());
//     }
//   }

//   displayPaymentSheet() async {
//     try{
//       await Stripe.instance.presentPaymentSheet().then((value) async{
//         await Stripe.instance.confirmPaymentSheetPayment();
//       });
//       paymentIntent = null;

//     } on StripeException catch(e){
//       print(e.toString());
//     }

//     catch(e){
//       print(e.toString());
//     }
//   }


// }
class PaymentScreen extends StatefulWidget {
  final Book book;
  const PaymentScreen({super.key, required this.book});
  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}
class _PaymentScreenState extends State<PaymentScreen> {
  int _selectedMethod = 0;
  final _formKey = GlobalKey<FormState>();
  final _cardController = TextEditingController();
  final _cvvController = TextEditingController();
  final _phoneController = TextEditingController();
  final _pinController = TextEditingController();
  Map<String, dynamic>? paymentIntent;
  // Add these validation functions
  bool _isValidPhone(String phone) {
    return RegExp(r'^03[0-9]{9}$').hasMatch(phone);
  }
  bool _isValidPin(String pin) {
    return pin.length >= 4 && pin.length <= 6;
  }
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
  bool _isValidAccount(String account) {
    return account.length >= 9;
  }
  bool _isValidIBAN(String iban) {
    return iban.length >= 16;
  }
  double get _parsedPrice {
    try {
      // Remove all non-numeric characters except digits and decimal point
      String cleanPrice = widget.book.tag.replaceAll(RegExp(r'[^0-9]'), '');
      return double.parse(cleanPrice);
    } catch (e) {
      print("Error parsing price: $e");
      return 0.0; // Default value or handle error appropriately
    }
  }
  final List<PaymentMethod> _paymentMethods = [
    PaymentMethod(
      name: 'JazzCash',
      icon: Icons.phone_android,
      color: const Color(0xFFF6851F),
      fields: {'phone': 'Phone Number', 'pin': 'PIN'},
    ),
    PaymentMethod(
      name: 'EasyPaisa',
      icon: Icons.phone_iphone,
      color: const Color(0xFF00A79D),
      fields: {'phone': 'Phone Number', 'pin': 'PIN'},
    ),
    PaymentMethod(
      name: 'PayPal',
      icon: Icons.payment,
      color: const Color(0xFF003087),
      fields: {'email': 'Email', 'password': 'Password'},
    ),
    PaymentMethod(
      name: 'Bank Transfer',
      icon: Icons.account_balance,
      // color: const Color(0xFF2D2F41),
      color:  Colors.blue,
      fields: {'account': 'Account Number', 'iban': 'IBAN'},
    ),
  ];
  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(symbol: 'Rs ', decimalDigits: 0);
    final price = _parsedPrice;

    final formattedPrice = currencyFormat.format(_parsedPrice);
    // final price = widget.book.tag.replaceAll('Rs ', '');

    return Scaffold(
      backgroundColor: const Color(0xFF2D2F41),
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
        title: const Text('Payment Gateway', style: TextStyle(color: Colors.white),),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildBookCard(currencyFormat, price),
            const SizedBox(height: 30),
            _buildPaymentMethods(),
            const SizedBox(height: 30),
            _buildPaymentForm(),
            const SizedBox(height: 30),
            _buildPayButton(price),
          ],
        ),
      ),
    );
  }
  Widget _buildBookCard(NumberFormat format, double price) {
    final formattedPrice = format.format(price);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  widget.book.imageUrl,
                  width: 80,
                  height: 120,
                  fit: BoxFit.fill,
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.book.title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.book.author,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      '$formattedPrice PKR',
                      style: TextStyle(
                        color: Colors.amber,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Divider(color: Colors.white24),
          const SizedBox(height: 10),
          const Text(
            'Secure Payment Gateway',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethods() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Select Payment Method',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 100,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _paymentMethods.length,
            separatorBuilder: (_, __) => const SizedBox(width: 15),
            itemBuilder: (context, index) {
              final method = _paymentMethods[index];
              return GestureDetector(
                onTap: () => setState(() => _selectedMethod = index),
                child: Container(
                  width: 120,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: method.color.withOpacity(
                        _selectedMethod == index ? 1 : 0.3),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: _selectedMethod == index
                          ? Colors.amber
                          : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(method.icon, color: Colors.white, size: 30),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: 110, // Slightly less than container width
                        child: Text(
                          method.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14, // Reduced font size
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
  Widget _buildPaymentForm() {
    final currentMethod = _paymentMethods[_selectedMethod];

    return Form(
      key: _formKey,
      child: Column(
        children: [
          ...currentMethod.fields.entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: TextFormField(
                controller: _getController(entry.key),
                obscureText: entry.key == 'pin' || entry.key == 'password',
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: entry.value,
                  labelStyle: const TextStyle(color: Colors.white70),
                  filled: true,
                  fillColor: Colors.white10,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: _getFieldIcon(entry.key),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'This field is required';
                  }
                  return null;
                },
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
  Icon _getFieldIcon(String key) {
    switch (key) {
      case 'phone':
        return const Icon(Icons.phone, color: Colors.white70);
      case 'pin':
        return const Icon(Icons.lock, color: Colors.white70);
      case 'email':
        return const Icon(Icons.email, color: Colors.white70);
      case 'password':
        return const Icon(Icons.password, color: Colors.white70);
      default:
        return const Icon(Icons.payment, color: Colors.white70);
    }
  }

  TextEditingController _getController(String key) {
    switch (key) {
      case 'phone':
        return _phoneController;
      case 'pin':
        return _pinController;
      case 'email':
        return _cardController;
      case 'password':
        return _cvvController;
      default:
        return _cardController;
    }
  }

  Widget _buildPayButton(double price) {
    final currencyFormat = NumberFormat.currency(symbol: 'Rs ', decimalDigits: 0);
    final formattedPrice = currencyFormat.format(price);

    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.amber,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: () async {
          if (_formKey.currentState!.validate()) {
            await makePayment();
          } else {
            // ScaffoldMessenger.of(context).showSnackBar(
            //   const SnackBar(content: Text("Please complete the form correctly")),
            // );
            BannerService().showBanner(context, "Please complete the form correctly");
          }
        },
        child: Text(
          'Pay $formattedPrice PKR',
          style: const TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }




  void _processPayment() async {
    if (_parsedPrice <= 0) {
      showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Invalid Price'),
            content: Text('Could not process payment due to invalid pricing'),
            actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('OK'))],
          )
      );

      return;
    }
    if (_formKey.currentState!.validate()) {
      // Simulate payment processing
      showDialog(

        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(
          child: CircularProgressIndicator(color: Colors.amber),
        ),
      );

      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 2));

      Navigator.pop(context); // Close loading dialog

      // Show success dialog
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Colors.white,
          title: const Text('Payment Successful'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: (){
                  makePayment();
                },
                child: const Icon(Icons.check_circle,
                    color: Colors.green, size: 60),
              ),
              const SizedBox(height: 20),
              Text(
                ' ${widget.book.tag} transferred to:\n'
                    'JazzCash Account:\n+92 320 7539323\n'
                    'Account Holder: Usman Khalid',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                // Navigator.popUntil(context, (route) => route.isFirst);
                Navigator.pop(context);
              },
              child: const Text('Cancel', style: TextStyle(),),
            ),
            TextButton(
              onPressed: () {
                // Navigator.popUntil(context, (route) => route.isFirst);
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Confirm'),
            ),
          ],
        ),
      );
    }
  }
// void _processPayment() async {
//   if (_formKey.currentState!.validate()) {
//     final method = _paymentMethods[_selectedMethod];
//     String? errorMessage;
//
//     // Method-specific validation
//     switch (method.name) {
//       case 'JazzCash':
//       case 'EasyPaisa':
//         if (!_isValidPhone(_phoneController.text)) {
//           errorMessage = 'Invalid phone number (03XXXXXXXXX)';
//         } else if (!_isValidPin(_pinController.text)) {
//           errorMessage = 'PIN must be 4-6 digits';
//         }
//         break;
//       case 'PayPal':
//         if (!_isValidEmail(_cardController.text)) {
//           errorMessage = 'Invalid email address';
//         } else if (_cvvController.text.isEmpty) {
//           errorMessage = 'Password required';
//         }
//         break;
//       case 'Bank Transfer':
//         if (!_isValidAccount(_phoneController.text)) {
//           errorMessage = 'Invalid account number';
//         } else if (!_isValidIBAN(_pinController.text)) {
//           errorMessage = 'Invalid IBAN number';
//         }
//         break;
//     }
//
//     if (errorMessage != null) {
//       showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//           title: Text('Validation Error'),
//           content: Text(errorMessage!),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: Text('OK'),
//             )
//           ],
//         ),
//       );
//       return;
//     }
//
//     // Show processing indicator
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) => Center(
//         child: CircularProgressIndicator(color: Colors.amber),
//       ),
//     );
//
//     // Simulate payment processing
//     await Future.delayed(Duration(seconds: 2));
//     Navigator.pop(context); // Close loading
//
//     // Show success dialog
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text('Payment Successful'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Icon(Icons.check_circle, color: Colors.green, size: 60),
//             SizedBox(height: 20),
//             Text(
//               'Rs ${_parsedPrice.toStringAsFixed(0)} successfully transferred to:\n'
//                   'JazzCash Account: +92 320 7539323\n'
//                   'Account Holder: Usman Khalid',
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 16),
//             ),
//             SizedBox(height: 10),
//             Text(
//               'Transaction ID: ${DateTime.now().millisecondsSinceEpoch}',
//               style: TextStyle(fontSize: 12, color: Colors.grey),
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.popUntil(context, (route) => route.isFirst);
//             },
//             child: Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }
// }


  Future<void> makePayment() async {
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator(color: Colors.amber)),
      );

      // Stripe requires amount in paisa (e.g., Rs 1400 = 140000)
      final amount = (_parsedPrice * 100).round().toString();

      paymentIntent = await createPaymentIntent(amount, 'PKR');

      Navigator.pop(context); // Close loading dialog

      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          merchantDisplayName: 'Usman Khalid',
          paymentIntentClientSecret: paymentIntent!['client_secret'],
          googlePay: const PaymentSheetGooglePay(
            merchantCountryCode: 'PK',
            currencyCode: 'PKR',
            testEnv: true,
          ),
        ),
      );

      await Stripe.instance.presentPaymentSheet();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Payment successful")),
      );

      paymentIntent = null;
    } on StripeException catch (e) {
      Navigator.pop(context); // Close dialog if open
      
      BannerService().showBanner(context, '${widget.book.tag} transferred to:\n'
      'Meezan Bank:\n14060105801600\n'
      'Account Holder: Usman Khalid');
    } catch (e) {
      Navigator.pop(context); // Close dialog if open
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Payment failed. Please try again.")),
      );
      print('Error: $e');
    }
  }


  Future<Map<String, dynamic>?> createPaymentIntent(String amount, String currency) async {
    try {
      Map<String, dynamic> body = {
        'currency': currency,
        'amount': amount,
        'payment_method_types[]': 'card',
      };

      var response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        body: body,
        headers: {
          'Authorization': 'Bearer $secret_key',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );

      return jsonDecode(response.body);
    } catch (e) {
      print('createPaymentIntent error: $e');
      return null;
    }
  }





  displayPaymentSheet() async {
    try{
      await Stripe.instance.presentPaymentSheet().then((value) async{
        await Stripe.instance.confirmPaymentSheetPayment();
      });
      paymentIntent = null;

    } on StripeException catch(e){
      print(e.toString());
    }

    catch(e){
      print(e.toString());
    }
  }


}
class PaymentMethod {
  final String name;
  final IconData icon;
  final Color color;
  final Map<String, String> fields;

  PaymentMethod({
    required this.name,
    required this.icon,
    required this.color,
    required this.fields,
  });
}