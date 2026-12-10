// import 'package:flutter/material.dart';
// import 'package:fl_chart/fl_chart.dart';
//
// class AnalyticsScreenOverView extends StatefulWidget {
//   @override
//   _AnalyticsScreenOverViewState createState() =>
//       _AnalyticsScreenOverViewState();
// }
//
// class _AnalyticsScreenOverViewState extends State<AnalyticsScreenOverView> {
//   final List<String> timeRanges = ["7 days", "28 days", "60 days", "365 days"];
//   final List<String> metrics = [
//     "Article Views",
//     "Profile Visits",
//     "Likes",
//     "Comments",
//     "Shares",
//     "Estimated Revenue"
//   ];
//
//   String selectedTimeRange = "7 days";
//   String selectedMetric = "Article Views";
//
//   Map<String, Map<String, dynamic>> analyticsData = {
//     "7 days": {
//       "Article Views": {"value": 5600, "percentage": -20.5},
//       "Profile Visits": {"value": 320, "percentage": -10.3},
//       "Likes": {"value": 450, "percentage": -15.0},
//       "Comments": {"value": 35, "percentage": -5.0},
//       "Shares": {"value": 12, "percentage": -8.0},
//       "Estimated Revenue": {"value": 50.00, "percentage": 3.0},
//       "Traffic source": {
//         "Website": 65.0,
//         "Social Media": 20.3,
//         "Email Campaigns": 10.8,
//         "Organic Search": 35.7,
//         "Referral Traffic": 8.2,
//       },
//     },
//     "28 days": {
//       "Article Views": {"value": 21000, "percentage": -12.2},
//       "Profile Visits": {"value": 1200, "percentage": -7.5},
//       "Likes": {"value": 1700, "percentage": -9.5},
//       "Comments": {"value": 80, "percentage": -4.5},
//       "Shares": {"value": 45, "percentage": -6.0},
//       "Estimated Revenue": {"value": 200.00, "percentage": 5.5},
//       "Traffic source": {
//         "Website": 60.0,
//         "Social Media": 30.1,
//         "Email Campaigns": 15.5,
//         "Organic Search": 40.2,
//         "Referral Traffic": 10.5,
//       },
//     },
//     "60 days": {
//       "Article Views": {"value": 50000, "percentage": 5.0},
//       "Profile Visits": {"value": 2500, "percentage": 2.5},
//       "Likes": {"value": 3900, "percentage": 7.0},
//       "Comments": {"value": 150, "percentage": 3.5},
//       "Shares": {"value": 75, "percentage": 2.5},
//       "Estimated Revenue": {"value": 500.00, "percentage": 8.0},
//       "Traffic source": {
//         "Website": 55.5,
//         "Social Media": 35.4,
//         "Email Campaigns": 20.1,
//         "Organic Search": 45.6,
//         "Referral Traffic": 12.3,
//       },
//     },
//     "365 days": {
//       "Article Views": {"value": 250000, "percentage": 15.0},
//       "Profile Visits": {"value": 15000, "percentage": 10.0},
//       "Likes": {"value": 22000, "percentage": 12.0},
//       "Comments": {"value": 800, "percentage": 9.0},
//       "Shares": {"value": 300, "percentage": 6.0},
//       "Estimated Revenue": {"value": 2000.00, "percentage": 12.5},
//       "Traffic source": {
//         "Website": 50.0,
//         "Social Media": 40.2,
//         "Email Campaigns": 25.3,
//         "Organic Search": 50.8,
//         "Referral Traffic": 18.5,
//       },
//     }
//   };
//
//   List<FlSpot> generateChartData(String metric) {
//     double percentage =
//         analyticsData[selectedTimeRange]?[metric]?["percentage"] ?? 0.0;
//     List<FlSpot> spots = [];
//     double baseValue = 10;
//     double fluctuation = (percentage / 100) * 5;
//
//     for (int i = 0; i < 7; i++) {
//       double value = baseValue + (i * 1.5) + (i.isEven ? fluctuation : -fluctuation);
//       spots.add(FlSpot(i.toDouble(), value));
//     }
//     return spots;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xff6a11cb),
//       body: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildTimeRangeSelector(),
//               const SizedBox(height: 15),
//               _buildKeyMetrics(),
//               const SizedBox(height: 15),
//               _buildLineChart(),
//               const SizedBox(height: 20),
//               _buildTrafficSource(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTimeRangeSelector() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//       children: timeRanges.map((range) {
//         return GestureDetector(
//           onTap: () {
//             setState(() {
//               selectedTimeRange = range;
//             });
//           },
//           child: Chip(
//             backgroundColor: selectedTimeRange == range ? Colors.black : Colors.grey[300],
//             label: Text(
//               range,
//               style: TextStyle(
//                 color: selectedTimeRange == range ? Colors.white : Colors.black,
//               ),
//             ),
//           ),
//         );
//       }).toList(),
//     );
//   }
//
//   Widget _buildKeyMetrics() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: metrics.map((metric) {
//         return ListTile(
//           title: Text(metric, style: TextStyle(color: Colors.white)),
//           subtitle: Text(
//             "${analyticsData[selectedTimeRange]?[metric]?["value"]} (${analyticsData[selectedTimeRange]?[metric]?["percentage"]}%)",
//             style: TextStyle(color: Colors.white),
//           ),
//         );
//       }).toList(),
//     );
//   }
//
//   Widget _buildLineChart() {
//     return Container(
//       height: 250,
//       padding: const EdgeInsets.all(12),
//       child: LineChart(
//         LineChartData(
//           lineBarsData: [
//             LineChartBarData(
//               spots: generateChartData(selectedMetric),
//               isCurved: true,
//               color: Colors.blueAccent,
//               barWidth: 3,
//               belowBarData: BarAreaData(show: true, color: Colors.blueAccent.withOpacity(0.3)),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTrafficSource() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text("Traffic Source", style: TextStyle(color: Colors.white, fontSize: 18)),
//         const SizedBox(height: 10),
//         ...analyticsData[selectedTimeRange]!["Traffic source"]!.entries.map(
//               (entry) => Column(
//             children: [
//               Text("${entry.key}: ${entry.value.toStringAsFixed(1)}%",
//                   style: TextStyle(color: Colors.white)),
//               LinearProgressIndicator(
//                 value: entry.value / 100,
//                 backgroundColor: Colors.grey.shade300,
//                 color: Colors.cyanAccent,
//               ),
//               const SizedBox(height: 10),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';


