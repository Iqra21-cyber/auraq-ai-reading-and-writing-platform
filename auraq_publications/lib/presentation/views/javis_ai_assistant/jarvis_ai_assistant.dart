import 'package:flutter/material.dart';
import 'package:auraq_publications/key_constants/key_constants.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:avatar_glow/avatar_glow.dart';

import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../model/user_model_chat.dart';
import '../chat_gpt/ai_chat_board.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:url_launcher/url_launcher_string.dart';


class JarvisHome extends StatefulWidget {
  final UserModelChat userModel;
  final User firebaseUser;

  const JarvisHome({super.key, required this.userModel, required this.firebaseUser});


  @override
  State<JarvisHome> createState() => _JarvisHomeState();
}

class _JarvisHomeState extends State<JarvisHome> {


  bool _isSpeaking = false;

  Future<void> _speak(String text) async {
    _isSpeaking = true;
    await _flutterTts.setLanguage("en-US");
    await _flutterTts.setVoice({"name": "en-us-x-sfg#male_1-local", "locale": "en-US"});
    await _flutterTts.setPitch(1);
    await _flutterTts.setSpeechRate(0.5);

    _flutterTts.setCompletionHandler(() {
      _isSpeaking = false;
    });

    await _flutterTts.speak(text);
  }

  Future<void> stopSpeaking() async {
    if (_isSpeaking) {
      await _flutterTts.stop();
      _isSpeaking = false;
    }
  }


