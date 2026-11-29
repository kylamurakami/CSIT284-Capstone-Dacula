import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:capstone_dacula/data/dummy_data.dart';
import 'package:capstone_dacula/models/activity.dart';
import 'package:capstone_dacula/models/feedback_entry.dart';
import 'package:capstone_dacula/screens/evaluation_form_screen.dart';
import 'package:capstone_dacula/services/feedback_repository.dart';
import 'package:capstone_dacula/widgets/star_rating.dart';

const Color maroon = Color(0xFF701C2D);
const Color gold = Color(0xFFE9B949);
const Color cream = Color(0xFFFAF4E4);

class ActivityDetailScreen extends StatelessWidget {
  const ActivityDetailScreen({
    super.key,
    required this.activity,
  });

  final Activity activity;

  @override
  Widget build(BuildContext context) {
    final repo = FeedbackRepository.instance;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Feedback'),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(3),
          child: ColoredBox(
            color: gold,
            child: SizedBox(
              height: 3,
              width: double.infinity,
            ),
          ),
        ),
      ),

      body: StreamBuilder<List<FeedbackEntry>>(
        stream: repo.watchForActivity(activity.id),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text('Unable to load feedback.'),
            );
          }

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final entries = snapshot.data ?? [];

          final total = entries.fold<int>(
            0,
            (sum, entry) => sum + entry.rating,
          );

          final average =
              entries.isEmpty ? 0.0 : total / entries.length;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 850,
              ),
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  // Event information
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: maroon,
                      borderRadius: BorderRadius.circular(16),
                      border: const Border(
                        bottom: BorderSide(
                          color: gold,
                          width: 5,
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.event_note_rounded,
                          color: gold,
                          size: 42,
                        ),

                        const SizedBox(height: 16),

                        Text(
                          activity.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          activity.description,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      for (final id in activity.categories)
                        Chip(
                          label: Text(_categoryTitle(id)),
                        ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  _InfoRow(
                    icon: Icons.location_on_outlined,
                    label: 'Venue',
                    value: activity.venue,
                  ),

                  _InfoRow(
                    icon: Icons.schedule_outlined,
                    label: 'Duration',
                    value: activity.durationLabel,
                  ),

                  _InfoRow(
                    icon: Icons.school_outlined,
                    label: 'Skill level',
                    value: activity.skillLevel.label,
                  ),

                  const SizedBox(height: 24),

                  // Average rating section
                  Container(
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: cream,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: gold.withValues(alpha: 0.5),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Average Rating',
                          style: text.titleLarge,
                        ),

                        const SizedBox(height: 16),

                        Text(
                          entries.isEmpty
                              ? '—'
                              : average.toStringAsFixed(1),
                          style: const TextStyle(
                            color: maroon,
                            fontSize: 64,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const Text(
                          'out of 5',
                          style: TextStyle(
                            color: maroon,
                            fontSize: 16,
                          ),
                        ),

                        const SizedBox(height: 16),

                        StarRating(
                          rating: average,
                          size: 36,
                        ),

                        const SizedBox(height: 12),

                        Text(
                          entries.isEmpty
                              ? 'No evaluations submitted yet'
                              : 'Based on ${entries.length} '
                                  'evaluation'
                                  '${entries.length == 1 ? '' : 's'}',
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              EvaluationFormScreen(
                            activity: activity,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.rate_review_outlined,
                    ),
                    label: const Text('Rate This Event'),
                  ),

                  const SizedBox(height: 32),

                  const Divider(),

                  const SizedBox(height: 16),

                  Text(
                    'Student Comments',
                    style: text.headlineSmall,
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Feedback submitted anonymously.',
                  ),

                  const SizedBox(height: 16),

                  if (entries.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius:
                            BorderRadius.circular(12),
                      ),
                      child: const Column(
                        children: [
                          Icon(
                            Icons.chat_bubble_outline,
                            size: 36,
                            color: Colors.grey,
                          ),
                          SizedBox(height: 12),
                          Text('No feedback yet.'),
                        ],
                      ),
                    ),

                  for (final entry in entries)
                    _FeedbackTile(
                      entry: entry,
                      onEdit: () =>
                          _editFeedback(context, entry),
                      onDelete: () =>
                          _deleteFeedback(context, entry),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  String _categoryTitle(String id) {
    for (final category in availableCategories) {
      if (category.id == id) {
        return category.title;
      }
    }
    return id;
  }

  Future<void> _editFeedback(
    BuildContext context,
    FeedbackEntry entry,
  ) async {
    final updated = await showDialog<bool>(
      context: context,
      builder: (_) => _EditFeedbackDialog(entry: entry),
    );

    if (!context.mounted) return;

    if (updated == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Feedback updated.'),
        ),
      );
    }
  }

  Future<void> _deleteFeedback(
    BuildContext context,
    FeedbackEntry entry,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete feedback?'),
        content: const Text(
          'Are you sure you want to delete this feedback?',
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    try {
      await FeedbackRepository.instance.delete(entry);

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Feedback deleted.'),
        ),
      );
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to delete feedback.'),
        ),
      );
    }
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, color: maroon, size: 22),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              '$label: $value',
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

