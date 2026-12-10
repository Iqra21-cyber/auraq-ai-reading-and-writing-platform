import 'package:auraq_publications/presentation/views/analytics_dashboard/viewers_analytics_screen.dart';
import 'package:flutter/material.dart';

import '../book_intro_screen_layout/books_intro_screen_layout.dart';
import '../book_intro_screen_layout/detail_screen.dart';
import 'analytics_dashboard.dart';
import 'overview_analytics_screen.dart';

class ContentScreen extends StatefulWidget {
  @override
  _ContentScreenState createState() => _ContentScreenState();
}

class _ContentScreenState extends State<ContentScreen> {
  String selectedTimeRange = "7 days";
  String selectedFilter = "Most Reads";
  bool showUpdateCard = true;
  final List<String> timeRanges = ["7 days", "28 days", "60 days", "365 days"];
  final List<String> filters = ["Most Reads", "Most New Readers", "Most Likes", "Recently Published"];

  final Map<String, List<Map<String, dynamic>>> booksData = {
    "7 days": [
      {
        "title": "Gulab Ka Phool",
        "reads": 3206,
        "date": "Feb 18",
        "cover": "assets/images/bestseller1.jpg",
        "author": "Sumayya Shahid",
      },
      {
        "title": "Zra Sa Num",
        "reads": 4820,
        "date": "Feb 13",
        "cover": "assets/images/zrasanum.jpg",
        "author": "Bint-e-Muavia",
      },
      {
        "title": "Afsana-e-Zindagi",
        "reads": 2800,
        "date": "Feb 19",
        "cover": "assets/images/bestseller2.jpg",
        "author": "Sumayya Shahid",
      },
      {
        "title": "Dagh Dagh",
        "reads": 2105,
        "date": "Dec 12, 2024",
        "cover": "assets/images/bestseller3.jpg",
        "author": "Sumayya Shahid",
      },
      {
        "title": "Nawisht-e-Saher",
        "reads": 3206,
        "date": "Feb 18",
        "cover": "assets/images/bestseller4.jpg",
        "author": "Sumayya Shahid",
      },
      {
        "title": "The Face of the Moon",
        "reads": 1008,
        "date": "Feb 24",
        "cover": "assets/images/trending3.jpg",
        "author": "Mahrukh Siddiqui",
      },
      {
        "title": "Organizational Resilience",
        "reads": 1674,
        "date": "Dec 12",
        "cover": "assets/images/latest1.jpg",
        "author": "Dr. Liaqat Amin Satti",
      },
      {
        "title": "Cosmos of Time",
        "reads": 2230,
        "date": "Dec 12, 2024",
        "cover": "assets/images/upcoming1.jpg",
        "author": "Hussnain Ali Hassan",
      },

    ],
    "28 days": [
      {
        "title": "Political Analysis of Seerah Nabvi (PBUH)",
        "reads": 5600,
        "date": "Jan 22",
        "cover": "assets/images/politicial_analysis.jpg",
        "author": "Dr Haroune Bobecrine",
      },
      {
        "title": "Dividend Investing In Pakistan",
        "reads": 3206,
        "date": "Feb 18",
        "cover": "assets/images/ebook4.jpg",
        "author": "Muhammad Irfan Azam",
      },
      {
        "title": "Pakistan Unveiled",
        "reads": 5680,
        "date": "Jan 15",
        "cover": "assets/images/pakistanbook.jpg",
        "author": "Makhdoom Shahabuddin",
      },
      {
        "title": "The Falcon In The Alps",
        "reads": 4300,
        "date": "Feb 24",
        "cover": "assets/images/falcon.jpg",
        "author": "Shaheen Fazal",
      },
      {
        "title": "Ethereal Escapes",
        "reads": 3200,
        "date": "Jan 11",
        "cover": "assets/images/escapes.jpg",
        "author": "Alisha Rehman",
      },
      {
        "title": "Yes I am Mad",
        "reads": 2300,
        "date": "Feb 7",
        "cover": "assets/images/mad.jpg",
        "author": "Maria Arif Janjua",
      },
      {
        "title": "Muhammad The Greatest Strategist",
        "reads": 2600,
        "date": "Jan 22",
        "cover": "assets/images/religious4.jpg",
        "author": "Saima Gul",
      },
      {
        "title": "Underpinnings of Islamic Economics Banking and Finance",
        "reads": 4820,
        "date": "Feb 22",
        "cover": "assets/images/religious1.jpg",
        "author": "Dr. Muhammad Awais, Dr. Omar Khalid Bhatti, Dr. Ibrahim Guran Yumusak",
      },
    ],
    "60 days": [
      {
        "title": "Ghazliat e Khalid",
        "reads": 2223,
        "date": "Feb 18",
        "cover": "assets/images/poetry1.jpg",
        "author": "Khalid Siddiqui",
      },
      {
        "title": "Peshter",
        "reads": 4820,
        "date": "Feb 13",
        "cover": "assets/images/poetry6.jpg",
        "author": "Bint-e-Muavia",
      },
      {
        "title": "Khaak",
        "reads": 2800,
        "date": "Feb 19",
        "cover": "assets/images/afsany1.jpg",
        "author": "Sumayya Shahid",
      },
      {
        "title": "Ishq Jazeera",
        "reads": 2105,
        "date": "Dec 12, 2024",
        "cover": "assets/images/afsany2.jpg",
        "author": "Sumayya Shahid",
      },
      {
        "title": "Pehla Aasman",
        "reads": 3206,
        "date": "Feb 18",
        "cover": "assets/images/afsany3.jpg",
        "author": "Sumayya Shahid",
      },
      {
        "title": "Zandagi Rehmat ya Zehmat",
        "reads": 1008,
        "date": "Feb 24",
        "cover": "assets/images/afsany6.jpg",
        "author": "Mahrukh Siddiqui",
      },
      {
        "title": "Goongay Khayalat ka Maatam",
        "reads": 1674,
        "date": "Dec 12",
        "cover": "assets/images/story4.jpg",
        "author": "Dr. Liaqat Amin Satti",
      },
      {
        "title": "Ijtemai Khud Kashi",
        "reads": 2230,
        "date": "Dec 12, 2024",
        "cover": "assets/images/poetry12.jpg",
        "author": "Hussnain Ali Hassan",
      },

    ],
    "365 days": [
      {
        "title": "Sweet Depression",
        "reads": 2223,
        "date": "Feb 18",
        "cover": "assets/images/emotional2.jpg",
        "author": "Khalid Siddiqui",
      },
      {
        "title": "Can we Rise as Nation Again",
        "reads": 4820,
        "date": "Feb 13",
        "cover": "assets/images/gk4.jpg",
        "author": "Bint-e-Muavia",
      },
      {
        "title": "Qalandar",
        "reads": 2800,
        "date": "Feb 19",
        "cover": "assets/images/suspense1.jpg",
        "author": "Sumayya Shahid",
      },
      {
        "title": "Divided Species",
        "reads": 2105,
        "date": "Dec 12, 2024",
        "cover": "assets/images/suspense2.jpg",
        "author": "Sumayya Shahid",
      },
      {
        "title": "Life Lessons",
        "reads": 3206,
        "date": "Feb 18",
        "cover": "assets/images/fantasy4.jpg",
        "author": "Sumayya Shahid",
      },
      {
        "title": "Pakistan Traveller",
        "reads": 1008,
        "date": "Feb 24",
        "cover": "assets/images/fantasy5.jpg",
        "author": "Mahrukh Siddiqui",
      },
      {
        "title": "Indian Military Threat And Pakistan Army",
        "reads": 1674,
        "date": "Dec 12",
        "cover": "assets/images/gk8.jpg",
        "author": "Dr. Liaqat Amin Satti",
      },
      {
        "title": "Pakistan Problems Solutions",
        "reads": 2230,
        "date": "Dec 12, 2024",
        "cover": "assets/images/gk5.jpg",
        "author": "Hussnain Ali Hassan",
      },
    ],


  };

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        // backgroundColor: Color(0xff6a11cb),
        backgroundColor: Colors.teal,
        appBar: AppBar(
          leading: IconButton(onPressed: (){
            Navigator.pop(context);
          }, icon: Icon(Icons.arrow_back, color: Colors.white,)),
            backgroundColor: Colors.teal,
            title: Text("Analytics", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            centerTitle: true,
            bottom: TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              indicatorColor: Colors.white,
              tabs: const [
                Tab(text: "Overview"),
                Tab(text: "Content"),
                Tab(text: "Viewers"),
                Tab(text: "Followers"),
              ],
            )),
        body: TabBarView(
          children: [
            AnalyticsScreenOverView(),
            _buildContentScreen(),
            GenderStatsWidget(
              genderData: [
                {"label": "Male", "percentage": 70, "color": const Color(0xFF64B5F6)},
                {"label": "Female", "percentage": 20, "color": const Color(0xFFF48FB1)},
                {"label": "Other", "percentage": 10, "color": const Color(0xFFA5D6A7)},
              ],
              ageData: [
                {"label": "Above 20", "percentage": 40, "color": const Color(0xFF64B5F6)},
                {"label": "Below 20", "percentage": 30, "color": const Color(0xFFF48FB1)},
                {"label": "Other", "percentage": 30, "color": const Color(0xFFA5D6A7)},
              ],
              locationData: [
                {"label": "Pakistan", "percentage": 60, "color": const Color(0xFF64B5F6)},
                {"label": "USA", "percentage": 15, "color": const Color(0xFFF48FB1)},
                {"label": "UK", "percentage": 15, "color":  Colors.blue},
                {"label": "Other", "percentage": 25, "color": const Color(0xFFA5D6A7)},
              ],
            ),
            FollowersAnalyticsStatsWidget(
              genderData: [
                {"label": "Male", "percentage": 80, "color": const Color(0xFF64B5F6)},
                {"label": "Female", "percentage": 15, "color": const Color(0xFFF48FB1)},
                {"label": "Other", "percentage": 5, "color": const Color(0xFFA5D6A7)},
              ],
              ageData: [
                {"label": "Above 20", "percentage": 40, "color": const Color(0xFF64B5F6)},
                {"label": "Below 20", "percentage": 30, "color": const Color(0xFFF48FB1)},
                {"label": "Other", "percentage": 30, "color": const Color(0xFFA5D6A7)},
              ],
              locationData: [
                {"label": "Pakistan", "percentage": 60, "color": const Color(0xFF64B5F6)},
                {"label": "USA", "percentage": 15, "color": const Color(0xFFF48FB1)},
                {"label": "Other", "percentage": 25, "color": const Color(0xFFA5D6A7)},
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContentScreen() {
    return Column(
      children: [

        _buildTimeFilterTabs(),
        _buildFilterSelector(),
        Expanded(child: _buildBookList()),
      ],
    );
  }

  Widget _buildTimeFilterTabs() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: timeRanges.map((timeRange) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedTimeRange = timeRange;
              });
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              decoration: BoxDecoration(
                color: selectedTimeRange == timeRange ? Colors.black : Colors.grey[300],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                timeRange,
                style: TextStyle(
                  color: selectedTimeRange == timeRange ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildFilterSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((filter) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedFilter = filter;
              });
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              decoration: BoxDecoration(
                color: selectedFilter == filter ? Colors.black : Colors.grey[300],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                filter,
                style: TextStyle(
                  color: selectedFilter == filter ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildBookList() {
    List<Map<String, dynamic>> books = booksData[selectedTimeRange] ?? [];

    return ListView.builder(
      itemCount: books.length,
      itemBuilder: (context, index) {
        var book = books[index];

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 7),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
            Text(
                  "${index + 1}",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                Container(
                  height: 98,
                  width: MediaQuery.of(context).size.width * 0.21,
                  margin: const EdgeInsets.only(left: 8, right: 8, bottom: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Color(0xffF5F5F5),
                    image: DecorationImage(image: AssetImage(book["cover"], ), fit: BoxFit.fill),
                  ),

                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        book["title"], style: TextStyle(color: Colors.white),),
                              Text(
                                maxLines: 1,
                                overflow:
                                TextOverflow.ellipsis,
                        "${book["reads"]} reads in the last 7 days",
                        style: TextStyle(color: Colors.white),
                      ),
                              Text(
                                "Published on ${book["date"]}",
                                maxLines: 1,
                                overflow:
                                TextOverflow.ellipsis,
                  
                        style: TextStyle(color: Colors.white),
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
  }

  Widget _buildBookThumbnail(String imagePath) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.fill,
        ),
      ),
    );
  }

}