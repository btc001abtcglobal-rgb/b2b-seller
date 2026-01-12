import 'package:flutter/material.dart';
import '../../../config/app_colors.dart';
import '../../../config/app_text_styles.dart';

/// Screen for adding and viewing lead notes (Internal CRM)
class LeadNotesScreen extends StatefulWidget {
  final String leadId;
  final String buyerName;

  const LeadNotesScreen({
    super.key,
    required this.leadId,
    this.buyerName = 'Rajesh Kumar',
  });

  @override
  State<LeadNotesScreen> createState() => _LeadNotesScreenState();
}

class _LeadNotesScreenState extends State<LeadNotesScreen> {
  final TextEditingController _noteController = TextEditingController();
  String _selectedCategory = 'Call';

  final List<LeadNote> _notes = [
    LeadNote(
      id: '1',
      content:
          'Initial call made. Customer interested in bulk order of 500 units.',
      category: NoteCategory.call,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      author: 'You',
    ),
    LeadNote(
      id: '2',
      content: 'Sent quotation via email. Waiting for response.',
      category: NoteCategory.email,
      timestamp: DateTime.now().subtract(const Duration(hours: 5)),
      author: 'You',
    ),
    LeadNote(
      id: '3',
      content: 'Meeting scheduled for tomorrow at 3 PM.',
      category: NoteCategory.meeting,
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      author: 'Sales Team',
    ),
  ];

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Lead Notes',
              style: AppTextStyles.h3.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              widget.buyerName,
              style: AppTextStyles.bodySmall.copyWith(
                color: Colors.white.withValues(alpha: 0.9),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.download_rounded, color: Colors.white),
            onPressed: _exportNotes,
          ),
        ],
      ),
      body: Column(
        children: [
          // Notes Timeline
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                return _buildNoteCard(
                  _notes[index],
                  index == _notes.length - 1,
                );
              },
            ),
          ),

          // Add Note Section
          Container(
            padding: const EdgeInsets.all(16),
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
            child: SafeArea(
              child: Column(
                children: [
                  // Category Selection
                  Row(
                    children: [
                      _buildCategoryChip('Call', Icons.phone_outlined),
                      const SizedBox(width: 8),
                      _buildCategoryChip('Email', Icons.email_outlined),
                      const SizedBox(width: 8),
                      _buildCategoryChip('Meeting', Icons.event_outlined),
                      const SizedBox(width: 8),
                      _buildCategoryChip('Note', Icons.note_outlined),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Note Input
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _noteController,
                          decoration: InputDecoration(
                            hintText: 'Add a note...',
                            filled: true,
                            fillColor: AppColors.background,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                          maxLines: 2,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          onPressed: _addNote,
                          icon: const Icon(
                            Icons.send_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoteCard(LeadNote note, bool isLast) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline
        Column(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: _getCategoryColor(note.category).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getCategoryIcon(note.category),
                color: _getCategoryColor(note.category),
                size: 20,
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 60,
                color: AppColors.textTertiary.withValues(alpha: 0.2),
              ),
          ],
        ),
        const SizedBox(width: 12),
        // Note Content
        Expanded(
          child: Container(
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
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _getCategoryColor(
                          note.category,
                        ).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        note.category.name.toUpperCase(),
                        style: AppTextStyles.bodySmall.copyWith(
                          color: _getCategoryColor(note.category),
                          fontWeight: FontWeight.w900,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      _formatTimestamp(note.timestamp),
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  note.content,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textPrimary,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'By ${note.author}',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textTertiary,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryChip(String label, IconData icon) {
    final isSelected = _selectedCategory == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedCategory = label),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : AppColors.background,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.white : AppColors.textTertiary,
                size: 18,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: AppTextStyles.bodySmall.copyWith(
                  color: isSelected ? Colors.white : AppColors.textTertiary,
                  fontWeight: FontWeight.w900,
                  fontSize: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getCategoryIcon(NoteCategory category) {
    switch (category) {
      case NoteCategory.call:
        return Icons.phone_outlined;
      case NoteCategory.email:
        return Icons.email_outlined;
      case NoteCategory.meeting:
        return Icons.event_outlined;
      case NoteCategory.note:
        return Icons.note_outlined;
    }
  }

  Color _getCategoryColor(NoteCategory category) {
    switch (category) {
      case NoteCategory.call:
        return AppColors.success;
      case NoteCategory.email:
        return AppColors.primary;
      case NoteCategory.meeting:
        return AppColors.warning;
      case NoteCategory.note:
        return AppColors.iconLeads;
    }
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }

  void _addNote() {
    if (_noteController.text.isNotEmpty) {
      setState(() {
        _notes.insert(
          0,
          LeadNote(
            id: DateTime.now().toString(),
            content: _noteController.text,
            category: _getCategoryFromString(_selectedCategory),
            timestamp: DateTime.now(),
            author: 'You',
          ),
        );
        _noteController.clear();
      });
    }
  }

  NoteCategory _getCategoryFromString(String category) {
    switch (category) {
      case 'Call':
        return NoteCategory.call;
      case 'Email':
        return NoteCategory.email;
      case 'Meeting':
        return NoteCategory.meeting;
      default:
        return NoteCategory.note;
    }
  }

  void _exportNotes() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Exporting lead history...'),
        backgroundColor: AppColors.success,
      ),
    );
  }
}

// Models
enum NoteCategory { call, email, meeting, note }

class LeadNote {
  final String id;
  final String content;
  final NoteCategory category;
  final DateTime timestamp;
  final String author;

  LeadNote({
    required this.id,
    required this.content,
    required this.category,
    required this.timestamp,
    required this.author,
  });
}
