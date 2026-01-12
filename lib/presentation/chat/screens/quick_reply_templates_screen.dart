import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

class QuickReplyTemplatesScreen extends StatefulWidget {
  const QuickReplyTemplatesScreen({super.key});

  @override
  State<QuickReplyTemplatesScreen> createState() =>
      _QuickReplyTemplatesScreenState();
}

class _QuickReplyTemplatesScreenState extends State<QuickReplyTemplatesScreen> {
  final List<Map<String, String>> _templates = [
    {
      'category': 'Greeting',
      'shortcut': '/hi',
      'message': 'Hello! How can I help you today?',
    },
    {
      'category': 'Pricing',
      'shortcut': '/price',
      'message': 'Please share your requirements for a detailed quote.',
    },
    {
      'category': 'Delivery',
      'shortcut': '/delivery',
      'message': 'We deliver pan-India within 7-10 business days.',
    },
    {
      'category': 'Custom',
      'shortcut': '/moq',
      'message': 'Our minimum order quantity is 10 units.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Quick Reply Templates',
          style: AppTextStyles.h2.copyWith(fontWeight: FontWeight.w900),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: AppColors.primary),
            onPressed: () => _showTemplateDialog(),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: _templates.length,
        itemBuilder: (context, index) => _buildTemplateCard(index),
      ),
    );
  }

  Widget _buildTemplateCard(int index) {
    final template = _templates[index];
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppColors.softShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  template['category']!,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, size: 20),
                    onPressed: () => _showTemplateDialog(index: index),
                    color: AppColors.primary,
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, size: 20),
                    onPressed: () => _deleteTemplate(index),
                    color: AppColors.error,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  template['shortcut']!,
                  style: AppTextStyles.bodySmall.copyWith(
                    fontFamily: 'monospace',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            template['message']!,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  void _deleteTemplate(int index) {
    setState(() {
      _templates.removeAt(index);
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Template deleted')));
  }

  void _showTemplateDialog({int? index}) {
    final isEditing = index != null;
    final categoryController = TextEditingController(
      text: isEditing ? _templates[index]['category'] : '',
    );
    final shortcutController = TextEditingController(
      text: isEditing ? _templates[index]['shortcut'] : '',
    );
    final messageController = TextEditingController(
      text: isEditing ? _templates[index]['message'] : '',
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEditing ? 'Edit Template' : 'Add Template'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: categoryController,
                decoration: const InputDecoration(labelText: 'Category'),
              ),
              TextField(
                controller: shortcutController,
                decoration: const InputDecoration(labelText: 'Shortcut'),
              ),
              TextField(
                controller: messageController,
                decoration: const InputDecoration(labelText: 'Message'),
                maxLines: 3,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                if (isEditing) {
                  _templates[index] = {
                    'category': categoryController.text,
                    'shortcut': shortcutController.text,
                    'message': messageController.text,
                  };
                } else {
                  _templates.add({
                    'category': categoryController.text,
                    'shortcut': shortcutController.text,
                    'message': messageController.text,
                  });
                }
              });
              Navigator.pop(context);
            },
            child: Text(isEditing ? 'Save' : 'Add'),
          ),
        ],
      ),
    );
  }
}
