
# Wildcats Student Feedback

## Project Description

Wildcats Student Feedback is a Flutter-based student
capstone application designed for Cebu Institute of
Technology - University.

The application allows students to evaluate campus
events by submitting star ratings and optional comments
without displaying their names.

Its purpose is to help gather student opinions and
identify areas for improvement in future campus events.

## Main Features

- View 10 CIT-U campus events
- View event details
- Submit ratings from 1 to 5 stars
- Submit optional comments
- View real-time average ratings
- View anonymous student feedback
- Edit own feedback
- Delete own feedback
- Input validation
- Firebase database integration
- Anonymous authentication
- Firestore security rules
- Responsive web interface

## Campus Events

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

These are seeded events for evaluation purposes.
They are not an official upcoming event schedule.

## Technologies Used

- Flutter
- Dart
- Material Design 3
- Firebase Firestore
- Firebase Anonymous Authentication
- Firebase Hosting
- GitHub
- Visual Studio Code

## User Role

Student

Students can view events, submit evaluations, view
average ratings, and manage their own feedback.

No manual registration or login is required.

## Database

Firebase Firestore is used to store student feedback.

Collection: feedback

Fields:

- activityId
- rating
- comment
- submittedAt
- userId

The anonymous user ID is used to identify the owner
of each feedback record.

## Security

Firestore security rules restrict feedback creation
to authenticated users.

Users can only update or delete their own feedback.
Ratings must be between 1 and 5, and comments must
not exceed 300 characters.

## Installation

1. Clone the repository.
2. Open the project in Visual Studio Code.
3. Run flutter pub get.
4. Run flutter run -d chrome.

## Live Application

https://csit284-capstone-dacula.web.app

## GitHub Repository

https://github.com/kylamurakami/CSIT284-Capstone-Dacula

## Developer

Kyle Dacula

Cebu Institute of Technology - University

CSIT284 Capstone Project

## Developer

**Name:** Kyle Dacula

**Workstation Number:** 39

**University:** Cebu Institute of Technology - University

**Course:** CSIT284 Capstone Project

## Disclaimer

This application is a student capstone project and
is not an official CIT-U feedback platform.
