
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
    id: 'citu_intramurals',
    title: 'CIT-U Intramurals',
    venue: 'CIT-U Campus',
    durationLabel: 'Multi-day event',
    imageUrl: '',
    categories: ['sports', 'social'],
    description:
        'A university-wide sports event where Wildcats compete in different games while promoting teamwork and sportsmanship.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'citu_colors_day',
    title: "Colors' Day",
    venue: 'CIT-U Campus',
    durationLabel: 'University celebration',
    imageUrl: '',
    categories: ['social'],
    description:
        'A university tradition that celebrates school spirit, student unity, and the identity of the Wildcat community.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'citu_founders_day',
    title: "Founder's Day",
    venue: 'CIT-U Campus',
    durationLabel: 'University celebration',
    imageUrl: '',
    categories: ['academic', 'social'],
    description:
        'A celebration honoring the university founders and their contributions to education and the CIT-U community.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'citu_university_day',
    title: 'University Day',
    venue: 'CIT-U Campus',
    durationLabel: 'University celebration',
    imageUrl: '',
    categories: ['academic', 'social'],
    description:
        'A celebration of the achievements, history, and development of Cebu Institute of Technology - University.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'citu_conferment_day',
    title: 'Conferment Day',
    venue: 'CIT-U Campus',
    durationLabel: 'University celebration',
    imageUrl: '',
    categories: ['academic', 'social'],
    description:
        'An event commemorating the conferment of university status and celebrating the achievements of CIT-U.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'citu_parangal',
    title: 'Parangal',
    venue: 'CIT-U Campus',
    durationLabel: 'Recognition ceremony',
    imageUrl: '',
    categories: ['academic'],
    description:
        'A recognition event celebrating outstanding achievements and excellence within the CIT-U community.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'citu_king_queen_engineers',
    title: 'Crowning of the King and Queen of Engineers',
    venue: 'CIT-U Campus',
    durationLabel: 'University tradition',
    imageUrl: '',
    categories: ['academic', 'social'],
    description:
        'A traditional university event celebrating the heritage and achievements of the engineering community.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'citu_ai_symposium',
    title: 'AI and Beyond Symposium',
    venue: 'CIT-U Campus',
    durationLabel: 'Symposium',
    imageUrl: '',
    categories: ['academic', 'technology'],
    description:
        'An educational event where students learn about artificial intelligence and emerging technologies.',
    skillLevel: ActivitySkillLevel.intermediate,
  ),

  Activity(
    id: 'citu_dhtm_days',
    title: 'DHTM Days',
    venue: 'CIT-U Campus',
    durationLabel: 'Department event',
    imageUrl: '',
    categories: ['academic', 'social'],
    description:
        'An event celebrating hospitality and tourism students through learning activities and competitions.',
    skillLevel: ActivitySkillLevel.beginner,
  ),

  Activity(
    id: 'citu_startup_bootcamp',
    title: 'Startup Grant Fund Bootcamp',
    venue: 'CIT-U Campus',
    durationLabel: 'Bootcamp',
    imageUrl: '',
    categories: ['academic', 'technology'],
    description:
        'A learning program that encourages innovation, entrepreneurship, and the development of startup ideas.',
    skillLevel: ActivitySkillLevel.intermediate,
  ),
];