  void openUrl(String url) async {
    if (!await launchUrlString(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }

  late stt.SpeechToText _speech;
  bool _isListening = false;
  final FlutterTts _flutterTts = FlutterTts();
  TextEditingController _controller = TextEditingController();
  bool _isLoading = false;
  final List<Message> _messages = [];

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
  }

  Map<String, String> musicLibrary = {
    "stealth": "https://www.youtube.com/watch?v=BLRFduFGrfI",
    "nazam": "https://youtu.be/KliEFgPTqP0?si=QLVEKs24A_hwn3xA",
    "programming": "https://youtu.be/ocDmB0muCC4?si=p5T9gLIJYWYm6Ig2"
  };


  Future<List<Map<String, dynamic>>> fetchTopHeadlines() async {
    const apiKey = 'f8412d378fc34aea8112fbcc01478d93';
    List<Map<String, dynamic>> articlesList = [];

    // Attempt to fetch news for Pakistan
    final urlPk = Uri.parse('https://newsapi.org/v2/top-headlines?country=pk&apiKey=$apiKey');
    final responsePk = await http.get(urlPk);

    if (responsePk.statusCode == 200) {
      final dataPk = jsonDecode(responsePk.body);
      final articlesPk = dataPk['articles'] as List;
      if (articlesPk.isNotEmpty) {
        articlesList = articlesPk.take(5).map((article) {
          return {
            'title': article['title'] ?? '',
            'imageUrl': article['urlToImage'] ?? '',
            'description': article['description'] ?? '',
            'content': article['content'] ?? '',
          };
        }).toList();
        return articlesList;
      }
    }

    // Fallback to fetching news for the United States
    final urlUs = Uri.parse('https://newsapi.org/v2/top-headlines?country=us&apiKey=$apiKey');
    final responseUs = await http.get(urlUs);

    if (responseUs.statusCode == 200) {
      final dataUs = jsonDecode(responseUs.body);
      final articlesUs = dataUs['articles'] as List;
      if (articlesUs.isNotEmpty) {
        articlesList = articlesUs.take(5).map((article) {
          return {
            'title': article['title'] ?? '',
            'imageUrl': article['urlToImage'] ?? '',
            'description': article['description'] ?? '',
            'content': article['content'] ?? '',
          };
        }).toList();
        return articlesList;
      }
    }

    throw Exception('Failed to load news');
  }

  Future<bool> handlePrompt(String prompt) async {

    prompt = prompt.toLowerCase().trim();

    if (prompt.contains("open google")) {
      openUrl("https://google.com");
      return true;
    } else if (prompt.contains("open youtube")) {
      openUrl("https://youtube.com");
      return true;
    } else if (prompt.contains("open facebook")) {
      openUrl("https://facebook.com");
      return true;
    } else if (prompt.contains("open instagram")) {
      openUrl("https://instagram.com");
      return true;
    } else if (prompt.contains("open whatsapp web")) {
      openUrl("https://web.whatsapp.com");
      return true;
    } else if (prompt.contains("open gmail")) {
      openUrl("https://mail.google.com");
      return true;
    } else if (prompt.contains("open github")) {
      openUrl("https://github.com");
      return true;
    } else if (prompt.contains("open chatgpt")) {
      openUrl("https://chat.openai.com");
      return true;
    } else if (prompt.contains("open linkedin")) {
      openUrl("https://linkedin.com");
      return true;
    } else if (prompt.contains("open twitter")) {
      openUrl("https://twitter.com");
      return true;
    } else if (prompt.contains("open amazon")) {
      openUrl("https://amazon.com");
      return true;
    }
    if (prompt.contains("news") || prompt.contains("tell me news")) {
      try {
        final articles = await fetchTopHeadlines();
        if (articles.isNotEmpty) {
          for (var article in articles) {
            _speak(article['title']);
          }
        } else {
          _speak("No news found.");
        }
      } catch (e) {
        _speak("Failed to fetch news.");
      }
    }
    else if (prompt.contains("play")) {
      for (final entry in musicLibrary.entries) {
        if (prompt.contains(entry.key)) {
          openUrl(entry.value);
          return true;
        }
      }
      final notFoundMsg = "No matching song found in music library.";
      _messages.add(Message(isUser: false, message: notFoundMsg, date: DateTime.now()));
      await _speak(notFoundMsg);
      return true;
    }

    return false; // not handled
  }



  Future<String> _getJarvisResponse(String prompt) async {
    final apiKey = groq_api_key;
    const apiUrl = "https://api.groq.com/openai/v1/chat/completions";

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          "Authorization": "Bearer $apiKey",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "model": "llama-3.3-70b-versatile",
          "messages": [
            {"role": "system", "content": "You are a helpful voice assistant named Jarvis."},
            {"role": "user", "content": prompt}
          ]
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data["choices"][0]["message"]["content"];
      } else {
        // 👇 This will show you the actual error
        print("GROQ API error: ${response.statusCode} → ${response.body}");
        return "Sorry, I couldn’t process that. [${response.statusCode}]";
      }
    } catch (e) {
      print("GROQ exception: $e");
      return "Sorry, something went wrong: $e";
    }
  }

  void _listen() async {
    await stopSpeaking(); // Stop ongoing TTS before listening

    if (!_isListening) {
      bool available = await _speech.initialize();
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(onResult: (val) async {
          setState(() {
            _controller.text = val.recognizedWords;
          });

          if (val.hasConfidenceRating && val.confidence > 0) {
            _speech.stop();
            setState(() => _isListening = false);
            _handleTextCommand(val.recognizedWords);
          }
        });
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }

  // void _handleTextCommand(String prompt) async {
  //   setState(() {
  //     _isLoading = true;
  //     _messages.add(Message(
  //       profileImageUrl: widget.userModel.profilepic,
  //       isUser: true,
  //       message: prompt,
  //       date: DateTime.now(),
  //     ));
  //   });
  //
  //   _controller.clear();
  //
  //   final handled = await handlePrompt(prompt);
  //   if (!handled) {
  //     final response = await _getJarvisResponse(prompt);
  //     setState(() {
  //       _messages.add(Message(isUser: false, message: response, date: DateTime.now()));
  //     });
  //     await _speak(response);
  //   }
  //
  //   setState(() {
  //     _isLoading = false;
  //   });
  // }
  void _handleTextCommand(String prompt) async {
    await stopSpeaking();

    setState(() {
      _isLoading = true;
      _messages.add(Message(
        profileImageUrl: widget.userModel.profilepic,

        isUser: true,
        message: prompt,
        date: DateTime.now(),
      ));
    });

    _controller.clear();

    final handled = await handlePrompt(prompt);
    if (!handled) {
      final response = await _getJarvisResponse(prompt);
      setState(() {
        _messages.add(Message(isUser: false, message: response, date: DateTime.now()));
      });
      await _speak(response);
    }

    setState(() {
      _isLoading = false;
    });
  }





  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(

        leading: IconButton(
          iconSize: 26,
          onPressed: () async {
            await stopSpeaking(); // Stop any TTS
            Navigator.pop(context);
            // await _flutterTts.stop(); // stops speaking immediately

          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        elevation: 0,
        // title: Text("🧠 Jarvis AI", style: TextStyle(color: Colors.white)),
        title: Text("Jarvis AI", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xff10A37F),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _messages.length + (_isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (_isLoading && index == _messages.length) {
                  return Center(child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: LoadingIndicator(),
                  ));
                }
                final msg = _messages[index];
                return Messages(
                  isUser: msg.isUser,
                  message: msg.message,
                  date: msg.date,
                  profileImageUrl: msg.profileImageUrl,
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextField(
                      controller: _controller,

                      decoration: InputDecoration(
                        prefixIcon: Image.asset("assets/images/metaicon.png", width: 20, height: 20,),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 13, horizontal: 10),
                        hintText: 'Message Jarvis...',
                        hintStyle: TextStyle(color: Colors.grey),
                      ),
                      onSubmitted: (value) => _handleTextCommand(value, ),
                    ),
                  ),
                ),
                SizedBox(width: 5,),
                IconButton(
                  padding: EdgeInsets.all(11),
                  iconSize: 23,
                  style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all(Color(0xff10A37F)),
                    foregroundColor: MaterialStateProperty.all(Colors.white),
                    shape: MaterialStateProperty.all(CircleBorder()),
                  ),
                  onPressed: () => _handleTextCommand(_controller.text,  ),
                  icon: Icon(Icons.send),
                ),
                AvatarGlow(
                  animate: _isListening,
                  glowColor: Colors.deepPurpleAccent,
                  endRadius: 30,
                  duration: const Duration(milliseconds: 2000),
                  repeat: true,
                  child: IconButton(
                    padding: EdgeInsets.all(11),
                    icon: Icon(_isListening ? Icons.mic : Icons.mic_none, size: 23,),
                    onPressed: _listen,
                    color: Colors.white,
                    style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all(Colors.blue),
                      shape: MaterialStateProperty.all(CircleBorder()),
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}