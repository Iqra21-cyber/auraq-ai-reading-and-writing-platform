import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:country_picker/country_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../model/user_model_chat.dart';
import 'package:http/http.dart' as http;

import '../log_in/log_in.dart';
import 'complete_profile_biblography.dart';

class CompleteProfileForRecommendationGoogle extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const CompleteProfileForRecommendationGoogle({
    super.key,
    required this.userModel,
    required this.firebaseUser,
  });

  @override
  State<CompleteProfileForRecommendationGoogle> createState() =>
      _CompleteProfileForRecommendationGoogleState();
}

class _CompleteProfileForRecommendationGoogleState
    extends State<CompleteProfileForRecommendationGoogle> {
  TextEditingController fullNameController = TextEditingController();
  bool isLoading = false;
  XFile? imageFile;
  String _selectedDateText = "Select Date of Birth 📅";
  void _showDatePickerBottomSheet(BuildContext context) async {
    final DateTime? pickedDate = await showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        DateTime? tempSelectedDate = DateTime.now();
        return Container(
          height: MediaQuery.of(context).size.height * 0.5,
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Select a Date",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: CalendarDatePicker(
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1900),
                  // lastDate: DateTime(2100),
                  lastDate: DateTime.now(),
                  onDateChanged: (date) {
                    tempSelectedDate = date;
                  },
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(tempSelectedDate);
                },
                child: const Text("Confirm"),
              ),
            ],
          ),
        );
      },
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDateText = DateFormat("dd MMMM yyyy").format(pickedDate);
      });
    }
  }

  String _selectedCountryCode = "+1";
  TextEditingController _phoneController = TextEditingController();
  Future<List<CountryName>> loadCountries() async {
    try {
      final String response = await rootBundle.loadString(
        'assets/CountryCodesWithFlags.json',
      );
      final List<dynamic> data = json.decode(response);
      return data.map((json) => CountryName.fromJson(json)).toList();
    } catch (e) {
      print('Error loading countries: $e');
      return [];
    }
  }

  CountryName? selectedCountry;
  List<CountryName> countries = [];
  bool isLoadingCountries = false;
  void storeSelectedCountry(CountryName country) async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.userModel.uid)
          .set({
            'country': country.name,
            'countryDetails': {
              'name': country.name,
              'code': country.code,
              'flag': country.flag,
            },
          }, SetOptions(merge: true));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save country: ${e.toString()}')),
      );
    }
  }

  void checkValues() {
    if (fullNameController.text.isEmpty ||
        _selectedDateText == "Select Date of Birth 📅" ||
        _phoneController.text.isEmpty ||
        selectedCountry == null || // Changed from _selectedCountry
        _selectedGender == null ||
        _selectedUserType == null ||
        !interests.any((hobby) => hobby.isSelected) ||
        yourselfController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Please fill all the fields and upload a profile picture",
          ),
        ),
      );
    } else {
      log("Uploading data..");
      uploadData();
    }
  }

  void uploadData() async {
    // Validation check
    if (fullNameController.text.isEmpty ||
        _selectedDateText ==
            "Select Date of Birth 📅" || // Check against default text
        _phoneController.text.isEmpty ||
        selectedCountry ==
            null || // Changed from _selectedCountry to selectedCountry
        _selectedGender == null ||
        _selectedUserType == null ||
        !interests.any(
          (hobby) => hobby.isSelected,
        ) || // Check at least one interest selected
        yourselfController.text.isEmpty ||
        imageFile == null) {
      // Explicit check for profile image
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields and upload profile picture"),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      // Upload profile image
      File file = File(imageFile!.path);
      UploadTask uploadTask = FirebaseStorage.instance
          .ref("profilePictures/${widget.userModel.uid}")
          .putFile(file);
      TaskSnapshot snapshot = await uploadTask;
      String imageUrl = await snapshot.ref.getDownloadURL();

      // Prepare data
      String fullName = fullNameController.text.trim();
      String dateOfBirth = _selectedDateText;
      String phoneNumber =
          "$_selectedCountryCode${_phoneController.text.trim()}";
      String country = selectedCountry!
          .name; // Using selectedCountry instead of _selectedCountry
      List<String> selectedInterests = interests
          .where((hobby) => hobby.isSelected)
          .map((hobby) => hobby.name)
          .toList();
      String aboutMeText = yourselfController.text.trim();

      // Update user model
      widget.userModel.fullname = fullName;
      widget.userModel.profilepic = imageUrl;
      widget.userModel.dateOfBirth = dateOfBirth;
      widget.userModel.phoneNumber = phoneNumber;
      widget.userModel.country = country;
      widget.userModel.interests = selectedInterests;
      widget.userModel.aboutMe = aboutMeText;
      widget.userModel.gender = _selectedGender;
      widget.userModel.userType = _selectedUserType;

      // Save to Firestore
      await FirebaseFirestore.instance
          .collection("users")
          .doc(widget.userModel.uid)
          .set({
            "uid": widget.userModel.uid,
            "email": widget.userModel.email,
            "fullname": fullName,
            "profilepic": imageUrl,
            "dateOfBirth": dateOfBirth,
            "phoneNumber": phoneNumber,
            "country": country,
            "interests": selectedInterests,
            "aboutMe": aboutMeText,
            "gender": _selectedGender,
            "userType": _selectedUserType,
            "countryDetails": {
              // Adding structured country data
              "name": selectedCountry!.name,
              "code": selectedCountry!.code,
              "flag": selectedCountry!.flag,
            },
          }, SetOptions(merge: true));

      setState(() {
        isLoading = false;
      });

      showSuccessDialog();
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: ${e.toString()}")));
    }
  }

  void showSuccessDialog() {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/images/logo_two-removebg-preview.png",
                width: 70,
                height: 70,
              ),
              SizedBox(height: 8),
              Text(
                "Profile Completed Successfully!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Login()),
                );
              },
              child: Text(
                'Next',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void selectImage(ImageSource source) async {
    XFile? pickedFile = await ImagePicker().pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        imageFile = pickedFile;
      });
    }
  }

  void showPhotoOptions() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text("Upload Profile Picture"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  selectImage(ImageSource.gallery);
                },
                leading: Icon(Icons.photo),
                title: Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text("Select from Gallery"),
                ),
              ),
              ListTile(
                onTap: () {
                  Navigator.pop(context);
                  selectImage(ImageSource.camera);
                },
                leading: Icon(Icons.camera_alt),
                title: Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text("Take a Photo"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    fullNameController.dispose();
    _phoneController.dispose();
    yourselfController.dispose();

    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _loadCountries();
  }

  Future<void> _loadCountries() async {
    setState(() => isLoadingCountries = true);
    try {
      countries = await loadCountries();
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to load countries')));
    }
    setState(() => isLoadingCountries = false);
  }

  final List<Hobby> interests = [
    Hobby(name: 'Classic Literature 📜', icon: "assets/images/classic.png"),
    Hobby(name: 'Novels 📖', icon: "assets/images/novel.png"),
    Hobby(name: 'Dramas & Plays 🎭', icon: "assets/images/drama.png"),
    Hobby(name: 'Fantasy 🔮', icon: "assets/images/fantasy.png"),
    Hobby(name: 'Science Fiction 🚀', icon: "assets/images/scifi.png"),
    Hobby(name: 'Romance 💕', icon: "assets/images/romance.png"),
    Hobby(name: 'Horror 😱', icon: "assets/images/horror.png"),
    Hobby(name: 'Mystery & Thriller 🕵️', icon: "assets/images/mystery.png"),
    Hobby(name: 'Historical Fiction 🎭', icon: "assets/images/historical.png"),
    Hobby(name: 'Comedy / Satire 🤣', icon: "assets/images/comedy.png"),
    Hobby(name: 'Self-Improvement 🏆', icon: "assets/images/selfhelp.png"),
    Hobby(name: 'Technology & AI 🚀', icon: "assets/images/tech.png"),

    // Hobby(name: 'History & Biographies 🌍', icon: "assets/images/history.png"),
    // Hobby(name: 'War & Military Fiction ⚔️', icon: "assets/images/war.png"),
    // Hobby(name: 'Psychology & Mindset 🧠', icon: "assets/images/psychology.png"),
    // Hobby(name: 'Cooking & Food 🍽️', icon: "assets/images/cooking.png"),
    // Hobby(name: 'Health & Wellness 🏥', icon: "assets/images/health.png"),
    // Hobby(name: 'Islamic Books & Religion 📚', icon: "assets/images/islamic.png"),
    // Hobby(name: 'Philosophical Books 📜', icon: "assets/images/philosophy.png"),
    // Hobby(name: 'Educational & Textbooks 📖', icon: "assets/images/education.png"),
    // Hobby(name: 'Journalism & Essays 📰', icon: "assets/images/journalism.png"),
    // Hobby(name: 'Art & Design 🎨', icon: "assets/images/art.png"),
    // Hobby(name: 'Biographies 🎵', icon: "assets/images/music.png"),
    // Hobby(name: 'Poetry & Short Stories 📚', icon: "assets/images/poetry.png"),
    // Hobby(name: 'DIY & Crafts 🛠️', icon: "assets/images/diy.png"),
    // Hobby(name: 'Science & Innovation 💡', icon: "assets/images/science.png"),
    // Hobby(name: 'Travel & Adventure Books ✈️', icon: "assets/images/travel.png"),
    // Hobby(name: 'Sports & Fitness Books 🏆', icon: "assets/images/sports.png"),
  ];

  TextEditingController yourselfController = TextEditingController();
  String? _selectedGender; // Stores selected gender
  String? _selectedUserType; // Stores selected user type

  List<String> userTypes = ["Writer ✍️", "Reader 📖", "Editor 📝"];
  @override
  Widget build(BuildContext context) {
    return LoadingOverlay(
      isLoading: isLoading,
      child: Scaffold(
        backgroundColor: Colors.teal.shade50,
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back, color: Colors.white),
          ),
          title: Text(
            "User Profile",
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          centerTitle: true,
          elevation: 4,
          backgroundColor: Colors.teal,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: GestureDetector(
                  onTap: () {
                    showPhotoOptions();
                  },
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 65,
                        backgroundImage: imageFile != null
                            ? FileImage(File(imageFile!.path))
                            : AssetImage('assets/images/profileImg.png')
                                  as ImageProvider,
                        child: imageFile == null
                            ? Image.asset(
                                'assets/images/profileImg.png',
                                width: 130,
                                height: 130,
                              )
                            : null,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.blueAccent,
                        ),
                        padding: EdgeInsets.all(6),
                        child: Icon(Icons.edit, color: Colors.white, size: 18),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              _buildTextField(fullNameController, "Full Name", Icons.person),
              SizedBox(height: 15),

              _buildDatePicker(),
              SizedBox(height: 15),

              _buildPhoneInput(),
              SizedBox(height: 15),
              _buildCountryDropdown(),
              SizedBox(height: 15),

              _buildGenderSelection(),
              SizedBox(height: 15),
              _buildDropdown(
                "User Type 📝",
                ["Writer ✍️", "Reader 📖"],
                _selectedUserType,
                (value) {
                  setState(() {
                    _selectedUserType = value;
                  });
                },
              ),
              SizedBox(height: 15),

              /// Interests Section 💡
              _buildInterestsSection(),
              SizedBox(height: 15),

              /// About Me 📝
              _buildTextField(
                yourselfController,
                "Write about yourself ✍️",
                Icons.edit_note,
                maxLines: 4,
              ),
              SizedBox(height: 25),

              /// Submit Button 🎯
              _buildGradientButton("Submit", Icons.send, () {
                checkValues(); // Implement submission logic
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGradientButton(
    String text,
    IconData icon,
    VoidCallback onPressed,
  ) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: Colors.white),
      label: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 30),
        backgroundColor: Colors.teal,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildDropdown(
    String label,
    List<String> items,
    String? selectedValue,
    Function(String?) onChanged,
  ) {
    return DropdownButtonFormField<String>(
      value: selectedValue,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      items: items.map((item) {
        return DropdownMenuItem(value: item, child: Text(item));
      }).toList(),
      onChanged: onChanged,
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String hintText,
    IconData icon, {
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey.shade100,
        prefixIcon: Icon(icon, color: Colors.blueAccent),
        hintText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildDatePicker() {
    return GestureDetector(
      onTap: () {
        _showDatePickerBottomSheet(context);
      },
      child: _buildContainer(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calendar_month, color: Colors.black),
            SizedBox(width: 8),
            Text(
              _selectedDateText,
              style: TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContainer({required Widget child}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }

  Widget _buildPhoneInput() {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            showCountryPicker(
              context: context,
              showPhoneCode: true,
              onSelect: (Country country) {
                setState(() {
                  _selectedCountryCode = "+${country.phoneCode}";
                });
              },
            );
          },
          child: Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Text(_selectedCountryCode, style: TextStyle(fontSize: 16)),
                Icon(Icons.arrow_drop_down),
              ],
            ),
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _buildPhoneTextField(
            _phoneController,
            "Phone Number ",
            Icons.phone,
          ),
        ),
      ],
    );
  }

  Widget _buildGenderSelection() {
    return _buildDropdown(
      "Select Gender 🚻",
      ["Male 🚹", "Female 🚺", "Other ⚧"],
      _selectedGender,
      (value) {
        setState(() {
          _selectedGender = value;
        });
      },
    );
  }

  Widget _buildInterestsSection() {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 12.0,
        runSpacing: 12.0,
        children: interests.map((hobby) {
          return ChoiceChip(
            // label: Text(hobby.name)
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  hobby.name,
                  style: TextStyle(
                    color: hobby.isSelected ? Colors.white : Colors.black,
                    fontSize: 14.0,
                  ),
                ),
              ],
            ),
            backgroundColor: Color(0xffFFFFFF),
            selectedColor: Colors.green,
            checkmarkColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.0),
            ),
            selected: hobby.isSelected,
            onSelected: (selected) {
              setState(() {
                hobby.isSelected = selected;
              });
            },
          );
        }).toList(),
      ),
    );
  }

  Widget _buildPhoneTextField(
    TextEditingController controller,
    String hintText,
    IconData icon, {
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey.shade100,
        prefixIcon: Icon(icon, color: Colors.blueAccent),
        hintText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Future<void> _showCountrySelectionDialog(BuildContext context) async {
    List<CountryName> filteredCountries = List.from(countries);
    TextEditingController searchController = TextEditingController();
    CountryName? tempSelectedCountry = selectedCountry;

    final selectedCountryResult = await showDialog<CountryName>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              backgroundColor: Colors.white,
              insetPadding: EdgeInsets.all(16), // Added to prevent overflow
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(context).size.height * 0.7,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        'Select Country',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: TextField(
                        controller: searchController,
                        decoration: InputDecoration(
                          hintText: 'Search country...',
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(vertical: 12),
                        ),
                        onChanged: (value) {
                          setState(() {
                            filteredCountries = countries.where((country) {
                              return country.name.toLowerCase().contains(
                                value.toLowerCase(),
                              );
                            }).toList();
                          });
                        },
                      ),
                    ),
                    SizedBox(height: 8),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                        ), // Added padding
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: filteredCountries.length,
                          itemBuilder: (context, index) {
                            final country = filteredCountries[index];
                            return RadioListTile<CountryName>(
                              contentPadding: EdgeInsets.only(
                                right: 8,
                              ), // Adjusted padding
                              value: country,
                              groupValue: tempSelectedCountry,
                              onChanged: (CountryName? value) {
                                setState(() {
                                  tempSelectedCountry = value;
                                });
                              },
                              controlAffinity: ListTileControlAffinity
                                  .leading, // Radio on left
                              activeColor: Colors.teal,
                              title: Row(
                                children: [
                                  Text(
                                    country.flag,
                                    style: TextStyle(fontSize: 24),
                                  ),
                                  SizedBox(width: 12),
                                  Flexible(
                                    child: Text(
                                      country.name,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('Cancel'),
                          ),
                          SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: () {
                              if (tempSelectedCountry != null) {
                                Navigator.pop(context, tempSelectedCountry);
                              }
                            },
                            child: Text('Select'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.teal,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (selectedCountryResult != null) {
      setState(() {
        selectedCountry = selectedCountryResult;
      });
      storeSelectedCountry(selectedCountryResult);
    }
  }

  Widget _buildCountryDropdown() {
    return GestureDetector(
      onTap: () => _showCountrySelectionDialog(context),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                selectedCountry != null
                    ? '${selectedCountry!.flag} ${selectedCountry!.name}'
                    : 'Select Country 🌍',
                style: TextStyle(fontSize: 16),
              ),
            ),
            Icon(Icons.arrow_drop_down, color: Colors.grey.shade700),
          ],
        ),
      ),
    );
  }
}

class Hobby {
  final String name;
  final String? icon;
  bool isSelected;

  Hobby({required this.name, this.icon, this.isSelected = false});
}
