import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../utils/custom_painters.dart';
import '../widgets/neumorphic_card.dart';
import '../widgets/custom_header.dart';

class HistoryScreen extends StatelessWidget {
  final List<Map<String, String>> recentRecords = [
    {'time': '20:00', 'temp': '26°C', 'humidity': '58%', 'comfort': 'Comfortable'},
    {'time': '19:00', 'temp': '27°C', 'humidity': '62%', 'comfort': 'Warm'},
    {'time': '18:00', 'temp': '25°C', 'humidity': '55%', 'comfort': 'Comfortable'},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            CustomHeader(title: 'History', showBackButton: true),
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Data Overview', style: AppTextStyles.sectionTitle),
                  SizedBox(height: 15),
                  _buildChartCard('Temperature (24h)', Color(0xFFE57373), [
                    22, 24, 26, 28, 25, 23,
                  ]),
                  SizedBox(height: 15),
                  _buildChartCard('Humidity (24h)', AppColors.humidityBlue, [
                    40, 45, 50, 55, 52, 48,
                  ]),
                  SizedBox(height: 20),
                  Text('Recent Records', style: AppTextStyles.sectionTitle),
                  SizedBox(height: 10),
                  _buildRecentRecordsTable(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChartCard(String title, Color color, List<int> data) {
    return NeumorphicCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          SizedBox(height: 10),
          Container(
            height: 100,
            child: CustomPaint(painter: LineChartPainter(data, color)),
          ),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['08:00', '12:00', '16:00', '20:00']
                .map((time) => Text(time, style: TextStyle(fontSize: 12)))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentRecordsTable() {
    return NeumorphicCard(
      child: Table(
        columnWidths: {
          0: FlexColumnWidth(1),
          1: FlexColumnWidth(1),
          2: FlexColumnWidth(1),
          3: FlexColumnWidth(1.2),
        },
        children: [
          TableRow(
            children: ['Time', 'Temp', 'Humidity', 'Comfort']
                .map((e) => Padding(
                      padding: EdgeInsets.only(bottom: 8),
                      child: Text(e, style: TextStyle(fontWeight: FontWeight.bold)),
                    ))
                .toList(),
          ),
          ...recentRecords.map((record) {
            return TableRow(
              children: [
                Padding(padding: EdgeInsets.symmetric(vertical: 4), child: Text(record['time']!)),
                Padding(padding: EdgeInsets.symmetric(vertical: 4), child: Text(record['temp']!)),
                Padding(padding: EdgeInsets.symmetric(vertical: 4), child: Text(record['humidity']!)),
                Padding(padding: EdgeInsets.symmetric(vertical: 4), child: Text(record['comfort']!)),
              ],
            );
          }).toList(),
        ],
      ),
    );
  }
}