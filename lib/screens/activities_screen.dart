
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
              Icons.school_rounded,
              color: gold,
              size: 30,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Wildcats Student Feedback',
                style: TextStyle(fontSize: 20),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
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

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Campus Events',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: cream,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${dummyActivities.length} events',
                          style: const TextStyle(
                            color: maroon,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Select a CIT-U event to share your feedback.',
                  ),

                  const SizedBox(height: 20),

                  for (final activity in dummyActivities)
                    _buildActivityCard(activity, entries),

                  const SizedBox(height: 24),

                  const Center(
                    child: Column(
                      children: [
                        Text(
                          'Wildcats Student Feedback',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: maroon,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Cebu Institute of Technology - University',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Student Capstone Project',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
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
            'CEBU INSTITUTE OF TECHNOLOGY - UNIVERSITY',
            style: TextStyle(
              color: gold,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),

          SizedBox(height: 12),

          Text(
            'Hey, Wildcats!',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          SizedBox(height: 8),

          Text(
            'Your voice matters.',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: gold,
            ),
          ),

          SizedBox(height: 12),

          Text(
            'Share your campus experiences and help '
            'improve future CIT-U events.',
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
                  'Anonymous student feedback',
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

  IconData _getEventIcon() {
    if (activity.categories.contains('sports')) {
      return Icons.emoji_events_outlined;
    }

    if (activity.categories.contains('technology')) {
      return Icons.computer_rounded;
    }

    if (activity.categories.contains('academic')) {
      return Icons.school_outlined;
    }

    if (activity.categories.contains('social')) {
      return Icons.groups_outlined;
    }

    return Icons.event_note_rounded;
  }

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
                child: Icon(
                  _getEventIcon(),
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
