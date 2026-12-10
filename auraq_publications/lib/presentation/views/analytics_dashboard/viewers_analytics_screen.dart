
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class GenderStatsWidget extends StatefulWidget {
  final List<Map<String, dynamic>> genderData;
  final List<Map<String, dynamic>> ageData;
  final List<Map<String, dynamic>> locationData;

  GenderStatsWidget({
    super.key,
    required this.genderData,
    required this.ageData,
    required this.locationData,
  });

  @override
  State<GenderStatsWidget> createState() => _GenderStatsWidgetState();
}

class _GenderStatsWidgetState extends State<GenderStatsWidget> {
  final List<String> tabs = ["Gender", "Age", "Locations"];
  final List<String> timeRanges = ["7 days", "28 days", "60 days", "365 days"];
  final List<String> metrics = [
    "Book Reads", "Profile Visits", "Likes", "Comments", "Shares", "Estimated Sales Revenue"
  ];

  String selectedTimeRange = "7 days";
  String selectedMetric = "Book Reads";
  String selectedTab = "Gender"; // Default active tab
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


  Map<String, Map<String, dynamic>> analyticsData = {
    "7 days": {
      "Book Reads": {"value": 3200, "percentage": -20.5},
      "Profile Visits": {"value": 150, "percentage": -10.3},
      "Likes": {"value": 400, "percentage": -12.0},
      "Comments": {"value": 25, "percentage": -5.0},
      "Shares": {"value": 18, "percentage": -8.0},
      "Estimated Sales Revenue": {"value": 120.00, "percentage": 5.0},
      "Traffic source": {"Website": 60.0, "Social Media": 20.3, "Email Campaigns": 10.8, "Organic Search": 35.7, "Referral Traffic": 8.2},
    },
    "28 days": {
      "Book Reads": {"value": 12500, "percentage": -12.2},
      "Profile Visits": {"value": 600, "percentage": -7.5},
      "Likes": {"value": 1800, "percentage": -9.5},
      "Comments": {"value": 75, "percentage": -4.5},
      "Shares": {"value": 45, "percentage": -6.0},
      "Estimated Sales Revenue": {"value": 400.00, "percentage": 7.5},
      "Traffic source": {"Website": 55.0, "Social Media": 30.1, "Email Campaigns": 15.5, "Organic Search": 40.2, "Referral Traffic": 10.5},
    },
  };

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            // color: Color(0xff6a11cb),
            color: Colors.teal,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [BoxShadow(color: Colors.teal, blurRadius: 5)],
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTimeRangeSelector(),
                const SizedBox(height: 15),
                _buildKeyMetrics(), // Key Metrics remain unchanged!
                const SizedBox(height: 15),
                _buildLineChart(), // Line Chart updates on Key Metric!
                const SizedBox(height: 20),

                // Tabs
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: tabs.map((tab) => _buildTab(tab)).toList(),
                ),
                const SizedBox(height: 25),

                SizedBox(
                  height: 150,
                  child: PieChart(
                    PieChartData(
                      sections: _getPieChartData(),
                      sectionsSpace: 2,
                      centerSpaceRadius: 50,
                      startDegreeOffset: 180,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Scrollable List
                ListView(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: _getSelectedData().map((data) {
                    return _buildDataRow(data['label'], data['percentage'], data['color']);
                  }).toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }



  Widget _buildTab(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: TextButton(
        onPressed: () {
          setState(() {
            selectedTab = title;
          });
        },
        style: TextButton.styleFrom(
          backgroundColor: selectedTab == title ? Colors.black : Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selectedTab == title ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildDataRow(String label, int percentage, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(Icons.circle, size: 10, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white),
            ),
          ),
          Text(
            "$percentage%",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeRangeSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: timeRanges.map((range) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedTimeRange = range;
              });
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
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

  List<PieChartSectionData> _getPieChartData() {
    List<Map<String, dynamic>> data;
    if (selectedTab == "Gender") {
      data = widget.genderData;
    } else if (selectedTab == "Age") {
      data = widget.ageData;
    } else {
      data = widget.locationData;
    }

    return data.map((e) {
      return PieChartSectionData(
        color: e['color'] ?? Colors.grey,
        value: e['percentage'].toDouble(),
        radius: 40,
      );
    }).toList();
  }

  List<Map<String, dynamic>> _getSelectedData() {
    return selectedTab == "Gender"
        ? widget.genderData
        : selectedTab == "Age"
        ? widget.ageData
        : widget.locationData;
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
}


