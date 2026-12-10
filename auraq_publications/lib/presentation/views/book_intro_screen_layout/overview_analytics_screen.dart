
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';


class AnalyticsScreenOverView extends StatefulWidget {
  @override
  _AnalyticsScreenOverViewState createState() => _AnalyticsScreenOverViewState();
}

class _AnalyticsScreenOverViewState extends State<AnalyticsScreenOverView> {
  final List<String> tabs = ["Overview", "Content", "Viewers", "Followers"];
  final List<String> timeRanges = ["7 days", "28 days", "60 days", "365 days"];
  final List<String> metrics = ["Post views", "Profile views", "Likes", "Comments", "Shares", "Est. rewards"];

  String selectedTab = "Overview";
  String selectedTimeRange = "7 days";
  String selectedMetric = "Post views";

  Map<String, Map<String, dynamic>> analyticsData = {
    "7 days": {
      "Post views": {"value": 7605, "percentage": -58.1},
      "Profile views": {"value": 72, "percentage": -12.2},
      "Likes": {"value": 1268, "percentage": -73.1},
      "Comments": {"value": 5, "percentage": -61.5},
      "Shares": {"value": 3, "percentage": -62.5},
      "Est. rewards": {"value": 0.00, "percentage": 0.0},
      "Traffic source": {"For You": 84.1, "Personal profile": 12.3},
    },
    "28 days": {
      "Post views": {"value": 20000, "percentage": -45.2},
      "Profile views": {"value": 150, "percentage": -9.8},
      "Likes": {"value": 5000, "percentage": -50.0},
      "Comments": {"value": 15, "percentage": -40.0},
      "Shares": {"value": 12, "percentage": -50.0},
      "Est. rewards": {"value": 5.00, "percentage": 0.0},
      "Traffic source": {"For You": 79.0, "Personal profile": 18.5},
    },
    "60 days": {
      "Post views": {"value": 35000, "percentage": -30.0},
      "Profile views": {"value": 250, "percentage": -5.0},
      "Likes": {"value": 10000, "percentage": -35.0},
      "Comments": {"value": 30, "percentage": -30.0},
      "Shares": {"value": 20, "percentage": -35.0},
      "Est. rewards": {"value": 15.00, "percentage": 10.0},
      "Traffic source": {"For You": 75.5, "Personal profile": 20.0},
    },
    "365 days": {
      "Post views": {"value": 120000, "percentage": 10.0},
      "Profile views": {"value": 1000, "percentage": 25.0},
      "Likes": {"value": 40000, "percentage": 15.0},
      "Comments": {"value": 120, "percentage": 20.0},
      "Shares": {"value": 80, "percentage": 18.0},
      "Est. rewards": {"value": 50.00, "percentage": 15.0},
      "Traffic source": {"For You": 70.0, "Personal profile": 25.5},
    }

  };

  List<FlSpot> generateChartData(String metric) {
    double percentage = analyticsData[selectedTimeRange]?[metric]?["percentage"] ?? 0.0;
    List<FlSpot> spots = [];
    double baseValue = 10;
    double fluctuation = (percentage / 100) * 5;

    for (int i = 0; i < 7; i++) {
      double value = baseValue + (i * 1.5) + (i.isEven ? fluctuation : -fluctuation);
      spots.add(FlSpot(i.toDouble(), value));
    }
    return spots;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Analytics", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTabBar(),
              const SizedBox(height: 10),
              _buildTimeRangeSelector(),
              const SizedBox(height: 15),
              _buildKeyMetrics(),
              const SizedBox(height: 15),
              _buildLineChart(),
              const SizedBox(height: 20),
              _buildTrafficSource(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: tabs.map((tab) {
        bool isSelected = selectedTab == tab;
        return GestureDetector(
          onTap: () {
            setState(() {
              selectedTab = tab;
            });
          },
          child: Column(
            children: [
              Text(
                tab,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.black : Colors.grey,
                ),
              ),
              if (isSelected)
                Container(
                  margin: const EdgeInsets.only(top: 5),
                  height: 3,
                  width: 20,
                  color: Colors.black,
                ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildTimeRangeSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: timeRanges.map((range) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedTimeRange = range;
              });
            },
            child: Container(
              margin : EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: selectedTimeRange == range ? Colors.black : Colors.grey[300],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                range,
                style: TextStyle(
                  color: selectedTimeRange == range ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
  // Widget _buildTimeRange() {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 10),
  //     child: Center(
  //       child: Wrap(
  //         spacing: 10, // Space between items
  //         runSpacing: 10, // Space between lines
  //         alignment: WrapAlignment.center,
  //         children: timeRanges.map((range) {
  //           bool isSelected = selectedTimeRange == range;
  //           return ChoiceChip(
  //             label: Text(
  //               range,
  //               style: TextStyle(
  //                 color: isSelected ? Colors.white : Colors.black,
  //                 fontWeight: FontWeight.bold,
  //               ),
  //             ),
  //             selected: isSelected,
  //             selectedColor: Colors.black,
  //             backgroundColor: Colors.grey[300],
  //             onSelected: (bool selected) {
  //               setState(() {
  //                 selectedTimeRange = range;
  //               });
  //             },
  //           );
  //         }).toList(),
  //       ),
  //     ),
  //   );
  // }


  Widget _buildKeyMetrics() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Key Metrics", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: metrics.map((metric) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedMetric = metric;
                });
              },
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: selectedMetric == metric ? Colors.blue : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(metric, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text(
                      analyticsData[selectedTimeRange]?[metric]?["value"].toString() ?? "0",
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "${analyticsData[selectedTimeRange]?[metric]?["percentage"]}%",
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildLineChart() {
    return Container(
      height: 200,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: generateChartData(selectedMetric),
              isCurved: true,
              color: Colors.blue,
              barWidth: 4,
              belowBarData: BarAreaData(show: false),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrafficSource() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Traffic source", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _buildTrafficBar("For You", analyticsData[selectedTimeRange]!["Traffic source"]!["For You"]),
          _buildTrafficBar("Personal Profile", analyticsData[selectedTimeRange]!["Traffic source"]!["Personal profile"]),
        ],
      ),
    );
  }

  Widget _buildTrafficBar(String label, double percentage) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 16)),
            Text("${percentage.toStringAsFixed(1)}%", style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 5),
        LinearProgressIndicator(
          value: percentage / 100,
          backgroundColor: Colors.grey.shade300,
          color: label == "For You" ? Colors.blue : Colors.grey,
          minHeight: 8,
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}