class AnalyticsScreenOverView extends StatefulWidget {
  @override
  _AnalyticsScreenOverViewState createState() => _AnalyticsScreenOverViewState();
}

class _AnalyticsScreenOverViewState extends State<AnalyticsScreenOverView> {
  final List<String> tabs = ["Overview", "Content", "Viewers", "Followers"];
  final List<String> timeRanges = ["7 days", "28 days", "60 days", "365 days"];
  final List<String> metrics = [
    "Article Views",
    "Profile Visits",
    "Likes",
    "Comments",
    "Shares",
    "Estimated Revenue"
  ];

  String selectedTimeRange = "7 days";
  String selectedMetric = "Article Views";

  Map<String, Map<String, dynamic>> analyticsData = {
    "7 days": {
      "Article Views": {"value": 5600, "percentage": -20.5},
      "Profile Visits": {"value": 320, "percentage": -10.3},
      "Likes": {"value": 450, "percentage": -15.0},
      "Comments": {"value": 35, "percentage": -5.0},
      "Shares": {"value": 12, "percentage": -8.0},
      "Estimated Revenue": {"value": 50.00, "percentage": 3.0},
      "Traffic source": {
        "Website": 65.0,
        "Social Media": 20.3,
        "Email Campaigns": 10.8,
        "Organic Search": 35.7,
        "Referral Traffic": 8.2,
      },
    },
    "28 days": {
      "Article Views": {"value": 21000, "percentage": -12.2},
      "Profile Visits": {"value": 1200, "percentage": -7.5},
      "Likes": {"value": 1700, "percentage": -9.5},
      "Comments": {"value": 80, "percentage": -4.5},
      "Shares": {"value": 45, "percentage": -6.0},
      "Estimated Revenue": {"value": 200.00, "percentage": 5.5},
      "Traffic source": {
        "Website": 60.0,
        "Social Media": 30.1,
        "Email Campaigns": 15.5,
        "Organic Search": 40.2,
        "Referral Traffic": 10.5,
      },
    },
    "60 days": {
      "Article Views": {"value": 50000, "percentage": 5.0},
      "Profile Visits": {"value": 2500, "percentage": 2.5},
      "Likes": {"value": 3900, "percentage": 7.0},
      "Comments": {"value": 150, "percentage": 3.5},
      "Shares": {"value": 75, "percentage": 2.5},
      "Estimated Revenue": {"value": 500.00, "percentage": 8.0},
      "Traffic source": {
        "Website": 55.5,
        "Social Media": 35.4,
        "Email Campaigns": 20.1,
        "Organic Search": 45.6,
        "Referral Traffic": 12.3,
      },
    },
    "365 days": {
      "Article Views": {"value": 250000, "percentage": 15.0},
      "Profile Visits": {"value": 15000, "percentage": 10.0},
      "Likes": {"value": 22000, "percentage": 12.0},
      "Comments": {"value": 800, "percentage": 9.0},
      "Shares": {"value": 300, "percentage": 6.0},
      "Estimated Revenue": {"value": 2000.00, "percentage": 12.5},
      "Traffic source": {
        "Website": 50.0,
        "Social Media": 40.2,
        "Email Campaigns": 25.3,
        "Organic Search": 50.8,
        "Referral Traffic": 18.5,
      },
    }
  };

