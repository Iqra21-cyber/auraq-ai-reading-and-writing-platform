import 'package:auraq_publications/model/user_model_chat.dart';
import 'package:auraq_publications/presentation/views/bottom_navigation_bar/bottom_navigation_bar.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../model/bulk_model.dart';
import '../../../services/calculator_services.dart';
import 'author_registration_form.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthorsProfile extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const AuthorsProfile({
    super.key,
    required this.userModel,
    required this.firebaseUser,
  });
  @override
  State<AuthorsProfile> createState() => _AuthorsProfileState();
}

class _AuthorsProfileState extends State<AuthorsProfile> {
  final TextEditingController _searchController = TextEditingController();
  bool isSearching = false;
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        title: isSearching
            ? TextField(
                onSubmitted: (value) {
                  setState(() {
                    searchQuery = value;
                    isSearching = false;
                  });
                },
                controller: _searchController,
                decoration: InputDecoration(
                  border: InputBorder.none,

                  hintText: "Enter Author's name",
                ),
              )
            : Padding(
                padding: const EdgeInsets.only(top: 4.8),
                child: Text(
                  "Author's Profile",
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff1E1A15),
                  ),
                ),
              ),
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => NavigationScreen(
                  userModel: widget.userModel,
                  firebaseUser: widget.firebaseUser,
                ),
              ),
            );
          },
          icon: Icon(Icons.arrow_back, color: Colors.black),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(isSearching ? Icons.close : Icons.search),
            color: Colors.black,
            onPressed: () {
              setState(() {
                isSearching = !isSearching;
                if (!isSearching) _searchController.clear();
              });
            },
          ),
        ],
      ),
      // body: _getBody(context),
      body: Container(
        color: Colors.white,
        child: Column(children: [Expanded(child: _getBody(context))]),
      ),
    );
  }

  Widget _getBody(BuildContext context) {
    return StreamProvider<List<BulkModel>?>.value(
      value: CalculatorServices().getAllAuthorsForms(
        FirebaseAuth.instance.currentUser!.uid.toString(),
      ),
      initialData: null,
      builder: (context, child) {
        final authorsForms = context
            .watch<List<BulkModel>?>(); // Watch nullable type
        // Show loader while data is loading
        if (authorsForms == null) {
          return _buildColorfulLoader();
        }

        List<BulkModel> filteredAuthorsForm = authorsForms.where((authorsList) {
          return authorsList.authorName?.toLowerCase().contains(
                searchQuery.toLowerCase(),
              ) ??
              false;
        }).toList();

        if (filteredAuthorsForm.isEmpty) {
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
                child: Text(
                  'No profile found',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          );
        }

        return Expanded(
          child: ListView.builder(
            itemCount: filteredAuthorsForm.length,
            itemBuilder: (context, i) {
              BulkModel authorsList = filteredAuthorsForm[i];

              return Container(
                width: double.infinity,
                padding: EdgeInsets.only(top: 10, bottom: 10),
                decoration: BoxDecoration(color: Colors.white),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(70),
                        child: CachedNetworkImage(
                          width: 140,
                          height: 140,
                          imageUrl: authorsList.productImage.toString(),
                          fit: BoxFit.fill,
                          placeholder: (context, url) => Image.asset(
                            'assets/images/profileImg.png',
                            fit: BoxFit.cover,
                            width: 140,
                          ),
                          errorWidget: (context, url, error) => Image.asset(
                            'assets/images/profileImg.png',
                            fit: BoxFit.cover,
                            width: 140,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Center(
                      child: Text(
                        authorsList.authorName.toString(),
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 3,
                        ),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xffF7F8FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/profileicon.png',
                              color: Color(0xff323232),
                              width: 22,
                              height: 22,
                            ),
                            SizedBox(width: 5),
                            SelectableText(
                              "Author's Name : ",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff1E1A15),
                              ),
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: SelectableText(
                                      authorsList.authorName.toString(),
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.blueAccent,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 3,
                        ),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xffF7F8FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/mobileicon.png',
                              color: Color(0xff323232),
                              width: 24,
                              height: 24,
                            ),
                            SizedBox(width: 5),
                            SelectableText(
                              "Contact Number : ",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff1E1A15),
                              ),
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: SelectableText(
                                      authorsList.authorNumber.toString(),
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.blueAccent,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 3,
                        ),

                        decoration: BoxDecoration(
                          color: Color(0xffF7F8FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/images/emailicon.png",
                              width: 24,
                              height: 24,
                              color: Color(0xff323232),
                            ),

                            SizedBox(width: 5),
                            Padding(
                              padding: const EdgeInsets.only(top: 1.7),
                              child: SelectableText(
                                "Email : ",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xff1E1A15),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: SelectableText(
                                      authorsList.authorEmail.toString(),
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.blueAccent,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      textAlign: TextAlign.start,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 3,
                        ),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xffF7F8FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/location.png',
                              width: 24,
                              color: Color(0xff323232),
                              height: 24,
                            ),
                            SizedBox(width: 5),
                            SelectableText(
                              "Author's City : ",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff1E1A15),
                              ),
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: SelectableText(
                                      authorsList.authorCity.toString(),
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.blueAccent,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 3,
                        ),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xffF7F8FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/bookicon.png',
                              width: 24,
                              height: 24,
                              color: Color(0xff323232),
                            ),
                            SizedBox(width: 5),
                            SelectableText(
                              "Book Name : ",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff1E1A15),
                              ),
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: SelectableText(
                                      authorsList.bookName.toString(),
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.blueAccent,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 3,
                        ),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xffF7F8FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/bookpage.png',
                              width: 24,
                              height: 24,
                              color: Color(0xff323232),
                            ),
                            SizedBox(width: 5),
                            SelectableText(
                              "Book Pages : ",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff1E1A15),
                              ),
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: SelectableText(
                                      NumberFormat(
                                        "#,##0",
                                      ).format(authorsList.pages!),
                                      // authorsList.pages!.toStringAsFixed(0),
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.blueAccent,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xffF7F8FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/images/language.png',
                              width: 22,
                              height: 22,
                              color: Color(0xff323232),
                            ),
                            SizedBox(width: 5),
                            SelectableText(
                              "Language : ",
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff1E1A15),
                              ),
                            ),
                            Expanded(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: SelectableText(
                                      authorsList.language.toString(),
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: Colors.blueAccent,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 3,
                        ),

                        decoration: BoxDecoration(
                          color: Color(0xffF7F8FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/images/bookpage.png',
                                color: Color(0xff323232),
                                width: 24,
                                height: 24,
                              ),
                              SizedBox(width: 5),
                              SelectableText(
                                "About Book ",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xff1E1A15),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 12,
                        ),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xffF7F8FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: SelectableText(
                            authorsList.aboutBook.toString(),
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.blueAccent,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 3,
                        ),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xffF7F8FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                'assets/images/profileicon.png',
                                color: Color(0xff323232),
                                width: 22,
                                height: 22,
                              ),
                              SizedBox(width: 5),
                              SelectableText(
                                "About Author ",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xff1E1A15),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 12,
                        ),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xffF7F8FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: SelectableText(
                            authorsList.aboutAuthor.toString(),
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.blueAccent,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xffF7F8FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: Image.asset(
                                  'assets/images/commentsicon.png',
                                  width: 24,
                                  height: 24,
                                  color: Color(0xff323232),
                                ),
                              ),
                              SizedBox(width: 5),

                              SelectableText(
                                "Author's Comment",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xff1E1A15),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 18),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 12,
                        ),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xffF7F8FA),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: SelectableText(
                            authorsList.reviews.toString(),
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.blueAccent,
                            ),
                            textAlign: TextAlign.justify,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 18),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Row(
                        children: [
                          ...List.generate(
                            2,
                            (index) => Expanded(
                              child: Container(
                                height: 52,
                                margin: EdgeInsets.symmetric(horizontal: 5),
                                child: index == 0
                                    ? ElevatedButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  AuthorRegistrationForm(
                                                    userModel: widget.userModel,
                                                    firebaseUser:
                                                        widget.firebaseUser,
                                                    model: authorsList,
                                                    isUpdateMode: true,
                                                  ),
                                            ),
                                          );
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              'Edit Profile',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            SizedBox(width: 5),
                                            Icon(
                                              Icons.account_circle,
                                              color: Colors.white,
                                            ),
                                          ],
                                        ),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.blue,
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                        ),
                                      )
                                    : ElevatedButton(
                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            barrierDismissible: false,
                                            builder: (context) {
                                              return Container(
                                                child: AlertDialog(
                                                  backgroundColor: Colors.white,
                                                  title: Center(
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        Image.asset(
                                                          "assets/images/logo_two-removebg-preview.png",
                                                          width: 70,
                                                          height: 70,
                                                        ),
                                                        SizedBox(height: 8),
                                                        Text(
                                                          'Are you sure you want to delete this profile?',
                                                          style: TextStyle(
                                                            fontSize: 18,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            color: Color(
                                                              0xff1E1A15,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  actions: [
                                                    Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                            top: 38,
                                                          ),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          TextButton(
                                                            onPressed: () {
                                                              Navigator.pop(
                                                                context,
                                                              );
                                                            },
                                                            child: Text(
                                                              'Cancel',
                                                              style: TextStyle(
                                                                fontSize: 18,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                color: Color(
                                                                  0xff979797,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          TextButton(
                                                            onPressed: () {
                                                              Navigator.pop(
                                                                context,
                                                              );
                                                              CalculatorServices()
                                                                  .deleteAuthorForm(
                                                                    authorsList
                                                                        .docId
                                                                        .toString(),
                                                                  );
                                                            },
                                                            child: Text(
                                                              'Delete',
                                                              style: TextStyle(
                                                                fontSize: 18,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                color: Color(
                                                                  0xffEA4235,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            },
                                          );
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              'Delete Profile',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            SizedBox(width: 5),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                bottom: 3,
                                              ),
                                              child: Icon(
                                                Icons.delete,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.blue,
                                          elevation: 0,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Divider(thickness: 0.5, color: Colors.black),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              );
            },
          ),
        );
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
