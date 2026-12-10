import 'dart:io';
import 'dart:developer';
import 'package:auraq_publications/presentation/views/pages/video_msg_chat_room.dart';
import 'package:chewie/chewie.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sound/public/flutter_sound_player.dart';
import 'package:flutter_sound/public/flutter_sound_recorder.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:video_player/video_player.dart';
import '../../../main.dart';
import '../../../model/chat_room_model.dart';
import '../../../model/message_model.dart';
import '../../../model/user_model_chat.dart';
import '../../../model/user_model_profile.dart';
import '../google_map_screen/google_map_screen.dart';
import '../live_chat/home_page.dart';
import 'package:table_calendar/table_calendar.dart';


class ChatRoomPage extends StatefulWidget {
  final UserModelChat targetUser;
  final ChatRoomModel chatRoom;
  final UserModelChat userModel;
  final User firebaseUser;

  const ChatRoomPage({
    super.key,
    required this.targetUser,
    required this.chatRoom,
    required this.userModel,
    required this.firebaseUser,
  });

  @override
  State<ChatRoomPage> createState() => _ChatRoomPageState();
}

class _ChatRoomPageState extends State<ChatRoomPage> {
  TextEditingController messageController = TextEditingController();
  TextEditingController editController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  String? _imageUrl;
  CroppedFile? imageFile;
  final FlutterSoundRecorder _audioRecorder = FlutterSoundRecorder();
  final FlutterSoundPlayer _audioPlayer = FlutterSoundPlayer();
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;
  bool _isRecording = false;
  String? _audioPath;
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();

  final ValueNotifier<String?> _currentPlayingId = ValueNotifier<String?>(null);

// Audio control methods
  Future<void> _playAudio(String url, String messageId) async {
    if (_currentPlayingId.value != null) {
      await _audioPlayer.stopPlayer(); // Stop any existing playback
    }

    _currentPlayingId.value = messageId;
    await _audioPlayer.startPlayer(
      fromURI: url,
      whenFinished: () {
        _currentPlayingId.value = null; // Auto-reset on completion
      },
    );
  }

  Future<void> _stopAudio() async {
    await _audioPlayer.stopPlayer();
    _currentPlayingId.value = null;
  }

  @override
  void initState() {
    super.initState();
    _initAudioRecorder();
  }

  Future<void> _initAudioRecorder() async {
    await _audioRecorder.openRecorder();
    await _audioPlayer.openPlayer();
  }