  List<FlSpot> generateChartData(String metric) {
    double percentage =
        analyticsData[selectedTimeRange]?[metric]?["percentage"] ?? 0.0;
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
      // backgroundColor: Color(0xff6a11cb),
backgroundColor: Colors.teal,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // _buildTabBar(),
              // const SizedBox(height: 10),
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

  Widget _buildKeyMetrics() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Key Metrics",
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 6, // Reduced spacing
          mainAxisSpacing: 6, // Reduced spacing
          childAspectRatio: 2, // Increased to reduce height
          children: metrics.map((metric) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedMetric = metric;
                });
              },
              child: Container(
                height: 150,
                padding: const EdgeInsets.all(6), // Reduced padding
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: selectedMetric == metric ? Colors.white : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center, // Center content
                  children: [
                    Text(
                      metric,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      analyticsData[selectedTimeRange]?[metric]?["value"].toString() ?? "0",
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      "${analyticsData[selectedTimeRange]?[metric]?["percentage"]}%",
                      style: const TextStyle(fontSize: 12, color: Colors.white),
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
      height: 250,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.white10, blurRadius: 6, spreadRadius: 2)
        ],
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(
            show: true,
            drawVerticalLine: true,
            drawHorizontalLine: true,
            getDrawingHorizontalLine: (value) => FlLine(
              color: Colors.white,
              strokeWidth: 1,
            ),
            getDrawingVerticalLine: (value) => FlLine(
              color: Colors.white,
              strokeWidth: 1,
            ),
          ),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toInt().toString(),
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  );
                },
                reservedSize: 32,
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  return Text(
                    "T${value.toInt()}",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  );
                },
                reservedSize: 24,
              ),
            ),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(
            show: true,
            border: Border.all(color: Colors.white),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: generateChartData(selectedMetric),
              isCurved: true,
              color: Colors.blue.shade50,
              barWidth: 4,
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [Colors.blueAccent.withOpacity(0.3), Colors.transparent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              dotData: FlDotData(show: false),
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
        color: Colors.white10,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Colors.white10, blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Traffic source", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,
              color: Colors.white)),
          const SizedBox(height: 10),
          _buildTrafficBar("Website", analyticsData[selectedTimeRange]!["Traffic source"]!["Website"]),
          _buildTrafficBar("Social Media", analyticsData[selectedTimeRange]!["Traffic source"]!["Social Media"]),
          _buildTrafficBar("Email Campaigns", analyticsData[selectedTimeRange]!["Traffic source"]!["Email Campaigns"]),
          _buildTrafficBar("Organic Search", analyticsData[selectedTimeRange]!["Traffic source"]!["Organic Search"]),
          _buildTrafficBar("Referral Traffic", analyticsData[selectedTimeRange]!["Traffic source"]!["Referral Traffic"]),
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
            Text(label, style: const TextStyle(fontSize: 16, color: Colors.white)),
            Text("${percentage.toStringAsFixed(1)}%", style: const TextStyle(fontWeight: FontWeight.bold,
                color: Colors.white)),
          ],
        ),
        const SizedBox(height: 5),
        LinearProgressIndicator(
          value: percentage / 100,
          backgroundColor: Colors.grey.shade300,
          color: label == "Referral Traffic" ? Colors.cyanAccent : Colors.cyanAccent,

          minHeight: 8,
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}



