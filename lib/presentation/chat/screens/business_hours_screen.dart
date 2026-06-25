import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

/// Screen for configuring business hours and auto-reply messages
class BusinessHoursScreen extends StatefulWidget {
  const BusinessHoursScreen({super.key});

  @override
  State<BusinessHoursScreen> createState() => _BusinessHoursScreenState();
}

class _BusinessHoursScreenState extends State<BusinessHoursScreen> {
  final TextEditingController _autoReplyController = TextEditingController(
    text:
        'Thank you for your message. We are currently offline. Our business hours are 9 AM - 6 PM, Monday to Saturday. We will respond to your query during business hours.',
  );

  bool _autoReplyEnabled = true;
  final Map<String, Map<String, dynamic>> _businessHours = {
    'Monday': {'enabled': true, 'start': '09:00', 'end': '18:00'},
    'Tuesday': {'enabled': true, 'start': '09:00', 'end': '18:00'},
    'Wednesday': {'enabled': true, 'start': '09:00', 'end': '18:00'},
    'Thursday': {'enabled': true, 'start': '09:00', 'end': '18:00'},
    'Friday': {'enabled': true, 'start': '09:00', 'end': '18:00'},
    'Saturday': {'enabled': true, 'start': '09:00', 'end': '14:00'},
    'Sunday': {'enabled': false, 'start': '09:00', 'end': '18:00'},
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Business Hours',
          style: AppTextStyles.h2.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Configure Business Hours',
                    style: AppTextStyles.h3.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Set your availability and auto-reply messages',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Auto-Reply Toggle
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: AppColors.softShadow,
                    ),
                    child: SwitchListTile(
                      title: Text(
                        'Auto-Reply',
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      subtitle: const Text(
                        'Send automatic replies outside business hours',
                      ),
                      value: _autoReplyEnabled,
                      onChanged: (value) =>
                          setState(() => _autoReplyEnabled = value),
                      activeThumbColor: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Auto-Reply Message
                  if (_autoReplyEnabled) ...[
                    Text(
                      'Auto-Reply Message',
                      style: AppTextStyles.h3.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: AppColors.softShadow,
                      ),
                      child: TextField(
                        controller: _autoReplyController,
                        maxLines: 5,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Enter your auto-reply message...',
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Business Hours
                  Text(
                    'Business Hours',
                    style: AppTextStyles.h3.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: AppColors.softShadow,
                    ),
                    child: Column(
                      children: _businessHours.entries.map((entry) {
                        return _buildDayRow(entry.key, entry.value);
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Save Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Business hours saved successfully'),
                            backgroundColor: AppColors.success,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        'Save Changes',
                        style: AppTextStyles.label.copyWith(
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayRow(String day, Map<String, dynamic> hours) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.textTertiary.withValues(alpha: 0.1),
          ),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              day,
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          if (hours['enabled']) ...[
            Text(
              '${hours['start']} - ${hours['end']}',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ] else ...[
            Text(
              'Closed',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.error,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
          const Spacer(),
          Switch(
            value: hours['enabled'],
            onChanged: (value) {
              setState(() {
                _businessHours[day]!['enabled'] = value;
              });
            },
            activeThumbColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
