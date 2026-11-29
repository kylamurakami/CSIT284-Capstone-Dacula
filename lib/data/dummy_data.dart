import 'package:capstone_dacula/models/activity.dart';
import 'package:capstone_dacula/models/activity_category.dart';

const List<ActivityCategory> availableCategories = [
  ActivityCategory(id: 'academic', title: 'Academic'),
  ActivityCategory(id: 'sports', title: 'Sports'),
  ActivityCategory(id: 'social', title: 'Social'),
  ActivityCategory(id: 'technology', title: 'Technology'),
];

const List<Activity> dummyActivities = [
  Activity(
    id: 'a1',
    title: 'Campus Sports Festival',
    venue: 'University Gymnasium',
    durationLabel: '1 day',
    imageUrl: '',
    categories: ['sports', 'social'],
    description: 'A campus event featuring sports competitions and activities.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'a2',
    title: 'Technology Workshop',
    venue: 'IT Building',
    durationLabel: '3 hours',
    imageUrl: '',
    categories: ['academic', 'technology'],
    description: 'A learning workshop where students explore technology topics.',
    skillLevel: ActivitySkillLevel.intermediate,
  ),

  Activity(
    id: 'a3',
    title: 'Student Gathering',
    venue: 'University Activity Center',
    durationLabel: '4 hours',
    imageUrl: '',
    categories: ['social'],
    description: 'A gathering where students can connect and participate in activities.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'a4',
    title: 'Student Orientation',
    venue: 'University Gymnasium',
    durationLabel: '3 hours',
    imageUrl: '',
    categories: ['academic', 'social'],
    description: 'An orientation program introducing students to university policies, services, and facilities.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'a5',
    title: 'Career Development Seminar',
    venue: 'University Auditorium',
    durationLabel: '2 hours',
    imageUrl: '',
    categories: ['academic'],
    description: 'A seminar that helps students prepare for future careers, job interviews, and professional opportunities.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'a6',
    title: 'Programming Competition',
    venue: 'Computer Laboratory',
    durationLabel: '4 hours',
    imageUrl: '',
    categories: ['academic', 'technology'],
    description: 'A competition where students demonstrate their programming and problem-solving skills.',
    skillLevel: ActivitySkillLevel.intermediate,
  ),

  Activity(
    id: 'a7',
    title: 'University Intramurals',
    venue: 'University Gymnasium',
    durationLabel: '3 days',
    imageUrl: '',
    categories: ['sports', 'social'],
    description: 'A university-wide event promoting teamwork, sportsmanship, and student participation through sports.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'a8',
    title: 'Cultural and Arts Festival',
    venue: 'University Activity Center',
    durationLabel: '1 day',
    imageUrl: '',
    categories: ['social'],
    description: 'A celebration of student creativity through music, dance, art, and cultural performances.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'a9',
    title: 'Cybersecurity Awareness Seminar',
    venue: 'IT Building',
    durationLabel: '2 hours',
    imageUrl: '',
    categories: ['academic', 'technology'],
    description: 'An educational seminar about online safety, data privacy, and responsible use of technology.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'a10',
    title: 'Community Outreach Program',
    venue: 'University Activity Center',
    durationLabel: '1 day',
    imageUrl: '',
    categories: ['social', 'academic'],
    description: 'A volunteer program that encourages students to participate in community service and social responsibility activities.',
    skillLevel: ActivitySkillLevel.beginner,
  ),
];