  Future<void> _startRecording() async {
    if (await Permission.microphone.request().isGranted) {
      final directory = await getTemporaryDirectory();
      final path = '${directory.path}/audio_message.aac';
      await _audioRecorder.startRecorder(toFile: path);
      setState(() {
        _isRecording = true;
        _audioPath = path;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Microphone permission denied')),
      );
    }
  }

  Future<void> _stopRecording() async {
    await _audioRecorder.stopRecorder();
    setState(() {
      _isRecording = false;
    });
    _uploadAudioFile();
  }

  Future<void> _uploadAudioFile() async {
    if (_audioPath == null) return;

    File file = File(_audioPath!);
    String fileName = DateTime.now().millisecondsSinceEpoch.toString();
    Reference storageRef =
    FirebaseStorage.instance.ref().child('chat_audio/$fileName');
    UploadTask uploadTask = storageRef.putFile(file);
    TaskSnapshot taskSnapshot = await uploadTask;
    String audioUrl = await taskSnapshot.ref.getDownloadURL();
    setState(() {
      _audioPath = null;
    });

    // Send the audio URL as a message
    MessageModel newMessage = MessageModel(
      messageId: uuid.v1(),
      sender: widget.userModel.uid,
      createdon: DateTime.now(),
      audioUrl: audioUrl,
      date: DateTime.now(),
      seen: false,
    );
    await FirebaseFirestore.instance
        .collection("chatrooms")
        .doc(widget.chatRoom.chatroomid)
        .collection("messages")
        .doc(newMessage.messageId)
        .set(newMessage.toMap());
    widget.chatRoom.lastMessage = "Audio";
    await FirebaseFirestore.instance
        .collection("chatrooms")
        .doc(widget.chatRoom.chatroomid)
        .set(widget.chatRoom.toMap());

    log("Audio Message Sent");
  }

  // Add to your state class
  Future<void> _pickAndUploadVideo() async {
    final XFile? video = await _picker.pickVideo(source: ImageSource.gallery);
    if (video != null) {
      _uploadVideoFile(File(video.path));
    }
  }

  Future<void> _recordAndUploadVideo() async {
    final XFile? video = await _picker.pickVideo(source: ImageSource.camera);
    if (video != null) {
      _uploadVideoFile(File(video.path));
    }
  }

  Future<void> _uploadVideoFile(File videoFile) async {
    String fileName = DateTime.now().millisecondsSinceEpoch.toString();
    Reference storageRef = FirebaseStorage.instance.ref().child('chat_videos/$fileName');
    UploadTask uploadTask = storageRef.putFile(videoFile);
    TaskSnapshot taskSnapshot = await uploadTask;
    String videoUrl = await taskSnapshot.ref.getDownloadURL();

    // Send video message
    MessageModel newMessage = MessageModel(
      messageId: uuid.v1(),
      sender: widget.userModel.uid,
      createdon: DateTime.now(),
      videoUrl: videoUrl,
      date: DateTime.now(),
      seen: false,
    );

    await FirebaseFirestore.instance
        .collection("chatrooms")
        .doc(widget.chatRoom.chatroomid)
        .collection("messages")
        .doc(newMessage.messageId)
        .set(newMessage.toMap());

    widget.chatRoom.lastMessage = "Video";
    await FirebaseFirestore.instance
        .collection("chatrooms")
        .doc(widget.chatRoom.chatroomid)
        .set(widget.chatRoom.toMap());
  }




  @override
  void dispose() {
    _currentPlayingId.dispose(); // Add this line
    _audioRecorder.closeRecorder();
    _audioPlayer.closePlayer();
    _videoController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  void sendMessage() async {
    String msg = messageController.text.trim();
    messageController.clear();
    if (msg.isNotEmpty || _imageUrl != null) {
      MessageModel newMessage = MessageModel(
        messageId: uuid.v1(),
        sender: widget.userModel.uid,
        createdon: DateTime.now(),
        text: msg.isNotEmpty ? msg : null,
        // text: msg,
        imageUrl: _imageUrl,
        date: DateTime.now(),
        seen: false,
      );

      await FirebaseFirestore.instance
          .collection("chatrooms")
          .doc(widget.chatRoom.chatroomid)
          .collection("messages")
          .doc(newMessage.messageId)
          .set(newMessage.toMap());

      widget.chatRoom.lastMessage = msg.isNotEmpty ? msg : "Image";
      await FirebaseFirestore.instance
          .collection("chatrooms")
          .doc(widget.chatRoom.chatroomid)
          .set(widget.chatRoom.toMap());

      log("Message Sent");
      setState(() {
        _imageUrl = null; // Reset the image URL after sending
      });
    }
  }

  void editMessage(MessageModel message) async {
    if (editController.text.isNotEmpty) {
      FirebaseFirestore.instance
          .collection("chatrooms")
          .doc(widget.chatRoom.chatroomid)
          .collection("messages")
          .doc(message.messageId)
          .update({"text": editController.text});

      log("Message Edited");
    }
  }

  void deleteMessage(MessageModel message) async {
    FirebaseFirestore.instance
        .collection("chatrooms")
        .doc(widget.chatRoom.chatroomid)
        .collection("messages")
        .doc(message.messageId)
        .delete();

    log("Message Deleted");
  }

  Future<void> _pickAndUploadImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      File file = File(image.path);
      String fileName = DateTime.now().millisecondsSinceEpoch.toString();
      Reference storageRef =
      FirebaseStorage.instance.ref().child('chat_images/$fileName');
      UploadTask uploadTask = storageRef.putFile(file);
      TaskSnapshot taskSnapshot = await uploadTask;
      String imageUrl = await taskSnapshot.ref.getDownloadURL();

      setState(() {
        _imageUrl = imageUrl; // Store the image URL
      });

      // Optionally, send the image immediately after uploading
      sendMessage();
    }
  }

  Future<void> _pickAndUploadImageFromCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      File file = File(image.path);
      String fileName = DateTime.now().millisecondsSinceEpoch.toString();
      Reference storageRef =
      FirebaseStorage.instance.ref().child('chat_images/$fileName');
      UploadTask uploadTask = storageRef.putFile(file);
      TaskSnapshot taskSnapshot = await uploadTask;
      String imageUrl = await taskSnapshot.ref.getDownloadURL();

      setState(() {
        _imageUrl = imageUrl; // Store the image URL
      });