class _EditFeedbackDialog extends StatefulWidget {
  const _EditFeedbackDialog({
    required this.entry,
  });

  final FeedbackEntry entry;

  @override
  State<_EditFeedbackDialog> createState() =>
      _EditFeedbackDialogState();
}

class _EditFeedbackDialogState
    extends State<_EditFeedbackDialog> {
  late final TextEditingController _commentController;
  late int _rating;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();

    _commentController = TextEditingController(
      text: widget.entry.comment,
    );

    _rating = widget.entry.rating;
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_isSaving) return;

    setState(() => _isSaving = true);

    try {
      await FeedbackRepository.instance.update(
        FeedbackEntry(
          id: widget.entry.id,
          activityId: widget.entry.activityId,
          rating: _rating,
          comment: _commentController.text.trim(),
          submittedAt: widget.entry.submittedAt,
          userId: widget.entry.userId,
        ),
      );

      if (!mounted) return;

      Navigator.of(context).pop(true);
    } catch (error) {
      if (!mounted) return;

      setState(() => _isSaving = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to update feedback.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      title: const Text(
        'Edit Your Feedback',
        style: TextStyle(
          color: maroon,
          fontWeight: FontWeight.bold,
        ),
      ),

      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            StarRating(
              rating: _rating.toDouble(),
              size: 32,
              onChanged: _isSaving
                  ? null
                  : (value) {
                      setState(() => _rating = value);
                    },
            ),

            const SizedBox(height: 20),

            TextField(
              controller: _commentController,
              maxLines: 4,
              maxLength: 300,
              enabled: !_isSaving,
              decoration: const InputDecoration(
                labelText: 'Comments (optional)',
              ),
            ),
          ],
        ),
      ),

      actions: [
        TextButton(
          onPressed: _isSaving
              ? null
              : () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),

        FilledButton(
          onPressed: _isSaving ? null : _save,
          child: _isSaving
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
              : const Text('Save Changes'),
        ),
      ],
    );
  }
}

class _FeedbackTile extends StatelessWidget {
  const _FeedbackTile({
    required this.entry,
    required this.onEdit,
    required this.onDelete,
  });

  final FeedbackEntry entry;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final currentUserId =
        FirebaseAuth.instance.currentUser?.uid;

    final isOwner =
        currentUserId != null &&
        entry.userId == currentUserId;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: cream,
                  child: Icon(
                    Icons.person_outline,
                    color: maroon,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    isOwner
                        ? 'Your Feedback'
                        : 'Anonymous Student',
                    style: const TextStyle(
                      color: maroon,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                if (isOwner)
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'edit') {
                        onEdit();
                      } else if (value == 'delete') {
                        onDelete();
                      }
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(
                        value: 'edit',
                        child: Text('Edit feedback'),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: Text('Delete feedback'),
                      ),
                    ],
                  ),
              ],
            ),

            const SizedBox(height: 12),

            StarRating(
              rating: entry.rating.toDouble(),
              size: 20,
            ),

            const SizedBox(height: 12),

            Text(
              entry.comment.isEmpty
                  ? 'No comment provided.'
                  : entry.comment,
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}