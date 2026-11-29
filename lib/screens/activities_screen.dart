import 'package:flutter/material.dart';

import 'package:capstone_dacula/data/dummy_data.dart';
import 'package:capstone_dacula/models/activity.dart';
import 'package:capstone_dacula/models/feedback_entry.dart';
import 'package:capstone_dacula/screens/activity_detail_screen.dart';
import 'package:capstone_dacula/services/feedback_repository.dart';
import 'package:capstone_dacula/widgets/star_rating.dart';

const Color maroon = Color(0xFF701C2D);
const Color gold = Color(0xFFE9B949);
const Color cream = Color(0xFFFAF4E4);

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = FeedbackRepository.instance;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(
              Icons.menu_book_rounded,
              color: gold,
              size: 30,
            ),
            SizedBox(width: 12),
            Text('Student Feedback'),
          ],
        ),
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
        stream: repo.watchAll(),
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

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 1000,
              ),
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  const _WelcomeBanner(),

                  const SizedBox(height: 32),

                  Text(
                    'Available Events',
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium,
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Select an event to submit your evaluation.',
                  ),

                  const SizedBox(height: 20),

                  for (final activity in dummyActivities)
                    _buildActivityCard(activity, entries),

                  const SizedBox(height: 24),

                  const Center(
                    child: Text(
                      'Student Feedback & Evaluation System',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildActivityCard(
    Activity activity,
    List<FeedbackEntry> entries,
  ) {
    final activityEntries = entries
        .where((entry) => entry.activityId == activity.id)
        .toList();

    final count = activityEntries.length;

    final average = count == 0
        ? 0.0
        : activityEntries.fold<int>(
              0,
              (sum, entry) => sum + entry.rating,
            ) /
            count;

    return _ActivityCard(
      activity: activity,
      average: average,
      count: count,
    );
  }
}

class _WelcomeBanner extends StatelessWidget {
  const _WelcomeBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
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
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.school_outlined,
            color: gold,
            size: 42,
          ),

          SizedBox(height: 16),

          Text(
            'Your voice matters.',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          SizedBox(height: 10),

          Text(
            'Share your experience and help improve '
            'future campus events.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
              height: 1.5,
            ),
          ),

          SizedBox(height: 20),

          Row(
            children: [
              Icon(
                Icons.lock_outline,
                color: gold,
                size: 18,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Anonymous evaluations',
                  style: TextStyle(
                    color: gold,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({
    required this.activity,
    required this.average,
    required this.count,
  });

  final Activity activity;
  final double average;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) =>
                  ActivityDetailScreen(activity: activity),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: cream,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.event_note_rounded,
                  color: maroon,
                  size: 32,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      activity.title,
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium,
                    ),

                    const SizedBox(height: 8),

                    Text(
                      '${activity.venue} • '
                      '${activity.durationLabel}',
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment:
                          WrapCrossAlignment.center,
                      children: [
                        StarRating(
                          rating: average,
                          size: 20,
                        ),
                        Text(
                          count == 0
                              ? 'No ratings yet'
                              : '${average.toStringAsFixed(1)}'
                                  ' ($count)',
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'View event and evaluate',
                      style: TextStyle(
                        color: maroon,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              const Icon(
                Icons.chevron_right_rounded,
                color: maroon,
              ),
            ],
          ),
        ),
      ),
    );
  }
}