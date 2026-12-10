import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class LikedProfilesScreen extends StatefulWidget {
  @override
  _LikedProfilesScreenState createState() => _LikedProfilesScreenState();
}

class _LikedProfilesScreenState extends State<LikedProfilesScreen> {
  List<Map<String, String>> likedProfiles = [];
  List<Map<String, String>> filteredProfiles = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadLikedProfiles();
  }
  

  Future<void> _loadLikedProfiles() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? likedData = prefs.getString('likedProfiles');

    if (likedData != null && likedData.isNotEmpty) {
      List<dynamic> decodedList = json.decode(likedData);
      List<Map<String, String>> tempProfiles =
      decodedList.map((item) => Map<String, String>.from(item)).toList();

      // Remove duplicates using userId
      Set<String> seenUserIds = {};
      likedProfiles = tempProfiles.where((profile) {
        final userId = profile['userId']!;
        if (seenUserIds.contains(userId)) {
          return false;
        } else {
          seenUserIds.add(userId);
          return true;
        }
      }).toList();

      setState(() {
        filteredProfiles = likedProfiles;
      });

      print("Loaded Liked Profiles: $likedProfiles");
    }
  }


  Future<void> _deleteProfile(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      likedProfiles.removeAt(index);
      filteredProfiles = List.from(likedProfiles);
    });
    await prefs.setString('likedProfiles', json.encode(likedProfiles));
  }

  void _searchProfiles(String query) {
    setState(() {
      filteredProfiles = likedProfiles
          .where((profile) =>
          profile['name']!.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Liked Profiles", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              width: double.infinity,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: searchController,
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  labelText: "Search",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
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
                      color: Colors.red, // Default color (theme-based)
                      width: 0.5, // Border width remains 0.5px
                    ),
                  ),
                ),
                onChanged: _searchProfiles,
              ),
            ),
          ),
          Expanded(
            child: filteredProfiles.isEmpty
                ? Center(child: Text("No liked profiles yet", style: TextStyle(fontWeight: FontWeight.bold,
            color: Colors.black),))
                : ListView.builder(
              itemCount: filteredProfiles.length,
              itemBuilder: (context, index) {
                return Card(
                  color: Colors.white,
                  margin: EdgeInsets.all(8),
                  child: ListTile(
                    onTap: (){
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (context) => PeopleProfileVanesa(
                      //       img: filteredProfiles[index]['image']!,
                      //       name: filteredProfiles[index]['name']!,
                      //       location: filteredProfiles[index]['city']!,
                      //     ),
                      //   ),
                      // );
                    },
                    leading:
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(image: AssetImage(filteredProfiles[index]['image']!,
                        ),fit: BoxFit.fill),
                      ),
                    ),
                    title: Text(filteredProfiles[index]['name']!, style: TextStyle(color: Colors.black),),
                    subtitle: Text(filteredProfiles[index]['city']!),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      // onPressed: () => _deleteProfile(index),
                    onPressed: () {
                      showDialog(context: context, builder: (BuildContext context) {
                        return AlertDialog(
                          backgroundColor: Colors.white,
                          title: Text('Remove ' + filteredProfiles[index]['name']!),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Image.asset(filteredProfiles[index]['image']!, height: 100, fit: BoxFit.fill,),
                              SizedBox(height: 10),
                              Text('Are you sure you want to remove '
                                + filteredProfiles[index]['name']! + ' from Favourite List!',
                                style: TextStyle(fontSize: 12, color: Colors.black),
                              ),
                            ],
                          ),
                          actions: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                TextButton(
                                  child: Text('Cancel', style: TextStyle(fontWeight: FontWeight.w600),),
                                  onPressed: () => Navigator.of(context).pop(),
                                ),
                                SizedBox(width: 6,),
                                TextButton(
                                  child: Text('Remove', style: TextStyle(fontWeight: FontWeight.w600),),
                                  onPressed: () {
                                    _deleteProfile(index);
                                    Navigator.pop(context);
                                  },
                                ),
                              ],
                            ),
                          ],
                        );
                      });

                    },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
