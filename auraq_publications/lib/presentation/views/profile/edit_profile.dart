import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:country_picker/country_picker.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'dart:io';
import '../../../model/user_model_chat.dart';

class EditProfileScreen extends StatefulWidget {
  final UserModelChat user;
  final String uid;

  const EditProfileScreen({super.key, required this.user, required this.uid});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();


}

class _EditProfileScreenState extends State<EditProfileScreen> {
  bool _isLoading = false;
  late TextEditingController fullNameController;
  late TextEditingController aboutMeController;
  late TextEditingController phoneController;

  late TextEditingController dobController;
  late TextEditingController countryController;
  late TextEditingController emailController;
  String? selectedGender;
  String? selectedUserType;
  File? _imageFile;
  String? _imageUrl;
  List<String> selectedInterests = [];
  String _selectedCountryCode = "+1";
  String errorText = '';

  void _validatePhoneNumber() {
    final text = phoneController.text;
    if (text.length != 10 && text.isNotEmpty) {
      setState(() {
        errorText = "Invalid Phone Number";
      });
    } else {
      setState(() {
        errorText = '';
      });
    }
  }

  final List<String> allInterests = [
    "Classic Literature 📜",
    "Novels 📖",
    "Dramas & Plays 🎭",
    "Fantasy 🔮",
    "Science Fiction 🚀",
    "Romance 💕",
    "Horror 😱",
    "Mystery & Thriller 🕵️",
    "Historical Fiction 🎭",
    "Comedy / Satire 🤣",
    "Self-Improvement 🏆",
    "Technology & AI 🚀",


    // 'Psychology & Mindset 🧠',
    // 'Cooking & Food 🍽️',
    // 'Health & Wellness 🏥',
    // 'Islamic Books & Religion 📚',
    // 'Philosophical Books 📜',
    // 'Educational & Textbooks 📖',
    // 'Journalism & Essays 📰',
    // 'Art & Design 🎨',
    // 'Biographies 🎵',
    // 'Poetry & Short Stories 📚',
    // 'DIY & Crafts 🛠️',
    // 'Science & Innovation 💡',
    // 'Travel & Adventure Books ✈️',
    // 'Sports & Fitness Books 🏆',


  ];

