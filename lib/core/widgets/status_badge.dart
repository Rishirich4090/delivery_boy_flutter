import 'package:flutter/material.dart';
import 'package:delivery_boy_flutter/core/constants/app_colors.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  final double fontSize;

  const StatusBadge({
    super.key,
    required this.status,
    this.fontSize = 12,
  });

  @override
  Widget build(BuildContext context) {
    final colors = _getStatusColors(status.toLowerCase().replaceAll(' ', '_'));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: colors.$1.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _formatStatus(status),
        style: TextStyle(
          color: colors.$1,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  (Color,) _getStatusColors(String status) {
    return switch (status) {
      'pending' => (AppColors.warning,),
      'accepted' => (AppColors.info,),
      'reached_store' => (AppColors.info,),
      'picked_up' => (AppColors.purple,),
      'on_the_way' => (AppColors.info,),
      'delivered' => (AppColors.success,),
      'cancelled' => (AppColors.danger,),
      _ => (AppColors.textMuted,),
    };
  }

  String _formatStatus(String status) {
    return status
        .replaceAll('_', ' ')
        .split(' ')
        .map((word) => word.isNotEmpty
            ? '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}'
            : '')
        .join(' ');
  }
}
