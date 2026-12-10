// import 'dart:io';
// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_sound/public/flutter_sound_player.dart';
// import 'package:flutter_sound/public/flutter_sound_recorder.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:video_player/video_player.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:audioplayers/audioplayers.dart';
// import 'books_intro_screen_layout.dart';
//
//
// class VideoUploadScreen extends StatefulWidget {
//
//   @override
//   _VideoUploadScreenState createState() => _VideoUploadScreenState();
// }
//
// class _VideoUploadScreenState extends State<VideoUploadScreen> {
//   File? _videoFile;
//   File? _posterFile;
//   File? _thumbnailFile;
//   String? selectedValue;
//   VideoPlayerController? _videoController;
//
//
//
//   FlutterSoundRecorder? _recorder;
//   FlutterSoundPlayer? _player;
//   bool _isRecording = false;
//   bool _isPlaying = false;
//   String? _audioPath;
//   String? _uploadedAudioPath;
//
//
//   final TextEditingController titleController = TextEditingController();
//   final TextEditingController descriptionController = TextEditingController();
//   final TextEditingController tagsController = TextEditingController();
//   final TextEditingController advisoryController = TextEditingController();
//   final TextEditingController starringController = TextEditingController();
//   final TextEditingController producedByController = TextEditingController();
//   final TextEditingController writtenByController = TextEditingController();
//
//
//   List<String> categories = ["Movie", "Series", "Short", "Book"];
//   List<String> rating = ["G", "PG", "PG-13", "R", "NC-17"];
//
//   @override
//   void initState() {
//     super.initState();
//     _initializeAudio();
//   }
//
//
//
//   Future<void> _initializeAudio() async {
//     _recorder = FlutterSoundRecorder();
//     _player = FlutterSoundPlayer();
//
//     await _recorder!.openRecorder();
//     await _player!.openPlayer();
//     await Permission.microphone.request();
//
//     _player!.setSubscriptionDuration(Duration(milliseconds: 100));
//     _player!.onProgress!.listen((event) {
//       if (event.duration != null && event.position != null && event.duration!.inMilliseconds > 0) {
//         if (event.position!.inMilliseconds >= event.duration!.inMilliseconds) {
//           setState(() {
//             _isPlaying = false; // Reset icon when audio finishes
//           });
//         }
//       }
//     });
//   }
//
//   Future<void> _startRecording() async {
//     final directory = await getApplicationDocumentsDirectory();
//     _audioPath = "${directory.path}/recorded_audio.aac";
//
//     await _recorder!.startRecorder(toFile: _audioPath);
//     setState(() {
//       _isRecording = true;
//     });
//   }
//
//   Future<void> _stopRecording() async {
//     await _recorder!.stopRecorder();
//     setState(() {
//       _isRecording = false;
//       _uploadedAudioPath = _audioPath;
//     });
//   }
//
//   Future<void> _pickAudioFile() async {
//     FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.audio);
//     if (result != null) {
//       setState(() {
//         _uploadedAudioPath = result.files.single.path;
//       });
//     }
//   }
//
//   Future<void> _toggleAudioPlaybackOrRecording() async {
//     if (_isRecording) {
//       await _stopRecording();
//     } else if (_uploadedAudioPath != null) {
//       if (_isPlaying) {
//         await _player!.stopPlayer();
//       } else {
//         await _player!.startPlayer(fromURI: _uploadedAudioPath!);
//       }
//       setState(() {
//         _isPlaying = !_isPlaying;
//       });
//     }
//   }
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//
//   Future<void> _pickVideo(ImageSource source) async {
//     final pickedFile = await ImagePicker().pickVideo(source: source);
//     if (pickedFile != null) {
//       setState(() {
//         _videoFile = File(pickedFile.path);
//         _videoController = VideoPlayerController.file(_videoFile!)
//           ..initialize().then((_) {
//             setState(() {});
//           });
//       });
//       _saveFileToLocalStorage(_videoFile!, 'uploaded_video');
//     }
//   }
//
//   Future<void> _pickImage(ImageSource source) async {
//     final pickedFile = await ImagePicker().pickImage(source: source);
//     if (pickedFile != null) {
//       setState(() {
//         _posterFile = File(pickedFile.path);
//       });
//       _saveFileToLocalStorage(_posterFile!, 'uploaded_poster');
//     }
//   }
//
//   Future<void> _pickThumbnailImage(ImageSource source) async {
//     final pickedFile = await ImagePicker().pickImage(source: source);
//     if (pickedFile != null) {
//       setState(() {
//         _thumbnailFile = File(pickedFile.path);
//       });
//       _saveFileToLocalStorage(_thumbnailFile!, 'uploaded_thumbnail');
//     }
//   }
//
//   Future<void> _saveFileToLocalStorage(File file, String key) async {
//     final directory = await getApplicationDocumentsDirectory();
//     final newPath = '${directory.path}/${DateTime.now().millisecondsSinceEpoch}${file.path.split('.').last}';
//     await file.copy(newPath);
//
//     final prefs = await SharedPreferences.getInstance();
//     prefs.setString(key, newPath);
//   }
//
//   void _showUploadOptions(Function(ImageSource) onPicked) {
//     showModalBottomSheet(
//       context: context,
//       builder: (context) => Container(
//         padding: EdgeInsets.all(16),
//         height: 150,
//         child: Column(
//           children: [
//             ListTile(
//               leading: Icon(Icons.image),
//               title: Text("Upload from Gallery"),
//               onTap: () {
//                 Navigator.pop(context);
//                 onPicked(ImageSource.gallery);
//               },
//             ),
//             ListTile(
//               leading: Icon(Icons.camera_alt),
//               title: Text("Upload from Camera"),
//               onTap: () {
//                 Navigator.pop(context);
//                 onPicked(ImageSource.camera);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//   void _showUploadOptionsThumbnail(Function(ImageSource) onPicked) {
//     showModalBottomSheet(
//       context: context,
//       builder: (context) => Container(
//         padding: EdgeInsets.all(16),
//         height: 150,
//         child: Column(
//           children: [
//             ListTile(
//               leading: Icon(Icons.image),
//               title: Text("Upload from Gallery"),
//               onTap: () {
//                 Navigator.pop(context);
//                 onPicked(ImageSource.gallery);
//               },
//             ),
//             ListTile(
//               leading: Icon(Icons.camera_alt),
//               title: Text("Upload from Camera"),
//               onTap: () {
//                 Navigator.pop(context);
//                 onPicked(ImageSource.camera);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//   void _showAudioUploadOptions() {
//     showModalBottomSheet(
//       context: context,
//       builder: (context) {
//         return Container(
//           padding: EdgeInsets.all(16),
//           height: 150,
//           child: Column(
//             children: [
//               ListTile(
//                 leading: Icon(Icons.mic, color: Colors.blue),
//                 title: Text("Record Audio"),
//                 onTap: () async {
//                   Navigator.pop(context);
//                   _startRecording();
//                 },
//               ),
//               ListTile(
//                 leading: Icon(Icons.library_music, color: Colors.green),
//                 title: Text("Upload from Gallery"),
//                 onTap: () {
//                   Navigator.pop(context);
//                   _pickAudioFile();
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
//
//   @override
//   void dispose() {
//     _videoController?.dispose();
//     _recorder!.closeRecorder();
//     _player!.closePlayer();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xff6a11cb),
//       appBar: AppBar(
//         leading: IconButton(onPressed: (){
//           Navigator.pop(context);
//         }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
//         title: Text("Upload Content", style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w700),),
//         backgroundColor: Color(0xff6a11cb),
//         centerTitle: true,
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//
//             GestureDetector(
//               onTap: () => _showUploadOptions(_pickVideo),
//               child: Container(
//                 width: double.infinity,
//                 height: 250,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(12),
//
//                 ),
//                 child: _videoFile == null
//                     ? Center(child: Text("Tap to Upload Video", style: TextStyle(color: Colors.black,
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                 )))
//                     : ClipRRect(
//                   borderRadius: BorderRadius.circular(12),
//                       child: AspectRatio(
//                                         aspectRatio: _videoController!.value.aspectRatio,
//                                         child: Stack(
//                       alignment: Alignment.center,
//                       children: [
//                         VideoPlayer(_videoController!),
//                         IconButton(
//                           icon: Icon(_videoController!.value.isPlaying ? Icons.pause : Icons.play_arrow, color: Colors.black, size: 50),
//                           onPressed: () {
//                             setState(() {
//                               _videoController!.value.isPlaying ? _videoController!.pause() : _videoController!.play();
//                             });
//                           },
//                         ),
//                       ],
//                                         ),
//                                       ),
//                     ),
//               ),
//             ),
//             SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 GestureDetector(
//                   onTap: () => _showUploadOptions(_pickImage),
//                   child: Container(
//                     width: MediaQuery.of(context).size.width * 0.45,
//                     height: 220,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.white54, width: 2),
//                     ),
//                     child: _posterFile == null
//                         ? Center(child: Text(
//                         textAlign: TextAlign.center,
//                         "Tap to Upload Poster", style: TextStyle(color: Colors.black,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//
//                     )))
//                         : ClipRRect(
//                         borderRadius: BorderRadius.circular(12),
//                         child: Image.file(_posterFile!, fit: BoxFit.fill)),
//                   ),
//                 ),
//                 GestureDetector(
//                   onTap: () => _showUploadOptionsThumbnail(_pickThumbnailImage),
//                   child: Container(
//                     width: MediaQuery.of(context).size.width * 0.45,
//                     height: 220,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(color: Colors.white54, width: 2),
//                     ),
//                     child: _thumbnailFile == null
//                         ? Center(child: Text(
//                       textAlign: TextAlign.center,
//
//     "Tap to Upload Thumbnail", style: TextStyle(color: Colors.black,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     )))
//                         : ClipRRect(
//                         borderRadius: BorderRadius.circular(12),
//                         child: Image.file(_thumbnailFile!, fit: BoxFit.fill)),
//                   ),
//                 ),
//               ],
//             ),
//             SizedBox(height: 20),
//
//             GestureDetector(
//               onTap: () => _showAudioUploadOptions(),
//               child: Container(
//                 width: double.infinity,
//                 height: 120,
//                 padding: EdgeInsets.symmetric(horizontal: 16),
//                 decoration: BoxDecoration(
//
//                   borderRadius: BorderRadius.circular(10),
//                   color: Colors.white,
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     // Audio Display
//                     Expanded(
//                       child: Center(
//                         child: _uploadedAudioPath == null
//                             ? Text("Tap to Upload Audio", style: TextStyle(color: Colors.black,
//                         fontSize: 16,
//                           fontWeight: FontWeight.bold,
//
//
//                         ))
//                             : Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Icon(Icons.audiotrack, size: 40, color: Colors.blue),
//                             SizedBox(height: 5),
//                             Text("Audio Ready to Play", style: TextStyle(color: Colors.black,
//                               fontSize: 16,
//                               fontWeight: FontWeight.bold,)),
//                           ],
//                         ),
//                       ),
//                     ),
//                     IconButton(
//                       iconSize: 34,
//                       icon: Icon(
//                         _isRecording ? Icons.stop_circle : (_isPlaying ? Icons.stop : Icons.play_arrow),
//                       ),
//                       color: _isRecording ? Colors.red : (_isPlaying ? Colors.red : Colors.green),
//                       onPressed: _toggleAudioPlaybackOrRecording,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//
//             SizedBox(height: 20),
//
//             // Recording Indicator
//             if (_isRecording)
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Icon(Icons.mic, color: Colors.red, size: 30),
//                   SizedBox(width: 8),
//                   Text("Recording...", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
//                 ],
//               ),
//
//             TextField(
//               controller: titleController,
//               style: TextStyle(color: Colors.black),
//               decoration: _inputDecoration("Video Title",),
//
//             ),
//             SizedBox(height: 10),
//             TextField(
//               controller: descriptionController,
//               style: TextStyle(color: Colors.black),
//               maxLines: 3,
//               decoration: _inputDecoration("Description"),
//             ),
//             SizedBox(height: 10),
//             TextField(
//               controller: tagsController,
//               style: TextStyle(color: Colors.black),
//               decoration: _inputDecoration("Tags (Comma Separated)"),
//             ),
//             SizedBox(height: 10),
//             TextField(
//               controller: advisoryController,
//               style: TextStyle(color: Colors.black),
//               decoration: _inputDecoration("Content Advisory"),
//             ),
//             SizedBox(height: 10),
//             TextField(
//               controller: starringController,
//               style: TextStyle(color: Colors.black),
//               decoration: _inputDecoration("Starring"),
//             ),
//             SizedBox(height: 10),
//             TextField(
//               controller: producedByController,
//               style: TextStyle(color: Colors.black),
//               decoration: _inputDecoration("Produced by"),
//             ),
//             SizedBox(height: 10),
//             TextField(
//               controller: writtenByController,
//               style: TextStyle(color: Colors.black),
//               decoration: _inputDecoration("Written by"),
//             ),
//             SizedBox(height: 10), // Spacing between TextField and Dropdown
//             CustomDropdown(dropdownItems: categories, hintText: 'Select Category',),
//             SizedBox(height: 10,),
//             CustomDropdown(dropdownItems: rating, hintText: 'Content Rating',),
//
//
//
//
//
//
//             SizedBox(height: 30),
//             Center(
//               child: Container(
//                 height: 45,
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blue.shade50,
//                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                   ),
//                   onPressed: () {
//                     showDialog(
//                       context: context,
//                       barrierDismissible: true,
//                       builder: (BuildContext context) {
//                         return AlertDialog(
//                           backgroundColor: Colors.white,
//                           title: Text("Upload Content"),
//                           content: Text("Your content has been uploaded successfully."),
//                           actions: [
//                             TextButton(
//                               onPressed: () {
//                                  Navigator.pop(context);
//
//                               },
//                               child: Text("Cancel", style: TextStyle(fontWeight: FontWeight.w700)),
//                             ),
//                             TextButton(
//                               onPressed: () {
//
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (context) => HomeScreen(),
//                                   ),
//                                 );
//                               },
//                               child: Text("Next", style: TextStyle(fontWeight: FontWeight.w700)),
//                             ),
//                           ],
//                         );
//                       },
//                     );
//
//                   },
//                   child: Center(child: Text("Upload Content", style: TextStyle(color: Colors.black,fontSize: 18, fontWeight: FontWeight.bold))),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//
//   InputDecoration _inputDecoration(String hint) {
//     return InputDecoration(
//       hintText: hint,
//       hintStyle: TextStyle(color: Colors.black, fontSize: 16,
//         fontWeight: FontWeight.bold,),
//       filled: true,
//       fillColor: Colors.white,
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(8),
//         borderSide: BorderSide(color: Colors.white, width: 0),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(8),
//         borderSide: BorderSide(color: Colors.white, width: 0), // Border when focused
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(8),
//         borderSide: BorderSide(color: Colors.white, width: 0), // Normal border color
//       ),
//     );
//   }
//
//
//   InputDecoration _inputDecorationDropDown(String hint) {
//     return InputDecoration(
//       hintText: hint,
//       hintStyle: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
//       filled: true,
//       fillColor: Colors.white,
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(8),
//         borderSide: BorderSide(color: Colors.white, width: 0), // Border color
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(8),
//         borderSide: BorderSide(color: Colors.white, width: 0), // Border when focused
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(8),
//         borderSide: BorderSide(color: Colors.white, width: 0), // Normal border color
//       ),
//       contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//     );
//   }
//
// }
//
//
// class CustomDropdown extends StatefulWidget {
//   final List<String> dropdownItems;
//  // List of values for the dropdown
//   final String hintText;
//
//   CustomDropdown({required this.dropdownItems, required this.hintText});
//
//   @override
//   _CustomDropdownState createState() => _CustomDropdownState();
// }
//
// class _CustomDropdownState extends State<CustomDropdown> {
//   String? selectedValue;
//
//   @override
//   Widget build(BuildContext context) {
//     return DropdownButtonFormField<String>(
//       decoration: _inputDecoration(widget.hintText),
//       value: selectedValue,
//       items: widget.dropdownItems.map((String item) {
//         return DropdownMenuItem(
//           value: item,
//           child: Text(
//             item,
//             style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
//           ),
//         );
//       }).toList(),
//       onChanged: (String? newValue) {
//         setState(() {
//           selectedValue = newValue;
//         });
//       },
//       dropdownColor: Colors.white, // Background color of dropdown
//       icon: Icon(Icons.arrow_drop_down, color: Colors.black), // Dropdown icon color
//       style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold), // Selected text style
//     );
//   }
//
//   InputDecoration _inputDecoration(String hint) {
//     return InputDecoration(
//       hintText: hint,
//       hintStyle: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
//       filled: true,
//       fillColor: Colors.white,
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(8),
//         borderSide: BorderSide(color: Colors.white, width: 0), // Border color
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(8),
//         borderSide: BorderSide(color: Colors.white, width: 0), // Border when focused
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(8),
//         borderSide: BorderSide(color: Colors.white, width: 0), // Normal border color
//       ),
//       contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//     );
//   }
// }
//
