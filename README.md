
# Wildcats Student Feedback

## Live Application

[Open Wildcats Student Feedback](https://csit284-capstone-dacula.web.app)

## Project Overview

Wildcats Student Feedback is a web-based event evaluation application developed for Cebu Institute of Technology – University (CIT-U). It allows students to anonymously rate university events, provide comments, and view overall event ratings.

The application addresses the need for a simple and accessible platform where students can share their experiences and suggestions regarding university activities. Through this system, students can express their opinions without displaying their personal identities.

The application uses Flutter for the frontend and Firebase for backend services, authentication, database management, and web hosting.

## Project Objectives

- Provide a simple and accessible event evaluation platform.
- Allow students to submit anonymous ratings and comments.
- Display average event ratings in real time.
- Allow students to edit and delete their own feedback.
- Store feedback securely using Firebase Cloud Firestore.
- Provide a responsive interface for desktop and mobile browsers.

## Developer Information

| Information | Details |
|---|---|
| Developer | Kyle Dacula |
| University | Cebu Institute of Technology – University |
| Course | CSIT284 |
| Section | [Insert Section] |
| Workstation | 39 |
| Academic Year | 2026–2027 |

## Main Features

### Event Homepage

- Displays 10 CIT-U campus events.
- Shows the average rating and number of feedback responses for each event.
- Uses a maroon, gold, and white interface inspired by CIT-U.

### Event Details

- Displays event descriptions, categories, venues, and other event information.
- Shows average ratings and submitted feedback.
- Provides access to the event evaluation form.

### Event Evaluation

- Allows students to rate events from 1 to 5 stars.
- Supports optional comments with a maximum of 300 characters.
- Validates the rating before submission.
- Displays a confirmation message after successful submission.

### Feedback Management

- Allows students to edit their own feedback.
- Allows students to delete their own feedback.
- Automatically recalculates average ratings after changes.
- Saves feedback in Firebase Cloud Firestore.

### Anonymous Authentication

- Automatically authenticates users through Firebase Anonymous Authentication.
- Does not require manual registration or login.
- Does not display students' names in submitted feedback.
- Uses anonymous user IDs to identify feedback ownership.

### Responsive Design

- Supports desktop and mobile web browsers.
- Uses Flutter Material Design 3.
- Provides a consistent and user-friendly interface.

## Available Campus Events

The application currently includes the following 10 seeded events:

1. CIT-U Intramurals
2. Colors' Day
3. Founder's Day
4. University Day
5. Conferment Day
6. Parangal
7. Crowning of the King and Queen of Engineers
8. AI and Beyond Symposium
9. DHTM Days
10. Startup Grant Fund Bootcamp

## Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Frontend development |
| Dart | Programming language |
| Material Design 3 | User interface design |
| Firebase Core | Firebase initialization |
| Firebase Authentication | Anonymous user authentication |
| Cloud Firestore | Feedback database |
| Firebase Hosting | Web application deployment |
| Git | Version control |
| GitHub | Source code repository |
| Visual Studio Code | Development environment |

## System Architecture

The application follows a structured architecture that separates the user interface, data models, and database operations.

```text
Student
   |
   v
Flutter User Interface
   |
   v
Feedback Repository
   |
   +---- Firebase Authentication
   |
   +---- Cloud Firestore
```

Flutter handles the application interface and user interactions, while Firebase provides authentication and persistent data storage.

The feedback repository manages communication between the Flutter application and Cloud Firestore.

## Project Folder Structure

```text
lib/
├── data/
│   ├── dummy_data.dart
│   └── dummy_feedback.dart
├── models/
│   ├── activity.dart
│   ├── activity_category.dart
│   └── feedback_entry.dart
├── screens/
│   ├── activities_screen.dart
│   ├── activity_detail_screen.dart
│   └── evaluation_form_screen.dart
├── services/
│   └── feedback_repository.dart
├── widgets/
│   ├── activity_image.dart
│   └── star_rating.dart
├── firebase_options.dart
└── main.dart
```

## Application Navigation

```text
Homepage
   |
   v
Event Details
   |
   v
Evaluation Form
   |
   v
Submission Confirmation
   |
   +---- View Average Rating
   |
   +---- Back to Home
```

Students can also edit or delete their own submitted feedback from the event details screen.

## State Management

The application uses Flutter's built-in state management features.

- StatefulWidget manages changing interface states.
- setState updates selected ratings and form states.
- StreamBuilder listens to real-time feedback updates from Cloud Firestore.
- Navigator manages navigation between application screens.

## Database Structure

The application uses Cloud Firestore to store student feedback.

### Collection: feedback

| Field | Data Type | Description |
|---|---|---|
| activityId | String | Identifies the evaluated event |
| rating | Integer | Rating from 1 to 5 |
| comment | String | Optional feedback comment |
| submittedAt | Timestamp | Date and time of submission |
| userId | String | Anonymous Firebase user ID |

Each feedback entry is stored as a separate Firestore document with a unique document ID.

### CRUD Operations

| Operation | Function |
|---|---|
| Create | Submit new feedback |
| Read | View feedback and average ratings |
| Update | Edit existing feedback |
| Delete | Remove existing feedback |

## Security and Data Validation

The application implements Firebase Authentication and Firestore Security Rules to protect feedback data.

- Users must be authenticated to submit feedback.
- Ratings must be between 1 and 5.
- Comments must not exceed 300 characters.
- Users can only edit or delete feedback that belongs to them.
- Personal names are not required or displayed.

## Installation and Setup

### Prerequisites

Make sure the following are installed:

- Flutter SDK
- Dart SDK (included with Flutter)
- Git
- Google Chrome
- Visual Studio Code or another compatible IDE
- Internet connection

### Step 1: Clone the Repository

Open a terminal and run:

```bash
git clone --branch main https://github.com/kylamurakami/CSIT284-Capstone-Dacula.git
```

### Step 2: Open the Project Directory

```bash
cd CSIT284-Capstone-Dacula
```

### Step 3: Open the Project in Visual Studio Code

```bash
code .
```

Alternatively, open the project folder manually using your preferred IDE.

### Step 4: Check the Flutter Environment

```bash
flutter doctor
```

Resolve any issues related to Flutter web development before continuing.

### Step 5: Install Dependencies

```bash
flutter pub get
```

### Step 6: Firebase Configuration

The Firebase configuration file is already included in the repository:

```text
lib/firebase_options.dart
```

No additional Firebase configuration is required when running the application using its existing Firebase project.

An internet connection is required to access Firebase services.

### Step 7: Check for Code Issues

```bash
flutter analyze
```

### Step 8: Run the Application

```bash
flutter run -d chrome
```

The Wildcats Student Feedback application will open in Google Chrome.

### Important Note

Always clone the latest version from the main branch of this repository. Avoid using previously downloaded ZIP files, as they may contain outdated versions of the application.

## Application Screenshots

### Homepage

![Homepage](screenshots/homepage.png)

### Event Details

![Event Details](screenshots/event_details.png)

### Evaluation Form

![Evaluation Form](screenshots/evaluation_form.png)

### Submission Confirmation

![Submission Confirmation](screenshots/submission_confirmation.png)

### Average Rating and Feedback

![Average Rating](screenshots/average_rating.png)

### Edit Feedback

![Edit Feedback](screenshots/edit_feedback.png)

### Mobile Responsive View

![Mobile View](screenshots/mobile_view.png)

### Delete Feedback

![Delete Feedback](screenshots/delete_feedback.png)

Displays a confirmation dialog before deleting feedback.
Once confirmed, the feedback is removed from Cloud Firestore,
and the average rating is automatically recalculated.

### Firebase Database

![Firebase Database](screenshots/firebase_database.png)

## Testing and Validation

The application was tested to ensure that its main features work correctly.

| Test Case | Result |
|---|---|
| Open application | Passed |
| Display campus events | Passed |
| Navigate to event details | Passed |
| Open evaluation form | Passed |
| Submit without selecting a rating | Passed |
| Select star rating | Passed |
| Submit feedback with a comment | Passed |
| Submit feedback without a comment | Passed |
| Display submission confirmation | Passed |
| Update average rating | Passed |
| Retain feedback after refreshing | Passed |
| Edit feedback | Passed |
| Delete feedback | Passed |
| Responsive browser layout | Passed |

## Challenges and Solutions

### Firebase Integration

Connecting the application to Firebase required proper configuration and initialization. This was resolved by configuring Firebase services and integrating the required Flutter packages.

### Feedback Ownership

The application needed a way to identify feedback owners without requiring students to create personal accounts. Firebase Anonymous Authentication was implemented to allow users to manage their own feedback.

### Data Validation

Input validation and Firestore Security Rules were implemented to prevent invalid ratings, excessive comment lengths, and unauthorized feedback modifications.

### Deployment

During deployment, the browser sometimes displayed an older version of the application. The application was rebuilt and redeployed, and the browser cache was refreshed to display the updated version.

## Known Limitations

- The 10 campus events are currently seeded in the source code.
- Adding new events requires modifying the source code and redeploying the application.
- The application does not include an administrator dashboard.
- An internet connection is required to access Firebase services.
- Anonymous users may lose access to their previous feedback if their browser authentication data is cleared.
- The application is primarily designed and tested for web browsers.

## Future Improvements

- Store campus events directly in Cloud Firestore.
- Add an administrator dashboard for managing events.
- Add event search and category filtering.
- Provide detailed feedback analytics and reports.
- Add event schedules and evaluation deadlines.
- Expand support and testing for mobile applications.

## Conclusion

Wildcats Student Feedback provides a simple and accessible platform for evaluating university events. Through Flutter and Firebase, the application supports anonymous feedback, real-time rating updates, persistent data storage, and feedback management.

This project helped the developer gain practical experience in Flutter development, Firebase integration, database management, input validation, security rules, application testing, and web deployment.

## Project Links

- GitHub Repository: https://github.com/kylamurakami/CSIT284-Capstone-Dacula
- Live Application: https://csit284-capstone-dacula.web.app

---

Developed as a CSIT284 Capstone Project at Cebu Institute of Technology – University.
