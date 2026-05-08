import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/neumorphic_card.dart';
import '../widgets/custom_header.dart';
import '../widgets/rounded_button.dart';

class ControlScreen extends StatefulWidget {
  final VoidCallback? onBack;

  const ControlScreen({super.key, this.onBack});

  @override
  State<ControlScreen> createState() => _ControlScreenState();
}

class _ControlScreenState extends State<ControlScreen> {
  bool _whiteNoiseEnabled = false;

  int _startHour = 20; // 20:00
  int _endHour = 22; // 22:00

  static const List<int> _hours = [
    0,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    21,
    22,
    23,
  ];

  String _formatHour(int h) => '${h.toString().padLeft(2, '0')}:00';

  void _setWhiteNoise(bool enabled) {
    setState(() => _whiteNoiseEnabled = enabled);

    // NANTI (firebase):
    // FirebaseService.setWhiteNoise(enabled);
  }

  void _saveSchedule() {
    // validasi sederhana: end boleh lebih kecil kalau kamu mau “melewati tengah malam”
    // kalau kamu mau melarang, bilang ya—aku buat aturannya.
    // NANTI (firebase):
    // FirebaseService.setSchedule(startHour: _startHour, endHour: _endHour);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Schedule saved: ${_formatHour(_startHour)} - ${_formatHour(_endHour)}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomSpace =
        MediaQuery.of(context).padding.bottom + kBottomNavigationBarHeight + 24;

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            CustomHeader(
              title: 'Control',
              showBackButton: true,
              onBack: widget.onBack, // <-- balik ke Home tab
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildWhiteNoiseCard(),
                  const SizedBox(height: 20),
                  _buildScheduleCard(),
                  SizedBox(height: bottomSpace),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWhiteNoiseCard() {
    final statusText = _whiteNoiseEnabled ? 'ON' : 'OFF';
    final statusColor = _whiteNoiseEnabled ? Colors.green : Colors.red;

    return NeumorphicCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'White Noise Control',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Status:', style: TextStyle(fontSize: 16)),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  statusText,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: () => _setWhiteNoise(true),
                child: RoundedButton(
                  text: 'Turn ON',
                  color: AppColors.buttonGreen,
                ),
              ),
              GestureDetector(
                onTap: () => _setWhiteNoise(false),
                child: RoundedButton(
                  text: 'Turn OFF',
                  color: AppColors.buttonRed,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleCard() {
    return NeumorphicCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Schedule Settings',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 15),

          _hourDropdownRow(
            label: 'Start Time',
            value: _startHour,
            onChanged: (v) => setState(() => _startHour = v),
          ),
          const SizedBox(height: 10),
          _hourDropdownRow(
            label: 'End Time',
            value: _endHour,
            onChanged: (v) => setState(() => _endHour = v),
          ),

          const SizedBox(height: 20),
          Center(
            child: ElevatedButton(
              onPressed: _saveSchedule,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                'Save Schedule',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _hourDropdownRow({
    required String label,
    required int value,
    required ValueChanged<int> onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 16)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(20),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              value: value,
              items: _hours
                  .map(
                    (h) => DropdownMenuItem<int>(
                      value: h,
                      child: Text(
                        _formatHour(h),
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  )
                  .toList(),

              onChanged: (v) {
                if (v != null) onChanged(v);
              },
              icon: Icon(Icons.arrow_drop_down, color: Colors.grey.shade600),
            ),
          ),
        ),
      ],
    );
  }
}
