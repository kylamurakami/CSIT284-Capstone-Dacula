import 'package:flutter/material.dart';

import 'package:capstone_dacula/models/activity.dart';
import 'package:capstone_dacula/models/feedback_entry.dart';
import 'package:capstone_dacula/services/feedback_repository.dart';
import 'package:capstone_dacula/widgets/star_rating.dart';

const Color maroon = Color(0xFF701C2D);
const Color gold = Color(0xFFE9B949);
const Color cream = Color(0xFFFAF4E4);

class EvaluationFormScreen extends StatefulWidget {
  const EvaluationFormScreen({
    super.key,
    required this.activity,
  });

  final Activity activity;

  @override
  State<EvaluationFormScreen> createState() =>
      _EvaluationFormScreenState();
}

class _EvaluationFormScreenState
    extends State<EvaluationFormScreen> {
  final _commentController = TextEditingController();

  int _rating = 0;
  bool _showRatingError = false;
  bool _isSubmitting = false;
  bool _submitted = false;

  final List<String> _ratingLabels = [
    'Select your rating',
    'Very Poor',
    'Poor',
    'Average',
    'Good',
    'Excellent',
  ];

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting || _submitted) return;

    if (_rating == 0) {
      setState(() => _showRatingError = true);
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() => _isSubmitting = true);

    try {
      await FeedbackRepository.instance.add(
        FeedbackEntry(
          activityId: widget.activity.id,
          rating: _rating,
          comment: _commentController.text.trim(),
          submittedAt: DateTime.now(),
        ),
      );

      if (!mounted) return;

      setState(() {
        _submitted = true;
      });
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Unable to submit feedback. Please try again.',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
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

      body: SafeArea(
        child: _submitted
            ? _buildConfirmation()
            : _buildEvaluationForm(),
      ),
    );
  }

  Widget _buildEvaluationForm() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 750,
        ),
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 12),

            const Text(
              'EVENT EVALUATION',
              style: TextStyle(
                color: maroon,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Share your feedback',
              style: TextStyle(
                color: maroon,
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Help us improve future campus events '
              'by sharing your experience.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: cream,
                borderRadius: BorderRadius.circular(12),
                border: const Border(
                  left: BorderSide(
                    color: gold,
                    width: 5,
                  ),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.event_note_outlined,
                    color: maroon,
                    size: 30,
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'You are evaluating',
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 12,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          widget.activity.title,
                          style: const TextStyle(
                            color: maroon,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'Your rating',
              style: TextStyle(
                color: maroon,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'How would you rate this event?',
            ),

            const SizedBox(height: 16),

            Container(
              padding: const EdgeInsets.symmetric(
                vertical: 20,
                horizontal: 8,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.grey.shade300,
                ),
              ),
              child: Column(
                children: [
                  StarRating(
                    rating: _rating.toDouble(),
                    size: 42,
                    onChanged: _isSubmitting
                        ? null
                        : (value) {
                            setState(() {
                              _rating = value;
                              _showRatingError = false;
                            });
                          },
                  ),

                  const SizedBox(height: 12),

                  Text(
                    _ratingLabels[_rating],
                    style: const TextStyle(
                      color: maroon,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            if (_showRatingError)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text(
                  'Please select a rating.',
                  style: TextStyle(color: Colors.red),
                ),
              ),

            const SizedBox(height: 28),

            const Text(
              'Your comments',
              style: TextStyle(
                color: maroon,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Tell us about your experience (optional).',
            ),

            const SizedBox(height: 12),

            TextField(
              controller: _commentController,
              maxLines: 5,
              maxLength: 300,
              enabled: !_isSubmitting,
              decoration: const InputDecoration(
                hintText: 'Write your feedback here...',
                alignLabelWithHint: true,
              ),
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cream,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.lock_outline,
                    color: maroon,
                  ),

                  SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Submit anonymously',
                          style: TextStyle(
                            color: maroon,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          'Your name is not displayed '
                          'with your feedback.',
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            FilledButton.icon(
              onPressed: _isSubmitting ? null : _submit,
              icon: _isSubmitting
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.send_outlined),
              label: Text(
                _isSubmitting
                    ? 'Submitting...'
                    : 'Submit Evaluation',
              ),
            ),

            const SizedBox(height: 12),

            OutlinedButton(
              onPressed: _isSubmitting
                  ? null
                  : () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // Submission confirmation page
  Widget _buildConfirmation() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 600,
          ),
          child: Column(
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: cream,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle_outline_rounded,
                  color: maroon,
                  size: 76,
                ),
              ),

              const SizedBox(height: 28),

              const Text(
                'Thank you for your feedback!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: maroon,
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Your evaluation was successfully '
                'submitted anonymously.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 28),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: cream,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Your submitted rating',
                      style: TextStyle(
                        color: maroon,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    StarRating(
                      rating: _rating.toDouble(),
                      size: 34,
                    ),

                    const SizedBox(height: 8),

                    Text(
                      '$_rating out of 5',
                      style: const TextStyle(
                        color: maroon,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.bar_chart_rounded),
                  label: const Text('View Average Rating'),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).popUntil(
                      (route) => route.isFirst,
                    );
                  },
                  icon: const Icon(Icons.home_outlined),
                  label: const Text('Back to Home'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}