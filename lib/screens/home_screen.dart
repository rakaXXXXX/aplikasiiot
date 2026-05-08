import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/custom_header.dart';
import '../widgets/neumorphic_card.dart';
import '../widgets/status_box.dart';
import '../widgets/alert_card.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bottomSpace =
        MediaQuery.of(context).padding.bottom + kBottomNavigationBarHeight + 24;

    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomHeader(title: 'Home'),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Welcome to Snugly Guard!',
                    style: AppTextStyles.welcomeTitle,
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Monitoring your baby\'s room.',
                    style: AppTextStyles.welcomeSubtitle,
                  ),
                  SizedBox(height: 20),

                  _buildRoomStatusCard(context),

                  SizedBox(height: 20),
                  _buildAlertsSection(),

                  SizedBox(height: bottomSpace),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRoomStatusCard(BuildContext context) {
    return NeumorphicCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Room Status', style: AppTextStyles.sectionTitle),
          SizedBox(height: 16),

          // Lebih rapi & responsif dibanding Row+Expanded
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.05,
            children: [
              StatusBox(
                value: '26°C',
                label: 'Temperature',
                color: AppColors.temperatureBlue,
              ),
              StatusBox(
                value: '55%',
                label: 'Humidity',
                color: AppColors.humidityBlue,
              ),
              StatusBox(
                label: 'Comfortable',
                color: AppColors.comfortGreen,
                icon: Icons.face,
                isComfort: true,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAlertsSection() {
    return NeumorphicCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Alerts', style: AppTextStyles.sectionTitle),
          SizedBox(height: 15),
          AlertCard(
            message: 'High Humidity Detected',
            bgColor: AppColors.alertYellow,
            textColor: AppColors.alertBlueText,
            iconColor: AppColors.alertOrangeIcon,
            icon: Icons.warning_amber_rounded,
          ),
          SizedBox(height: 10),
          AlertCard(
            message: 'Baby Crying Detected',
            bgColor: AppColors.alertRed,
            textColor: AppColors.alertDarkRedText,
            iconColor: AppColors.alertDarkRed,
            icon: Icons.child_care,
          ),
        ],
      ),
    );
  }
}
