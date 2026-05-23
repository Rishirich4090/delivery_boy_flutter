import 'package:flutter/material.dart';
import 'package:delivery_boy_flutter/core/constants/app_colors.dart';
import 'package:delivery_boy_flutter/core/widgets/app_card.dart';

class AppSettingsScreen extends StatefulWidget {
  const AppSettingsScreen({super.key});

  @override
  State<AppSettingsScreen> createState() => _AppSettingsScreenState();
}

class _AppSettingsScreenState extends State<AppSettingsScreen> {
  bool _soundEnabled = true;
  bool _vibrationEnabled = true;
  bool _locationTracking = true;
  bool _autoAcceptOrders = false;
  String _selectedLanguage = 'English';

  final _languages = ['English', 'Hindi', 'Bengali', 'Tamil', 'Telugu', 'Marathi'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgSecondary,
      appBar: AppBar(
        title: const Text('App Settings',
            style: TextStyle(fontWeight: FontWeight.w600)),
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle('Notifications & Alerts'),
            const SizedBox(height: 8),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  _toggleTile(
                    icon: Icons.volume_up_outlined,
                    title: 'Sound Alerts',
                    subtitle: 'Play sound for new orders',
                    value: _soundEnabled,
                    onChanged: (v) => setState(() => _soundEnabled = v),
                  ),
                  _divider(),
                  _toggleTile(
                    icon: Icons.vibration_rounded,
                    title: 'Vibration',
                    subtitle: 'Vibrate on new order alerts',
                    value: _vibrationEnabled,
                    onChanged: (v) => setState(() => _vibrationEnabled = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _sectionTitle('Delivery Preferences'),
            const SizedBox(height: 8),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  _toggleTile(
                    icon: Icons.location_on_outlined,
                    title: 'Location Tracking',
                    subtitle: 'Share your location while on duty',
                    value: _locationTracking,
                    onChanged: (v) => setState(() => _locationTracking = v),
                  ),
                  _divider(),
                  _toggleTile(
                    icon: Icons.flash_on_rounded,
                    title: 'Auto-Accept Orders',
                    subtitle: 'Automatically accept nearby orders',
                    value: _autoAcceptOrders,
                    onChanged: (v) => setState(() => _autoAcceptOrders = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _sectionTitle('Language'),
            const SizedBox(height: 8),
            AppCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: _languages.map((lang) {
                  final isSelected = _selectedLanguage == lang;
                  return InkWell(
                    onTap: () => setState(() => _selectedLanguage = lang),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      child: Row(
                        children: [
                          Text(
                            lang,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.textPrimary,
                            ),
                          ),
                          const Spacer(),
                          if (isSelected)
                            const Icon(Icons.check_rounded,
                                color: AppColors.primary, size: 20),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: AppColors.textMuted,
          letterSpacing: 0.5,
        ),
      );

  Widget _toggleTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary)),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textMuted)),
              ],
            ),
          ),
          Switch(
            value: value,
            activeTrackColor: AppColors.primary,
            activeThumbColor: Colors.white,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  Widget _divider() => Divider(
      height: 1, indent: 66, color: AppColors.border.withValues(alpha: 0.5));
}