  @override
  void initState() {
    super.initState();
    fullNameController = TextEditingController(text: widget.user.fullname);
    aboutMeController = TextEditingController(text: widget.user.aboutMe);
    dobController = TextEditingController(text: widget.user.dateOfBirth);
    countryController = TextEditingController(text: widget.user.country);
    emailController = TextEditingController(text: widget.user.email);

    selectedGender = widget.user.gender;
    selectedUserType = widget.user.userType;
    _imageUrl = widget.user.profilepic;
    selectedInterests = List<String>.from(widget.user.interests ?? []);
    phoneController = TextEditingController();
    phoneController.addListener(_validatePhoneNumber);

    // Initialize phone number parsing
    _parsePhoneNumber();

    // Handle phone number parsing
    if (widget.user.phoneNumber != null &&
        widget.user.phoneNumber!.isNotEmpty) {
      // Split the phone number into country code and number
      final phoneParts = widget.user.phoneNumber!.split(' ');
      if (phoneParts.length > 1) {
        _selectedCountryCode = phoneParts[0]; // Country code (e.g., "+92")
        phoneController.text =
            phoneParts.sublist(1).join(' '); // Remaining number
      } else {
        // If no space separator, try to extract country code
        // This handles cases where the number might be stored without a space
        if (widget.user.phoneNumber!.startsWith('+')) {
          // Try to find where the country code ends (usually 1-4 digits after +)
          final match = RegExp(r'^(\+\d{1,2})').firstMatch(
              widget.user.phoneNumber!);
          if (match != null) {
            _selectedCountryCode = match.group(0)!;
            phoneController.text =
                widget.user.phoneNumber!.substring(_selectedCountryCode.length);
          } else {
            // Fallback if we can't parse
            _selectedCountryCode = '+1'; // Default
            phoneController.text = widget.user.phoneNumber!;
          }
        } else {
          // No country code present
          _selectedCountryCode = '+1'; // Default
          phoneController.text = widget.user.phoneNumber!;
        }
      }
    }
  }

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(
        source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
    }
  }

  Future<void> _uploadImage() async {
    if (_imageFile != null) {
      UploadTask uploadTask = FirebaseStorage.instance
          .ref("profilePictures/${widget.uid}")
          .putFile(_imageFile!);

      TaskSnapshot snapshot = await uploadTask;
      String downloadUrl = await snapshot.ref.getDownloadURL();

      setState(() {
        _imageUrl = downloadUrl;
      });
    }
  }

  Future<void> _pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(), // ⛔ Prevent future date selection
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.deepPurple, // Header color
              onPrimary: Colors.white,    // Text color on header
              onSurface: Colors.black,    // Text color in the picker
            ),
            dialogBackgroundColor: Colors.white, // DatePicker background
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      setState(() {
        dobController.text = DateFormat("dd MMMM yyyy").format(pickedDate);
      });
    }
  }

  void _pickCountryCode() {
    showCountryPicker(
      context: context,
      showPhoneCode: true,
      onSelect: (Country country) {
        setState(() {
          _selectedCountryCode = "+${country.phoneCode}";
        });
      },
    );
  }

  Future<void> _pickCountry() async {
    final url = Uri.parse("https://restcountries.com/v3.1/all");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      List<String> countries = data.map<String>((country) {
        return country["name"]["common"].toString();
      }).toList();

      countries.sort();

      showModalBottomSheet(
        backgroundColor: Colors.white,
        context: context,
        builder: (context) {
          return ListView.builder(

            itemCount: countries.length,
            itemBuilder: (context, index) {
              return ListTile(

                title: Text(countries[index]),
                onTap: () {
                  setState(() {
                    countryController.text = countries[index];
                  });
                  Navigator.pop(context);
                },
              );
            },
          );
        },
      );
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, // Prevent dismissing by tapping outside
      builder: (context) =>
          AlertDialog(
            backgroundColor: Colors.white,
            title: Text("Profile Updated"),
            content: Text("Profile has been updated successfully."),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) =>
                        EditProfileScreen(uid: widget.uid, user: widget.user)),
                  );
                },
                child: Text("SKIP"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Close dialog
                  Navigator.pop(context, widget.user);
                },
                child: Text("NEXT"),
              ),
            ],
          ),
    );
  }

  // Future<void> saveChanges() async {
  //   setState(() {
  //     _isLoading = true;
  //   });
  //
  //   await _uploadImage();
  //   // Format phone number with country code
  //   final formattedPhoneNumber = '$_selectedCountryCode ${phoneController.text.trim()}';
  //
  //   Map<String, dynamic> updatedData = {
  //     "fullname": fullNameController.text,
  //     "aboutMe": aboutMeController.text,
  //     "phoneNumber": formattedPhoneNumber,
  //     "dateOfBirth": dobController.text,
  //     "country": countryController.text,
  //     "gender": selectedGender,
  //     "userType": selectedUserType,
  //     "interests": selectedInterests,
  //     "profilepic": _imageUrl,
  //     "email": widget.user.email,
  //   };
  //
  //   await FirebaseFirestore.instance
  //       .collection("users")
  //       .doc(widget.uid)
  //       .update(updatedData);
  //
  //   setState(() {
  //     _isLoading = false;
  //   });
  //
  //   _showSuccessDialog();
  // }
  Future<void> saveChanges() async {
    setState(() {
      _isLoading = true;
    });

    try {
      await _uploadImage();
      // Format phone number with country code
      final formattedPhoneNumber = '$_selectedCountryCode ${phoneController.text
          .trim()}';

      Map<String, dynamic> updatedData = {
        "fullname": fullNameController.text,
        "aboutMe": aboutMeController.text,
        "phoneNumber": formattedPhoneNumber,
        "dateOfBirth": dobController.text,
        "country": countryController.text,
        "gender": selectedGender,
        "userType": selectedUserType,
        "interests": selectedInterests,
        "profilepic": _imageUrl,
        "email": widget.user.email,
      };

      await FirebaseFirestore.instance
          .collection("users")
          .doc(widget.uid)
          .update(updatedData);

      _showSuccessDialog();
    } catch (e) {
      // Handle any errors that might occur
      showDialog(
        context: context,
        builder: (context) =>
            AlertDialog(
              title: Text("Error"),
              content: Text("Failed to update profile: ${e.toString()}"),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("OK"),
                ),
              ],
            ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(widget.user.uid)
          .snapshots(),
      builder: (context, snapshot) {
        // Update user model if data exists
        if (snapshot.hasData && snapshot.data!.exists) {
          final userData = snapshot.data!.data() as Map<String, dynamic>;
          widget.user.fullname =
              userData['fullname'] ?? widget.user.fullname;
          widget.user.email = userData['email'] ?? widget.user.email;
          widget.user.profilepic =
              userData['profilepic'] ?? widget.user.profilepic;
        }
        return Scaffold(
          backgroundColor: Colors.teal.shade50,
          appBar: AppBar(
            leading: IconButton(onPressed: () {
              Navigator.pop(context);
            }, icon: Icon(Icons.arrow_back,
              color: Colors.white,)),
            backgroundColor: Colors.teal,
            title: Text(
              "Edit Profile 🖊️", style: TextStyle(color: Colors.white,),),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                GestureDetector(
                  onTap: _pickImage,
                  child: CircleAvatar(
                    radius: 65,
                    backgroundColor: Colors.deepPurple,
                    backgroundImage: _imageFile != null
                        ? FileImage(_imageFile!)
                        : (_imageUrl != null
                        ? NetworkImage(_imageUrl!)
                        : null) as ImageProvider?,
                    child: _imageFile == null && _imageUrl == null
                        ? Icon(Icons.camera_alt, size: 40, color: Colors.white)
                        : null,
                  ),
                ),
                const SizedBox(height: 20),

                _buildTextField(controller: fullNameController,
                    label: "Full Name",
                    icon: Icons.person),
                const SizedBox(height: 20),
                _buildTextField(controller: dobController,
                    label: "Date of Birth",
                    icon: Icons.calendar_month,
                    onTap: _pickDate),
                const SizedBox(height: 20),
                _buildPhoneInput(),
                const SizedBox(height: 20),
                _buildTextField(controller: emailController,
                    label: "Email (Read-only)",
                    icon: Icons.email,
                    readOnly: true),
                const SizedBox(height: 20),
                _buildTextField(controller: countryController,
                    label: "Country",
                    icon: Icons.public,
                    onTap: _pickCountry),

                const SizedBox(height: 20),
                _buildDropdown("Gender", selectedGender,
                    ["Male 🚹", "Female 🚺", "Other ⚧"], (value) =>
                        setState(() => selectedGender = value)),
                const SizedBox(height: 20),
                _buildDropdown("User Type", selectedUserType,
                    ["Reader 📖", "Writer ✍️", "Editor 📝"], (value) =>
                        setState(() => selectedUserType = value)),
                const SizedBox(height: 20),
                _buildTextField(controller: aboutMeController,
                    label: "About Me",
                    icon: Icons.info_outline,
                    maxLines: 4),
                const SizedBox(height: 20),
                _buildInterestsSection(),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : saveChanges,
                      // Disable button when loading
                      child: _isLoading
                          ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white),
                        ),
                      )
                          : Ink(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                              colors: [
                                Color(0xff6a11cb),
                                Color(0xff2575fc),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.centerRight),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.update,
                                color: Colors.white,
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Text(
                                'Save Changes',
                                style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.zero,
                        maximumSize: Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),
                ),

              ],


            ),
          ),
        );
      },
    );
  }

  Widget _buildDropdown(String label, String? value, List<String> items,
      Function(String?) onChanged) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
          filled: true,
          fillColor: Colors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Colors.black, // Border color is black
              width: 0.5, // Border width is 0.5px
            ),
          ),
          // Border when the TextField is focused
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: Theme
                  .of(context)
                  .primaryColor, // Default color (theme-based)
              width: 0.5, // Border width remains 0.5px
            ),
          ),
          labelText: label,
          border: OutlineInputBorder(


              borderRadius: BorderRadius.circular(12))),
      items: items.map((item) =>
          DropdownMenuItem(value: item, child: Text(item))).toList(),
      onChanged: onChanged,
    );
  }

  Widget _buildInterestsSection() {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 8,
        children: allInterests.map((interest) {
          bool isSelected = selectedInterests.contains(interest);
          return ChoiceChip(
            label: Text(
              interest,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors
                    .black, // ✅ White for selected, Black for unselected
              ),
            ),
            selected: isSelected,
            selectedColor: Colors.green,
            // ✅ Selected background color green
            backgroundColor: Colors.white,
            // ✅ Unselected background color white
            checkmarkColor: Colors.white,
            // ✅ Selected checkmark color white
            onSelected: (selected) {
              setState(() {
                if (selected) {
                  selectedInterests.add(interest);
                } else {
                  selectedInterests.remove(interest);
                }
              });
            },
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTextField(
      {required TextEditingController controller, required String label, required IconData icon, VoidCallback? onTap, bool readOnly = false, int maxLines = 1}) {
    return TextField(
      controller: controller,
      readOnly: readOnly || onTap != null,
      onTap: onTap,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.black87),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.black, // Border color is black
            width: 0.5, // Border width is 0.5px
          ),
        ),
        // Border when the TextField is focused
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme
                .of(context)
                .primaryColor, // Default color (theme-based)
            width: 0.5, // Border width remains 0.5px
          ),
        ),
      ),

    );
  }

  Widget _buildPhoneInput() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Country Code Box with updated design
            Container(
              constraints: BoxConstraints(
                minHeight: 56,
              ),
              padding: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(
                  color: Colors.black,
                  width: 0.5,
                ),
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: IntrinsicHeight(
                child: GestureDetector(
                  onTap: _pickCountryCode,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        _selectedCountryCode,
                        style: TextStyle(fontSize: 16),
                      ),
                      Icon(Icons.arrow_drop_down),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            // Phone Text Field (logic same as original)
            Expanded(
              child: _buildPhoneTextField(
                controller: phoneController,
                label: "Phone Number",
                icon: Icons.phone,
              ),
            ),
          ],
        ),
      ],
    );
  }


  Widget _buildPhoneTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    VoidCallback? onTap,
    bool readOnly = false,
    int maxLines = 1,
  }) {
    final textLength = ValueNotifier<int>(controller.text.length);

    controller.addListener(() {
      textLength.value = controller.text.length;
      if (controller.text.length > 10) {
        controller.text = controller.text.substring(0, 10);
        controller.selection = TextSelection.collapsed(offset: 10);
      }
    });

    return ValueListenableBuilder<int>(
      valueListenable: textLength,
      builder: (context, length, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              constraints: BoxConstraints(minHeight: 56),
              child: TextField(
                controller: controller,
                readOnly: readOnly || onTap != null,
                onTap: onTap,
                maxLines: maxLines,
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                      vertical: 16, horizontal: 12),
                  labelText: label,
                  prefixIcon: Icon(icon, color: Colors.black87),
                  suffix: Padding(
                    padding: EdgeInsets.only(right: 8),
                    // 8px space from right border
                    child: Text(
                      '$length/10',
                      style: TextStyle(
                        color: length == 10 ? Colors.green : Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.black, width: 0.5),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                        color: Colors.black, width: 0.5), // Black 0.5px
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Theme
                          .of(context)
                          .primaryColor, // Theme color
                      width: 0.5, // 0.5px width
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.black, width: 0.5),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Theme
                        .of(context)
                        .primaryColor, width: 0.5),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  errorText: ' ',
                  errorStyle: TextStyle(height: 0.5),
                ),
              ),
            ),
            if (controller.text.isNotEmpty && length != 10)
              Padding(
                padding: const EdgeInsets.only(top: 2.0),
                child: Text(
                  'Invalid Phone Number',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }


  // bool _isValidPhoneNumber(String phone) {
  //   // return phone.length >= 6 && phone.length <= 15;
  //   return phone.length >= 10 && phone.length <= 10;
  // }

  bool _isValidPhoneNumber(String number) {
    return number.length == 10;
  }


  void _parsePhoneNumber() {
    if (widget.user.phoneNumber != null &&
        widget.user.phoneNumber!.isNotEmpty) {
      final phone = widget.user.phoneNumber!;

      // Case 1: Number with space separator (e.g., "+92 1234567890")
      if (phone.contains(' ')) {
        final parts = phone.split(' ');
        _selectedCountryCode = parts.first;
        phoneController.text = parts.sublist(1).join(' ');
      }
      // Case 2: Number starts with + but no space (e.g., "+921234567890")
      else if (phone.startsWith('+')) {
        // Extract country code (typically 1-3 digits after +)
        final countryCodeMatch = RegExp(r'^(\+\d{1,2})').firstMatch(phone);
        if (countryCodeMatch != null) {
          _selectedCountryCode = countryCodeMatch.group(0)!;
          phoneController.text = phone.substring(_selectedCountryCode.length);
        } else {
          // Fallback if regex fails
          _selectedCountryCode = '+1';
          phoneController.text = phone.substring(1); // Remove the +
        }
      }
      // Case 3: No country code (just local number)
      else {
        _selectedCountryCode = '+1'; // Default country code
        phoneController.text = phone;
      }
    }
  }


}






