import 'dart:io';
import 'package:auraq_publications/model/user_model_chat.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import '../../../model/bulk_model.dart';
import '../../../services/calculator_services.dart';
import '../upload_file_services/upload_image_bookcollection.dart';
import 'authors_profile.dart';

class AuthorRegistrationForm extends StatefulWidget {
  final BulkModel model;
  final bool isUpdateMode;
    final UserModelChat userModel;
  final User firebaseUser;

  const AuthorRegistrationForm({super.key, required this.model, required this.isUpdateMode, required this.userModel, required this.firebaseUser});



  @override
  State<AuthorRegistrationForm> createState() => _AuthorRegistrationFormState();
}

class _AuthorRegistrationFormState extends State<AuthorRegistrationForm> {
  TextEditingController nameController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController titleController = TextEditingController();
  TextEditingController pageController = TextEditingController();
  TextEditingController aboutBookController = TextEditingController();
  TextEditingController aboutAuthorController = TextEditingController();
  TextEditingController commentsController = TextEditingController();
  bool isLoading = false;
  File? selectedFileAuthor;
  String? selectedCategory;

  @override
  void initState() {
    super.initState();
    if (widget.isUpdateMode == true) {
      nameController =
          TextEditingController(text: widget.model.authorName.toString());
      numberController =
          TextEditingController(text: widget.model.authorNumber.toString());
      emailController =
          TextEditingController(text: widget.model.authorEmail.toString());
      cityController =
          TextEditingController(text: widget.model.authorCity.toString());
      titleController =
          TextEditingController(text: widget.model.bookName.toString());
      pageController =
          TextEditingController(text: widget.model.pages.toString());
      aboutBookController =
          TextEditingController(text: widget.model.aboutBook.toString());
      aboutAuthorController =
          TextEditingController(text: widget.model.aboutAuthor.toString());
      commentsController =
          TextEditingController(text: widget.model.reviews.toString());
      selectedCategory = widget.model.language!.toString();
    }
  }

