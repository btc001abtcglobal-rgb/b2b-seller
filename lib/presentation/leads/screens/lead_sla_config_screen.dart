import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

/// Screen for configuring SLA rules for leads
class LeadSLAConfigScreen extends StatefulWidget {
  const LeadSLAConfigScreen({super.key});

  @override
  State<LeadSLAConfigScreen> createState() => _LeadSLAConfigScreenState();
}

class _LeadSLAConfigScreenState extends State<LeadSLAConfigScreen> {
  final Map<String, int> _slaLimits = {
    'High Priority': 1,
    'Medium Priority': 4,
    'Low Priority': 24,
  };

  bool _excludeWeekends = true;
  bool _excludeHolidays = true;
  TimeOfDay _businessHoursStart = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _businessHoursEnd = const TimeOfDay(hour: 18, minute: 0);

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
          'SLA Configuration',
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
                    'Service Level Agreement',
                    style: AppTextStyles.h3.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Configure response time limits and escalation rules',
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
                  // SLA Time Limits
                  Text(
                    'Response Time Limits',
                    style: AppTextStyles.h3.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ..._slaLimits.entries.map(
                    (entry) => _buildSLALimitCard(entry.key, entry.value),
                  ),
                  const SizedBox(height: 24),

                  // Business Hours
                  Text(
                    'Business Hours',
                    style: AppTextStyles.h3.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: AppColors.softShadow,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _buildTimeSelector(
                                'Start Time',
                                _businessHoursStart,
                                (time) =>
                                    setState(() => _businessHoursStart = time),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _buildTimeSelector(
                                'End Time',
                                _businessHoursEnd,
                                (time) =>
                                    setState(() => _businessHoursEnd = time),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Exclusions
                  Text(
                    'SLA Exclusions',
                    style: AppTextStyles.h3.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: AppColors.softShadow,
                    ),
                    child: Column(
                      children: [
                        SwitchListTile(
                          title: Text(
                            'Exclude Weekends',
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          subtitle: const Text('SLA timer pauses on Sat & Sun'),
                          value: _excludeWeekends,
                          onChanged: (value) =>
                              setState(() => _excludeWeekends = value),
                          activeThumbColor: AppColors.primary,
                        ),
                        const Divider(),
                        SwitchListTile(
                          title: Text(
                            'Exclude Holidays',
                            style: AppTextStyles.bodyMedium.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          subtitle: const Text('SLA timer pauses on holidays'),
                          value: _excludeHolidays,
                          onChanged: (value) =>
                              setState(() => _excludeHolidays = value),
                          activeThumbColor: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Save Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _saveConfiguration,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        'Save Configuration',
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

  Widget _buildSLALimitCard(String priority, int hours) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppColors.softShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _getPriorityColor(priority).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.timer_outlined,
              color: _getPriorityColor(priority),
              size: 24,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  priority,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Response required within',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          Row(
            children: [
              IconButton(
                onPressed: () {
                  if (hours > 1) {
                    setState(() => _slaLimits[priority] = hours - 1);
                  }
                },
                icon: const Icon(Icons.remove_circle_outline_rounded),
                color: AppColors.primary,
              ),
              Text(
                '$hours hr',
                style: AppTextStyles.h3.copyWith(
                  color: _getPriorityColor(priority),
                  fontWeight: FontWeight.w900,
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() => _slaLimits[priority] = hours + 1);
                },
                icon: const Icon(Icons.add_circle_outline_rounded),
                color: AppColors.primary,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimeSelector(
    String label,
    TimeOfDay time,
    Function(TimeOfDay) onChanged,
  ) {
    return GestureDetector(
      onTap: () async {
        final selectedTime = await showTimePicker(
          context: context,
          initialTime: time,
        );
        if (selectedTime != null) {
          onChanged(selectedTime);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textTertiary,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  time.format(context),
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const Icon(Icons.access_time_rounded, size: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getPriorityColor(String priority) {
    if (priority.contains('High')) return AppColors.error;
    if (priority.contains('Medium')) return AppColors.warning;
    return AppColors.primary;
  }

  void _saveConfiguration() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('SLA configuration saved successfully'),
        backgroundColor: AppColors.success,
      ),
    );
  }
}
