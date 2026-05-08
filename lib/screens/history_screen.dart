import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../utils/custom_painters.dart';
import '../widgets/neumorphic_card.dart';
import '../widgets/custom_header.dart';

class HistoryScreen extends StatelessWidget {
  final VoidCallback? onBack;

  HistoryScreen({super.key, this.onBack});

  final List<Map<String, String>> recentRecords = [
    {
      'time': '20:00',
      'temp': '26°C',
      'humidity': '58%',
      'comfort': 'Comfortable',
    },
    {'time': '19:00', 'temp': '27°C', 'humidity': '62%', 'comfort': 'Warm'},
    {
      'time': '18:00',
      'temp': '25°C',
      'humidity': '55%',
      'comfort': 'Comfortable',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final bottomSpace =
        MediaQuery.of(context).padding.bottom + kBottomNavigationBarHeight + 24;

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            CustomHeader(
              title: 'History',
              showBackButton: true,
              onBack: onBack, // <-- balik ke Home tab
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Data Overview', style: AppTextStyles.sectionTitle),
                  const SizedBox(height: 15),
                  _buildChartCard(
                    'Temperature (24h)',
                    const Color(0xFFE57373),
                    [22, 24, 26, 28, 25, 23],
                  ),
                  const SizedBox(height: 15),
                  _buildChartCard('Humidity (24h)', AppColors.humidityBlue, [
                    40,
                    45,
                    50,
                    55,
                    52,
                    48,
                  ]),
                  const SizedBox(height: 20),
                  Text('Recent Records', style: AppTextStyles.sectionTitle),
                  const SizedBox(height: 10),
                  _buildRecentRecordsTable(),
                  SizedBox(height: bottomSpace),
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
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 100,
            child: CustomPaint(painter: LineChartPainter(data, color)),
          ),
          const SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['08:00', '12:00', '16:00', '20:00']
                .map((time) => Text(time, style: const TextStyle(fontSize: 12)))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentRecordsTable() {
    return NeumorphicCard(
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(1),
          1: FlexColumnWidth(1),
          2: FlexColumnWidth(1),
          3: FlexColumnWidth(1.2),
        },
        children: [
          TableRow(
            children: ['Time', 'Temp', 'Humidity', 'Comfort']
                .map(
                  (e) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      e,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                )
                .toList(),
          ),
          ...recentRecords.map((record) {
            return TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(record['time']!),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(record['temp']!),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(record['humidity']!),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(record['comfort']!),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