  final customFormatter = FilteringTextInputFormatter.allow(
    RegExp(r'[0-9\s+]+'), // Allows digits, spaces, and the '+' sign
  );

  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: isLoading,
      child: Scaffold(
        appBar: AppBar(
          title: Padding(
            padding: const EdgeInsets.only(top: 4.8),
            child: Text(
              "Author's Registration Form",
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.w600, color: Colors.black),
            ),
          ),
          centerTitle: true,
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
                
                // Navigator.push(context,
                //     MaterialPageRoute(builder: (context) => NavigationScreen()));
              
              },
              icon: Icon(
                Icons.arrow_back,
                size: 27,
              )),
        ),
        body: getBody(context),
      ),
    );
  }

  Widget getBody(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 30,
              ),
              if (widget.isUpdateMode == true)
                Center(
                  child: InkWell(
                      onTap: () {
                        getImage();
                      },
                      child: selectedFileAuthor == null
                          ? Center(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(70),

                                child: CachedNetworkImage(
                                  width: 140,
                                  height: 140,
                                  imageUrl: widget.model.productImage.toString(),
                                  fit: BoxFit.fill,
                                  placeholder: (context, url) => Image.asset(
                                    'assets/images/profileImg.png',
                                    fit: BoxFit.cover,
                                    width: 140,
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Image.asset(
                                    'assets/images/profileImg.png',
                                    fit: BoxFit.cover,
                                    width: 140,
                                  ),
                                ),
                              ),
                            )
                          : Center(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(70),
                                child: Image.file(
                                  selectedFileAuthor!,
                                  width: 140,
                                  height: 140,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            )),
                )
              else
                Center(
                  child: InkWell(
                    onTap: () {
                      getImage();
                    },
                    child: selectedFileAuthor == null
                        ? Container(
                            height: 140,
                            width: 140,
                            decoration: BoxDecoration(
                                // border: Border.all(color: Colors.white, width: 1),
                                // borderRadius: BorderRadius.circular(20),
                                color: Colors.blue,
                                shape: BoxShape.circle),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.upload,
                                    color: Colors.white,
                                    size: 38,
                                  ),
                                  SizedBox(
                                    height: 4,
                                  ),
                                  Text(
                                    'Upload Image',
                                    style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold),
                                  )
                                ],
                              ),
                            ),
                          )
                        : Center(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(70),
                              child: Image.file(
                                selectedFileAuthor!,
                                width: 140,
                                height: 140,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                  ),
                ),
              SizedBox(
                height: 30,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Text(
                  "Author's Name",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
              SizedBox(
                height: 7,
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
                      hintText: 'Your Full Name',
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),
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
                child: Text(
                  "Contact Number",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
              SizedBox(
                height: 7,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  height: 38,
                  child: TextField(
                    // keyboardType: TextInputType.phone,
                    // inputFormatters: [customFormatter],
                    keyboardType: TextInputType.multiline,
                    controller: numberController,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      hintText: "+92 300 1234567",
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.phone_android_outlined,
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
                child: Text(
                  "Email Address",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
              SizedBox(
                height: 7,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  height: 38,
                  child: TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      hintText: "Your Valid Email",
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.email,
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
                child: Text(
                  "City",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
              SizedBox(
                height: 7,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  height: 38,
                  child: TextField(
                    controller: cityController,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      hintText: "Which city you are from",
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.location_on_outlined,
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
                child: Text(
                  "Book Title",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
              SizedBox(
                height: 7,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  height: 38,
                  child: TextField(
                    controller: titleController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      hintText: "Title of your book",
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.title,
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
                child: Text(
                  "Number of pages",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
              SizedBox(
                height: 7,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  height: 38,
                  child: TextField(
                    controller: pageController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      hintText: "123",
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.menu_book,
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
                child: Text(
                  "Language",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
              SizedBox(
                height: 7,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  height: 38,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(0),
                  ),
                  child: DropdownButtonFormField<String>(
                    value: selectedCategory,
                    hint: Text(
                      'Language',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    decoration: InputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Colors.black, // Initial border color is black
                          width: 0.5, // Border width is 0.5px
                        ),
                      ),
                      // Border when the dropdown is focused
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(0),
                        borderSide: BorderSide(
                          color: Theme.of(context)
                              .primaryColor, // Default focused color
                          width: 0.5, // Border width is still 0.5px
                        ),
                      ),
                    ),
                    items: <String>['English', 'Urdu'].map((String valuetype) {
                      return DropdownMenuItem<String>(
                        value: valuetype,
                        child: Text(valuetype.toString()),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        selectedCategory = newValue!;
                      });
                    },
                  ),
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Text(
                  "About Book",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
              SizedBox(
                height: 7,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  height: 130,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.black, width: 0.5)),
                  child: TextField(
                    controller: aboutBookController,
                    keyboardType: TextInputType.multiline,
                    maxLines: null,
                    // Allows text to wrap and go to the next line
                    minLines: 1,
                    decoration: InputDecoration(
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                        hintText: "Tell us something about your book",
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        prefixIcon: Container(
                            width: 24,
                            height: 24,
                            child: Icon(
                              Icons.info_outline,
                              color: Colors.grey,
                            )),
                        border: InputBorder.none),
                  ),
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Text(
                  "About Author",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
              SizedBox(
                height: 7,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  height: 130,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.black, width: 0.5)),
                  child: TextField(
                    controller: aboutAuthorController,
                    keyboardType: TextInputType.multiline,
                    maxLines: null,
                    // Allows text to wrap and go to the next line
                    minLines: 1,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                      hintText: "Tell us something about yourself",
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      prefixIcon: Container(
                          width: 24,
                          height: 24,
                          child: Icon(
                            Icons.person,
                            color: Colors.grey,
                          )),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 24,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Text(
                  "Comments",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black),
                ),
              ),
              SizedBox(
                height: 7,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.black, width: 0.5)),
                  height: 130,
                  child: TextField(
                    controller: commentsController,
                    keyboardType: TextInputType.multiline,
                    maxLines: null,
                    // Allows text to wrap and go to the next line
                    minLines: 1,
                    // Ensures the TextField starts with a single line
                    decoration: InputDecoration(
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                        hintText: "We welcome your valuable comments",
                        hintStyle: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        prefixIcon: Container(
                            width: 24,
                            height: 24,
                            child: Icon(
                              Icons.reviews_outlined,
                              color: Colors.grey,
                            )),
                        border: InputBorder.none),
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 26),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (nameController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text("Author's name can not be empty")));
                        return;
                      }
                      if (numberController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text("Contact number can not be empty")));
                        return;
                      }
                      if (emailController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Email can not be empty')));
                        return;
                      }
                      if (cityController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('City can not be empty')));
                        return;
                      }
                      if (titleController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Title can not be empty')));
                        return;
                      }
                      if (pageController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('Number of pages can not be empty')));
                        return;
                      }
                      if (selectedCategory == null) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('Language can not be empty')));
                        return;
                      }
                      if (aboutBookController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('About book can not be empty')));
                        return;
                      }
                      if (aboutAuthorController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('About author can not be empty')));
                        return;
                      }
                      if (commentsController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                            content: Text('Comments can not be empty')));
                        return;
                      }
                      try {
                        isLoading = true;
                        setState(() {});

                        if (widget.isUpdateMode) {
                          await UploadFileServicesbookCollection()
                              .getUrl(context, selectedFileAuthor)
                              .then((value) async {
                            await CalculatorServices().updateAuthorForm(
                              BulkModel(
                                  docId: widget.model.docId.toString(),
                                  authorNumber: int.parse(
                                      numberController.text.toString()),
                                  authorName: nameController.text.toString(),
                                  authorEmail: emailController.text.toString(),
                                  productImage: value == ""
                                      ? widget.model.productImage
                                      : value,
                                  authorCity: cityController.text.toString(),
                                  bookName: titleController.text.toString(),
                                  pages: double.parse(
                                      pageController.text.toString()),
                                  aboutBook:
                                      aboutBookController.text.toString(),
                                  aboutAuthor:
                                      aboutAuthorController.text.toString(),
                                  reviews: commentsController.text.toString(),
                                  userID: FirebaseAuth.instance.currentUser!.uid
                                      .toString(),
                                  language: selectedCategory.toString()),
                            );
                          }).then((value) {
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
                                                'Form has been updated successfully!',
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
                                            padding:
                                                const EdgeInsets.only(top: 38),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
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
                                                                  AuthorsProfile(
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
                          await UploadFileServicesbookCollection()
                              .getUrl(context, selectedFileAuthor)
                              .then((value) async {
                            await CalculatorServices().createNewAuthorForm(
                              BulkModel(
                                  docId: widget.model.docId.toString(),
                                  authorNumber: int.parse(
                                      numberController.text.toString()),
                                  authorName: nameController.text.toString(),
                                  authorEmail: emailController.text.toString(),
                                  productImage: value,
                                  authorCity: cityController.text.toString(),
                                  bookName: titleController.text.toString(),
                                  pages: double.parse(
                                      pageController.text.toString()),
                                  aboutBook:
                                      aboutBookController.text.toString(),
                                  aboutAuthor:
                                      aboutAuthorController.text.toString(),
                                  reviews: commentsController.text.toString(),
                                  userID: FirebaseAuth.instance.currentUser!.uid
                                      .toString(),
                                  language: selectedCategory.toString()),
                            );
                          }).then((value) {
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
                                                'Form has been added successfully!',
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
                                            padding:
                                                const EdgeInsets.only(top: 38),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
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
                                                                  AuthorsProfile(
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
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(e.toString())));
                      }
                    },
                    child: Ink(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              Color(0xff6a11cb),
                              Color(0xff2575fc),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.centerRight),
                        borderRadius: BorderRadius.circular(12),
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
                                      Icons.account_box_rounded,
                                      color: Colors.white,
                                    ),
                              SizedBox(
                                width: 8,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 3.7),
                                child: Text(
                                  widget.isUpdateMode == true
                                      ? 'EDIT FORM'
                                      : 'SUBMIT FORM',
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
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }

  getImage() {
    ImagePicker _imagePicker = ImagePicker();
    _imagePicker.pickImage(source: ImageSource.gallery).then((value) {
      selectedFileAuthor = File(value!.path);
      setState(() {});
    });
  }
}