      // Optionally, send the image immediately after uploading
      sendMessage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.white,
              backgroundImage:
              NetworkImage(widget.targetUser.profilepic.toString()),
            ),
            SizedBox(width: 10),
            Text(
              widget.targetUser.fullname.toString(),
              style: TextStyle(color: Colors.white, fontSize: 19),
            ),
          ],
        ),
        backgroundColor: Colors.blue,
        leading: IconButton(
          iconSize: 26,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => HomePageChat(
                  userModel: widget.userModel,
                  firebaseUser: widget.firebaseUser,
                ),
              ),
            );
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection("chatrooms")
                    .doc(widget.chatRoom.chatroomid)
                    .collection("messages")
                    .orderBy("createdon", descending: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.active) {
                    if (snapshot.hasData) {
                      QuerySnapshot dataSnapshot =
                      snapshot.data as QuerySnapshot;
                      return ListView.builder(
                        reverse: true,
                        itemCount: dataSnapshot.docs.length + 1,
                        // Increase item count by 1 for the encryption message
                        itemBuilder: (context, index) {
                          if (index == dataSnapshot.docs.length) {
                            // Display the encryption message at the bottom
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 13),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 25.0),
                                  child: GestureDetector(
                                    onTap: () {
                                      showModalBottomSheet(
                                        backgroundColor: Colors.white,
                                        context: context,
                                        builder: (context) {
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 25),
                                            child: SingleChildScrollView(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  SizedBox(
                                                    height: 15,
                                                  ),
                                                  Image.asset(
                                                      "assets/images/encryption.png",
                                                      width: 100,
                                                      height: 100),
                                                  SizedBox(
                                                    height: 20,
                                                  ),
                                                  Center(
                                                    child: Text(
                                                      "Your chats are private",
                                                      style: TextStyle(
                                                          fontSize: 18,
                                                          fontWeight:
                                                          FontWeight.w500,
                                                          color: Colors.black),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 20,
                                                  ),
                                                  Text(
                                                    "End-to-end encryption keeps your personal messages and calls "
                                                        "between you and the people you choose. Not even Auraq Publications"
                                                        " can read or listen to them. This includes your:",
                                                    style: TextStyle(
                                                        fontSize: 14,
                                                        color: Colors.black87),
                                                    textAlign:
                                                    TextAlign.justify,
                                                  ),
                                                  SizedBox(
                                                    height: 20,
                                                  ),
                                                  Row(
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .center,
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                    children: [
                                                      Icon(
                                                        Icons.chat,
                                                        color: Colors.black87,
                                                        size: 17,
                                                      ),
                                                      SizedBox(
                                                        width: 5,
                                                      ),
                                                      Expanded(
                                                        child: Text(
                                                          "Text and voice messages",
                                                          style: TextStyle(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .black87),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: 12,
                                                  ),
                                                  Row(
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .center,
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                    children: [
                                                      Icon(
                                                        Icons.call,
                                                        color: Colors.black87,
                                                        size: 17,
                                                      ),
                                                      SizedBox(
                                                        width: 5,
                                                      ),
                                                      Expanded(
                                                        child: Text(
                                                          "Audio and video calls",
                                                          style: TextStyle(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .black87),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: 12,
                                                  ),
                                                  Row(
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .center,
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                    children: [
                                                      Icon(
                                                        Icons.photo,
                                                        size: 17,
                                                        color: Colors.black87,
                                                      ),
                                                      SizedBox(
                                                        width: 5,
                                                      ),
                                                      Expanded(
                                                        child: Padding(
                                                          padding:
                                                          const EdgeInsets
                                                              .only(top: 1),
                                                          child: Text(
                                                            "Photos, videos and documents",
                                                            style: TextStyle(
                                                                fontSize: 14,
                                                                color: Colors
                                                                    .black87),
                                                          ),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: 12,
                                                  ),
                                                  Row(
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .center,
                                                    mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                    children: [
                                                      Icon(
                                                        Icons.location_on_sharp,
                                                        size: 17,
                                                        color: Colors.black87,
                                                      ),
                                                      SizedBox(
                                                        width: 5,
                                                      ),
                                                      Expanded(
                                                        child: Text(
                                                          "Location sharing",
                                                          style: TextStyle(
                                                              fontSize: 14,
                                                              color: Colors
                                                                  .black87),
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: 20,
                                                  ),
                                                  Container(
                                                    width: double.infinity,
                                                    height: 37,
                                                    child: ElevatedButton(
                                                      onPressed: () {
                                                        Navigator.pop(context);
                                                      },
                                                      child: Row(
                                                        mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                        children: [
                                                          Padding(
                                                            padding:
                                                            const EdgeInsets
                                                                .only(
                                                                bottom:
                                                                2.0),
                                                            child: Icon(
                                                              Icons.arrow_back,
                                                              color:
                                                              Colors.white,
                                                              size: 18,
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            width: 5,
                                                          ),
                                                          Text(
                                                            "Back",
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontSize: 16),
                                                          ),
                                                        ],
                                                      ),
                                                      style: ElevatedButton
                                                          .styleFrom(
                                                          elevation: 0,
                                                          backgroundColor:
                                                          Colors.blue,
                                                          shape:
                                                          RoundedRectangleBorder(
                                                            borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                30),
                                                          )),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: 15,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    child: Container(
                                      padding: EdgeInsets.all(9),
                                      decoration: BoxDecoration(
                                        color: Color(0xffffedcd),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding:
                                            const EdgeInsets.only(top: 2.0),
                                            child: Icon(
                                                Icons.lock_outline_rounded,
                                                size: 12,
                                                color: Color(0xffff4e666f)),
                                          ),
                                          SizedBox(width: 3),
                                          Expanded(
                                            child: Text(
                                              "Messages are end-to-end encrypted. No one outside of this chat, not even Auraq Publications, can read them. Tap to learn more.",
                                              style: TextStyle(
                                                color: Color(0xff4e666f),
                                                fontSize: 12,
                                              ),
                                              textAlign: TextAlign.justify,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 15),
                              ],
                            );
                          }
                          MessageModel currentMessage = MessageModel.fromMap(
                            dataSnapshot.docs[index].data()
                            as Map<String, dynamic>,
                          );
                          bool isCurrentUserMessage =
                              currentMessage.sender == widget.userModel.uid;
                          String formattedTime = DateFormat('hh:mm a')
                              .format(currentMessage.date!);
                          return GestureDetector(
                            onLongPress: isCurrentUserMessage
                                ? () {
                              showMenuOptions(context, currentMessage);
                            }
                                : () {
                              showMenuOptionsOfTargetUser(
                                  context, currentMessage);
                            },
                            child: Padding(
                              padding:
                              const EdgeInsets.symmetric(horizontal: 6.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: isCurrentUserMessage
                                    ? MainAxisAlignment.end
                                    : MainAxisAlignment.start,
                                children: [
                                  if (!isCurrentUserMessage)
                                    CircleAvatar(
                                      radius: 21,
                                      backgroundColor: isCurrentUserMessage
                                          ? Colors.white
                                          : Colors.blue,
                                      backgroundImage: isCurrentUserMessage
                                          ? NetworkImage(
                                          widget.userModel.profilepic!)
                                          : NetworkImage(
                                          widget.targetUser.profilepic!),
                                    ),
                                  SizedBox(width: 7),
                                  Flexible(
                                    child: Container(
                                      margin: EdgeInsets.symmetric(vertical: 2),
                                      padding: EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 7),
                                      decoration: BoxDecoration(
                                        color: isCurrentUserMessage
                                            ? Colors.blue
                                            : Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          if (currentMessage.imageUrl != null)
                                            ClipRRect(
                                              borderRadius:
                                              BorderRadius.circular(8),
                                              child: Image.network(
                                                currentMessage.imageUrl!,
                                                width: 200,
                                                height: 200,
                                                fit: BoxFit.fill,
                                              ),
                                            ),
                                          if (currentMessage.text != null)
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 0.0),
                                              child: Text(
                                                currentMessage.text.toString(),
                                                style: TextStyle(
                                                  color: isCurrentUserMessage
                                                      ? Colors.white
                                                      : Colors.black,
                                                ),
                                                softWrap: true,
                                              ),
                                            ),

                                          if (currentMessage.audioUrl != null)
                                            ValueListenableBuilder<String?>(
                                              valueListenable:
                                              _currentPlayingId,
                                              builder: (context, currentId, _) {
                                                final isCurrentPlaying =
                                                    currentId ==
                                                        currentMessage
                                                            .messageId;
                                                return GestureDetector(
                                                  onTap: () => isCurrentPlaying
                                                      ? _stopAudio()
                                                      : _playAudio(
                                                      currentMessage
                                                          .audioUrl!,
                                                      currentMessage
                                                          .messageId!),
                                                  child: Container(
                                                    padding: EdgeInsets.all(0),
                                                    decoration: BoxDecoration(
                                                      color:
                                                      isCurrentUserMessage
                                                          ? Colors.blue
                                                          : Colors.white,
                                                      borderRadius:
                                                      BorderRadius.circular(
                                                          10),
                                                    ),
                                                    child: Row(
                                                      mainAxisSize:
                                                      MainAxisSize.min,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment
                                                          .center,
                                                      children: [
                                                        Icon(
                                                          isCurrentPlaying
                                                              ? Icons.stop
                                                              : Icons
                                                              .play_arrow,
                                                          color:
                                                          isCurrentUserMessage
                                                              ? Colors.white
                                                              : Colors
                                                              .black,
                                                        ),
                                                        SizedBox(width: 5),
                                                        Text(

                                                          "Audio Message",
                                                          style: TextStyle(
                                                            color:
                                                            isCurrentUserMessage
                                                                ? Colors
                                                                .white
                                                                : Colors
                                                                .black,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                );
                                              },
                                            ),

                                          if (currentMessage.videoUrl != null)
                                            VideoMessagePlayer(
                                              videoUrl: currentMessage.videoUrl!,
                                              isCurrentUser: isCurrentUserMessage,
                                            ),
                                          Padding(
                                            padding:
                                            const EdgeInsets.only(top: 2.0),
                                            child: Text(
                                              formattedTime,
                                              style: TextStyle(
                                                fontSize: 8,
                                                color: isCurrentUserMessage
                                                    ? Colors.white70
                                                    : Colors.black54,
                                              ),
                                              textAlign: TextAlign.right,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 7,
                                  ),
                                  if (isCurrentUserMessage)
                                    CircleAvatar(
                                      radius: 21,
                                      backgroundColor: Colors.white,
                                      backgroundImage: NetworkImage(
                                          widget.userModel.profilepic!),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text(
                            "An error occurred! Please check your internet connection!"),
                      );
                    } else {
                      return Center(
                        child: Text("Say Hi to your new friend"),
                      );
                    }
                  } else {
                    return Center(
                      child: CircularProgressIndicator(
                        color: Colors.blue,
                      ),
                    );
                  }
                },
              ),
            ),
            Container(
              padding: EdgeInsets.all(8.0),
              child: Column(
                children: [
                  if (_imageUrl != null)
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          _imageUrl!,
                          width: 100,
                          height: 100,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Flexible(
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          color: Colors.white,
                          elevation: 4,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: TextField(
                              keyboardType: TextInputType.multiline,
                              maxLines: 4,
                              minLines: 1,
                              controller: messageController,
                              decoration: InputDecoration(
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                    vertical: 13, horizontal: 10),
                                prefixIcon: Icon(
                                  Icons.message,
                                  color: Colors.grey,
                                ),
                                // prefixIcon: IconButton(onPressed: _pickAndUploadImage, icon: Icon(Icons.image)),
                                // suffixIcon: Row(
                                //   crossAxisAlignment: CrossAxisAlignment.center,
                                //   mainAxisSize: MainAxisSize.min,
                                //   children: [
                                //     IconButton(
                                //       onPressed: _pickAndUploadVideo,
                                //       icon: Icon(Icons.video_library),
                                //     ),
                                //     IconButton(
                                //       onPressed: _recordAndUploadVideo,
                                //       icon: Icon(Icons.videocam),
                                //     ),
                                //     IconButton(
                                //         onPressed: _pickAndUploadImage,
                                //         icon: Icon(Icons.image)),
                                //     IconButton(
                                //         onPressed:
                                //         _pickAndUploadImageFromCamera,
                                //         icon: Icon(Icons.camera_alt)),
                                //   ],
                                // ),

                                suffixIcon: IconButton(onPressed: (){
                                  showModalBottomSheet(
                                    backgroundColor: Color(0xffF7F8FA),
                                    context: context,
                                    builder: (context) {
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 25),
                                        child: SingleChildScrollView(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              SizedBox(
                                                height: 15,
                                              ),

                                              Center(
                                                child: Container(
                                                  width: 100,
                                                  height: 100,
                                                  decoration: BoxDecoration(
                                                    borderRadius: BorderRadius.circular(15),
                                                    image: DecorationImage(image: AssetImage("assets/images/mediaimag.avif"),
                                                      fit: BoxFit.fill,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              SizedBox(
                                                height: 15,
                                              ),
                                              Center(child: Text("Select your Media from",
                                                style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight:
                                                    FontWeight.w500,
                                                    color: Colors.black),)),
                                              SizedBox(
                                                height: 15,
                                              ),
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                children: [
                                                  GestureDetector(
                                                    onTap : () {
                                                      _pickAndUploadImage();
                                                      Navigator.pop(context);
                                                    },
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        Container(
                                                          padding : EdgeInsets.all(10),
                                                          decoration: BoxDecoration(
                                                              color : Colors.white,
                                                              borderRadius: BorderRadius.circular(10),
                                                              border: Border.all(width: 0.5, color: Colors.black)
                                                          ),
                                                          child: Center(
                                                            child: Icon(Icons.image_rounded,

                                                              color: Color(0xff017cfd),),
                                                          ),
                                                        ),
                                                        SizedBox(height : 6),
                                                        Text("Gallery" ,
                                                          style: TextStyle(
                                                              color: Colors.black
                                                          ),)
                                                      ],
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: (){
                                                      _pickAndUploadImageFromCamera();
                                                      Navigator.pop(context);
                                                    },
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        Container(
                                                          padding : EdgeInsets.all(10),
                                                          decoration: BoxDecoration(
                                                              color : Colors.white,
                                                              borderRadius: BorderRadius.circular(10),
                                                              border: Border.all(width: 0.5, color: Colors.black)
                                                          ),
                                                          child: Center(
                                                            child: Icon(Icons.camera_alt, color: Color(0xfff70272),),
                                                          ),
                                                        ),
                                                        SizedBox(height : 6),
                                                        Text("Camera" ,
                                                          style: TextStyle(
                                                              color: Colors.black
                                                          ),)
                                                      ],
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap : (){
                                                      _recordAndUploadVideo();
                                                      Navigator.pop(context);

                                                    },


                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        Container(
                                                          padding : EdgeInsets.all(10),
                                                          decoration: BoxDecoration(
                                                              color : Colors.white,
                                                              borderRadius: BorderRadius.circular(10),
                                                              border: Border.all(width: 0.5, color: Colors.black)
                                                          ),
                                                          child: Center(
                                                            child: Icon(Icons.videocam, color: Color(0xff01d299)),
                                                          ),
                                                        ),
                                                        SizedBox(height : 6),
                                                        Text("Video" ,
                                                          style: TextStyle(
                                                              color: Colors.black
                                                          ),)
                                                      ],
                                                    ),
                                                  ),


                                                ],
                                              ),
                                              SizedBox(height: 15,),
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                children: [
                                                  GestureDetector(
                                                    onTap : (){
                                                      _pickAndUploadVideo();
                                                      Navigator.pop(context);
                                                    },

                                                    child: Column(
                                                      crossAxisAlignment : CrossAxisAlignment.center,
                                                      children: [
                                                        Container(
                                                          padding : EdgeInsets.all(10),
                                                          decoration: BoxDecoration(
                                                              color : Colors.white,
                                                              borderRadius: BorderRadius.circular(10),
                                                              border: Border.all(width: 0.5, color: Colors.black)
                                                          ),
                                                          child: Center(
                                                            child: Icon(Icons.video_library, color: Color(0xff8465ff),),
                                                          ),
                                                        ),
                                                        SizedBox(height : 6),
                                                        Text("Storage" ,
                                                          style: TextStyle(
                                                              color: Colors.black
                                                          ),)
                                                      ],
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      _showCalendarBottomSheet();

                                                    },
                                                    child: Column(
                                                      crossAxisAlignment : CrossAxisAlignment.center,
                                                      children: [
                                                        Container(
                                                          padding : EdgeInsets.all(10),
                                                          decoration: BoxDecoration(
                                                              color : Colors.white,
                                                              borderRadius: BorderRadius.circular(10),
                                                              border: Border.all(width: 0.5, color: Colors.black)
                                                          ),
                                                          child: Center(
                                                            child: Icon(Icons.calendar_month, color: Color(0xfffb5817)),
                                                          ),
                                                        ),
                                                        SizedBox(height : 6),
                                                        Text("Calender" ,
                                                          style: TextStyle(
                                                              color: Colors.black
                                                          ),)
                                                      ],
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: (){
                                                      if (_isRecording) {
                                                        _stopRecording();
                                                      } else {
                                                        _startRecording();
                                                      }
                                                      Navigator.pop(context);
                                                    },
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        Container(
                                                          padding : EdgeInsets.all(10),
                                                          decoration: BoxDecoration(
                                                              color : Colors.white,
                                                              borderRadius: BorderRadius.circular(10),
                                                              border: Border.all(width: 0.5, color: Colors.black)
                                                          ),
                                                          child: Center(
                                                            child: Icon(Icons.mic, color: Color(0xffffb605),),
                                                          ),
                                                        ),
                                                        SizedBox(height : 6),
                                                        Text("Audio" ,
                                                          style: TextStyle(
                                                              color: Colors.black
                                                          ),)
                                                      ],
                                                    ),
                                                  ),


                                                ],
                                              ),
                                              SizedBox(height: 15,),
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () {
                                                      Navigator.pop(context);
                                                    },
                                                    child: Column(
                                                      crossAxisAlignment : CrossAxisAlignment.center,
                                                      children: [
                                                        Container(
                                                          padding : EdgeInsets.all(10),
                                                          decoration: BoxDecoration(
                                                              color : Colors.white,
                                                              borderRadius: BorderRadius.circular(10),
                                                              border: Border.all(width: 0.5, color: Colors.black)
                                                          ),
                                                          child: Center(
                                                            child: Icon(Icons.chat, color: Colors.red,),
                                                          ),
                                                        ),
                                                        SizedBox(height : 6),
                                                        Text("Chat" ,
                                                          style: TextStyle(
                                                              color: Colors.black
                                                          ),)
                                                      ],
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap : (){
                                                      Navigator.push(context,
                                                          MaterialPageRoute(builder:
                                                              (context) =>GoogleMapScreen(
                                                                userModel : widget.userModel,
                                                                firebaseUser: widget.firebaseUser,
                                                              )));
                                                    },

                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        Container(
                                                          padding : EdgeInsets.all(10),
                                                          decoration: BoxDecoration(
                                                              color : Colors.white,
                                                              borderRadius: BorderRadius.circular(10),
                                                              border: Border.all(width: 0.5, color: Colors.black)
                                                          ),
                                                          child: Center(
                                                            child: Icon(Icons.public, color: Colors.teal.shade600,),
                                                          ),
                                                        ),
                                                        SizedBox(height : 6),
                                                        Text("Map" ,
                                                          style: TextStyle(
                                                              color: Colors.black
                                                          ),)
                                                      ],
                                                    ),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      _showCalendarBottomSheet();

                                                    },
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.center,
                                                      children: [
                                                        Container(
                                                          padding : EdgeInsets.all(10),
                                                          decoration: BoxDecoration(
                                                              color : Colors.white,
                                                              borderRadius: BorderRadius.circular(10),
                                                              border: Border.all(width: 0.5, color: Colors.black)
                                                          ),
                                                          child: Center(
                                                            child: Icon(Icons.calendar_month, color: Colors.deepOrange,),
                                                          ),
                                                        ),
                                                        SizedBox(height : 6),
                                                        Text("Calender" ,
                                                          style: TextStyle(
                                                              color: Colors.black
                                                          ),)
                                                      ],
                                                    ),
                                                  ),



                                                ],
                                              ),
                                              SizedBox(
                                                height: 20,
                                              ),
                                              Container(
                                                width: double.infinity,
                                                height: 37,
                                                child: ElevatedButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                  child: Row(
                                                    mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .center,
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment
                                                        .center,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                        const EdgeInsets
                                                            .only(
                                                            bottom:
                                                            2.0),
                                                        child: Icon(
                                                          Icons.arrow_back,
                                                          color:
                                                          Colors.white,
                                                          size: 18,
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: 5,
                                                      ),
                                                      Text(
                                                        "Back",
                                                        style: TextStyle(
                                                            color: Colors
                                                                .white,
                                                            fontSize: 16),
                                                      ),
                                                    ],
                                                  ),
                                                  style: ElevatedButton
                                                      .styleFrom(
                                                      elevation: 0,
                                                      backgroundColor:
                                                      Colors.blue,
                                                      shape:
                                                      RoundedRectangleBorder(
                                                        borderRadius:
                                                        BorderRadius
                                                            .circular(
                                                            30),
                                                      )),
                                                ),
                                              ),
                                              SizedBox(
                                                height: 15,
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  );

                                }, icon: Icon(Icons.attach_file)),
                                hintText: 'Message',
                                hintStyle: TextStyle(color: Colors.grey),
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Row(
                      //   mainAxisSize: MainAxisSize.min,
                      //   children: [
                      //     IconButton(
                      //       onPressed: _pickAndUploadVideo,
                      //       icon: Icon(Icons.video_library),
                      //     ),
                      //     IconButton(
                      //       onPressed: _recordAndUploadVideo,
                      //       icon: Icon(Icons.videocam),
                      //     ),
                      //     // ... existing image and camera buttons
                      //   ],
                      // ),
                      SizedBox(width: 5),
                      IconButton(
                        padding: EdgeInsets.all(11),
                        iconSize: 23,
                        style: ButtonStyle(
                          backgroundColor:
                          MaterialStateProperty.all(Colors.green),
                          foregroundColor:
                          MaterialStateProperty.all(Colors.white),
                          shape: MaterialStateProperty.all(CircleBorder()),
                        ),
                        onPressed: () {
                          if (_isRecording) {
                            _stopRecording();
                          } else {
                            _startRecording();
                          }
                        },
                        icon: Icon(
                          _isRecording ? Icons.stop : Icons.mic,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 5),
                      IconButton(
                        padding: EdgeInsets.all(11),
                        iconSize: 23,
                        style: ButtonStyle(
                          backgroundColor:
                          MaterialStateProperty.all(Colors.blue),
                          foregroundColor:
                          MaterialStateProperty.all(Colors.white),
                          shape: MaterialStateProperty.all(CircleBorder()),
                        ),
                        onPressed: sendMessage,
                        icon: Icon(
                          Icons.send,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showMenuOptions(BuildContext context, MessageModel message) {
    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      builder: (context) {
        return Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.copy),
              title: Padding(
                padding: const EdgeInsets.only(top: 3.0),
                child: Text('Copy'),
              ),
              onTap: () {
                // Copy the message text to the clipboard
                Clipboard.setData(ClipboardData(text: message.text!));
                Navigator.pop(context);

                // Show a confirmation message
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Message copied to clipboard!'),
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.share),
              title: Padding(
                padding: const EdgeInsets.only(top: 3.0),
                child: Text('Share'),
              ),
              onTap: () {
                Navigator.pop(context);
                Share.share(message.text!);
              },
            ),
            ListTile(
              leading: Icon(Icons.edit),
              title: Padding(
                padding: const EdgeInsets.only(top: 3.0),
                child: Text('Edit'),
              ),
              onTap: () {
                Navigator.pop(context);
                editController.text =
                message.text!; // Pre-fill with current text
                showEditDialog(context, message);
              },
            ),
            ListTile(
              leading: Icon(
                Icons.delete,
                // color: Colors.red,
              ),
              title: Padding(
                padding: const EdgeInsets.only(top: 3.0),
                child: Text(
                  'Delete',
                  // style: TextStyle(color: Colors.red),
                ),
              ),
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      backgroundColor: Colors.white,
                      title: Center(child: Text('Delete Message')),
                      content: Text(
                        "Are you sure you want to delete this message?",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Color(0xff1E1A15),
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.black),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            deleteMessage(message);
                            Navigator.pop(context);
                          },
                          child: Text(
                            'Delete',
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.red),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ],
        );
      },
    );
  }

  void showMenuOptionsOfTargetUser(BuildContext context, MessageModel message) {
    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      builder: (context) {
        return Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.copy),
              title: Padding(
                padding: const EdgeInsets.only(top: 3.0),
                child: Text('Copy'),
              ),
              onTap: () {
                // Copy the message text to the clipboard
                Clipboard.setData(ClipboardData(text: message.text!));
                Navigator.pop(context);

                // Show a confirmation message
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Message copied to clipboard!'),
                  ),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.share),
              title: Padding(
                padding: const EdgeInsets.only(top: 3.0),
                child: Text('Share'),
              ),
              onTap: () {
                Navigator.pop(context);
                Share.share(message.text!);
              },
            ),
          ],
        );
      },
    );
  }

  void showEditDialog(BuildContext context, MessageModel message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Center(
              child: Text(
                'Edit Message',
                style: TextStyle(color: Colors.black),
              )),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Image.asset("assets/images/logo_two-removebg-preview.png",
              //   width: 70,
              //   height: 70,),
              // SizedBox(height: 8,),
              Container(
                height: 95.5,
                child: TextField(
                  keyboardType: TextInputType.multiline,
                  maxLines: 4,
                  // Allows text to wrap and go to the next line
                  minLines: 1,
                  controller: editController,
                  // decoration: InputDecoration(hintText: "Edit your message"),
                  decoration: InputDecoration(
                    contentPadding:
                    EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.black, width: 0.5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                          color: Theme.of(context).primaryColor, width: 0.5),
                    ),
                    hintText: 'Edit your message',
                    hintStyle: TextStyle(
                      fontSize: 9,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  // scrollPadding: EdgeInsets.all(20),
                ),
              ),
            ],
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    editMessage(message);
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Save',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.blue),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
  void _showCalendarBottomSheet() {
    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Events",
                  style: TextStyle(
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff000000),
                  ),
                ),
                const SizedBox(height: 8.0),
                TableCalendar(
                  focusedDay: _focusedDay,
                  firstDay: DateTime(2000),
                  lastDay: DateTime(2100),
                  selectedDayPredicate: (day) {
                    return isSameDay(_selectedDay, day);
                  },
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  calendarStyle: CalendarStyle(
                    todayDecoration: BoxDecoration(
                      color: Colors.redAccent,
                      shape: BoxShape.circle,
                    ),
                    selectedDecoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    selectedTextStyle: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                    todayTextStyle: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  headerStyle: const HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                    titleTextStyle: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                    leftChevronIcon: Icon(Icons.chevron_left, color: Colors.red),
                    rightChevronIcon: Icon(Icons.chevron_right, color: Colors.red),
                  ),
                ),
                const SizedBox(height: 15.0),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: Container(
                      width: MediaQuery.of(context).size.width * 1,
                      height: 58,
                      decoration: BoxDecoration(
                          color: Color(0xffEF1826),
                          borderRadius: BorderRadius.circular(100)
                      ),
                      child:
                      // RoundedButton(btnName: "Save" , textStyle: TextStyle(
                      //   fontSize: 16, fontWeight: FontWeight.bold,
                      //   color: Colors.white,
                      // ),
                      //   borderRadius: BorderRadius.circular(100),
                      //   bgColor: Color(0xffEF1826),
                      //   callback: () {
                      //     Navigator.pop(context);
                      //   },
                      // ),
                      ElevatedButton(onPressed: (){
                        Navigator.pop(context);
                      }, child: Text("Save", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,
                          color: Colors.white),),
                        style: ElevatedButton.styleFrom(
                            backgroundColor:Color(0xffEF1826),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(100),

                            )
                        ),
                      )
                  ),
                ),

              ],
            ),
          ),
        );
      },
    );
  }
}