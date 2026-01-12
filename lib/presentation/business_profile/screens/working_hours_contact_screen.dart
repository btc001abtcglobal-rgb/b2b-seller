import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';
import '../../common/widgets/custom_text_field.dart';

class WorkingHoursContactScreen extends StatefulWidget {
  const WorkingHoursContactScreen({super.key});

  @override
  State<WorkingHoursContactScreen> createState() =>
      _WorkingHoursContactScreenState();
}

class _WorkingHoursContactScreenState extends State<WorkingHoursContactScreen> {
  final _phoneController = TextEditingController(text: '+91 98765 43210');
  final _whatsappController = TextEditingController(text: '+91 98765 43210');
  final _emailController = TextEditingController(
    text: 'contact@abcindustrial.com',
  );
  final _websiteController = TextEditingController(
    text: 'www.abcindustrial.com',
  );

  bool _is24x7 = false;

  final Map<String, Map<String, String>> _workingHours = {
    'Monday': {'start': '09:00 AM', 'end': '06:00 PM', 'closed': 'false'},
    'Tuesday': {'start': '09:00 AM', 'end': '06:00 PM', 'closed': 'false'},
    'Wednesday': {'start': '09:00 AM', 'end': '06:00 PM', 'closed': 'false'},
    'Thursday': {'start': '09:00 AM', 'end': '06:00 PM', 'closed': 'false'},
    'Friday': {'start': '09:00 AM', 'end': '06:00 PM', 'closed': 'false'},
    'Saturday': {'start': '09:00 AM', 'end': '02:00 PM', 'closed': 'false'},
    'Sunday': {'start': '', 'end': '', 'closed': 'true'},
  };

  @override
  void dispose() {
    _phoneController.dispose();
    _whatsappController.dispose();
    _emailController.dispose();
    _websiteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Working Hours & Contact',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Contact Information',
              style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Phone Number',
              hint: '+91 XXXXX XXXXX',
              controller: _phoneController,
              icon: Icons.phone,
              isRequired: true,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'WhatsApp Number',
              hint: '+91 XXXXX XXXXX',
              controller: _whatsappController,
              icon: Icons.phone_android,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Email',
              hint: 'contact@example.com',
              controller: _emailController,
              icon: Icons.email,
              isRequired: true,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              label: 'Website',
              hint: 'www.example.com',
              controller: _websiteController,
              icon: Icons.language,
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Working Hours',
                  style: AppTextStyles.h3.copyWith(fontWeight: FontWeight.w900),
                ),
                Row(
                  children: [
                    Text(
                      '24/7',
                      style: AppTextStyles.bodySmall.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Switch(
                      value: _is24x7,
                      onChanged: (val) => setState(() => _is24x7 = val),
                      activeColor: AppColors.primary,
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (!_is24x7)
              ..._workingHours.entries.map(
                (entry) => _buildDaySchedule(entry.key, entry.value),
              ),
            if (_is24x7)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.success.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.access_time, color: AppColors.success),
                    const SizedBox(width: 12),
                    Text(
                      'Available 24 hours, 7 days a week',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.success,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildDaySchedule(String day, Map<String, String> schedule) {
    final isClosed = schedule['closed'] == 'true';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(
              day,
              style: AppTextStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          Expanded(
            child: isClosed
                ? Text(
                    'Closed',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.error,
                      fontWeight: FontWeight.w700,
                    ),
                  )
                : Row(
                    children: [
                      Expanded(
                        child: Text(
                          schedule['start']!,
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward,
                        size: 16,
                        color: AppColors.textTertiary,
                      ),
                      Expanded(
                        child: Text(
                          schedule['end']!,
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ],
                  ),
          ),
          IconButton(
            icon: const Icon(Icons.edit, size: 20),
            onPressed: () async {
              await showTimePicker(
                context: context,
                initialTime: const TimeOfDay(hour: 9, minute: 0),
              );
            },
            color: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _save,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 8,
            shadowColor: AppColors.primary.withValues(alpha: 0.3),
          ),
          child: const Text(
            'Save Changes',
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
          ),
        ),
      ),
    );
  }

  void _save() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Changes saved successfully!'),
        backgroundColor: AppColors.success,
      ),
    );
    Navigator.pop(context);
  }
}
