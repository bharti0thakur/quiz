# Quiz Master App

## 📱 Overview

Quiz Master is an interactive educational mobile application developed using **Flutter** and **Dart**. The app allows users to test their knowledge through quizzes from different subjects. Users can create accounts, log in securely, select a subject, answer multiple-choice questions, and view detailed results with correct answers at the end of each quiz.

The application uses **Firebase** for user authentication and cloud database management, ensuring a secure and scalable experience.

---

## ✨ Features

### 🚀 User Authentication
- User Registration
- Login & Logout
- Firebase Authentication
- Password Recovery
- Secure User Sessions

### 🎬 Splash Screen
- Attractive app launch screen
- Automatic navigation based on login status

### 📚 Subject Dashboard
Users can choose quizzes from multiple subjects:

- Mathematics
- Science
- Computer Science
- English
- General Knowledge
- History
- Geography

### ❓ Quiz Section
- Multiple Choice Questions (MCQs)
- Single Correct Answer
- Dynamic Question Loading
- Question Navigation
- Score Calculation

### 📊 Result Screen
- Total Questions Attempted
- Correct Answers Count
- Wrong Answers Count
- Percentage Score
- Detailed Answer Review
- Correct Answers Display

### 👤 User Profile
- View account information
- Track quiz attempts
- Performance overview

### 🔥 Firebase Integration
- Store quiz questions
- Save user scores
- Manage user accounts
- Cloud-based data storage

---

## 📱 Application Screens

- Splash Screen
- Login Screen
- Sign Up Screen
- Dashboard Screen
- Subject Selection Screen
- Quiz Question Screen
- Result Screen
- Correct Answers Review Screen
- Profile Screen

---

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| Flutter | Cross-Platform Development |
| Dart | Programming Language |
| Firebase Authentication | User Login & Registration |
| Cloud Firestore | Quiz Data Storage |
| Firebase Storage | Media Storage |
| Provider / GetX | State Management |
| Material Design | User Interface |

---

## 🏗️ Project Structure

```text
lib/
│
├── models/
│   ├── user_model.dart
│   ├── question_model.dart
│   └── result_model.dart
│
├── screens/
│   ├── splash/
│   ├── login/
│   ├── signup/
│   ├── dashboard/
│   ├── quiz/
│   ├── result/
│   └── profile/
│
├── services/
│   ├── auth_service.dart
│   └── firestore_service.dart
│
├── widgets/
├── utils/
└── main.dart
```

---

## 🔥 Firebase Services Used

### Firebase Authentication
- User Registration
- Login & Logout
- Session Management

### Cloud Firestore
- Quiz Questions
- Subject Categories
- User Scores
- Result History

### Firebase Storage
- Subject Images
- Quiz Assets

---

## 📂 Database Collections

### Users

```json
{
  "uid": "",
  "name": "",
  "email": "",
  "createdAt": ""
}
```

### Subjects

```json
{
  "subjectId": "",
  "subjectName": ""
}
```

### Questions

```json
{
  "questionId": "",
  "subject": "",
  "question": "",
  "options": [
    "Option A",
    "Option B",
    "Option C",
    "Option D"
  ],
  "correctAnswer": "Option A"
}
```

### Results

```json
{
  "userId": "",
  "subject": "",
  "score": "",
  "percentage": "",
  "date": ""
}
```

---

## 🚀 Installation

### Clone Repository

```bash
git clone https://github.com/your-username/quiz-master-app.git
```

### Navigate to Project

```bash
cd quiz-master-app
```

### Install Dependencies

```bash
flutter pub get
```

### Configure Firebase

1. Create a Firebase project.
2. Add Android application.
3. Download `google-services.json`.
4. Place it in:

```text
android/app/
```

### Run Application

```bash
flutter run
```

---

## 📸 Core Functionalities

✔ User Authentication

✔ Subject-Based Quizzes

✔ Multiple Choice Questions

✔ Automatic Score Calculation

✔ Result Analysis

✔ Correct Answer Review

✔ Firebase Database Integration

✔ User Performance Tracking

✔ Responsive UI

✔ Real-Time Data Management

---

## 🎯 Future Enhancements

- Timer-Based Quizzes
- Leaderboard System
- Daily Challenges
- Difficulty Levels
- Certificate Generation
- Offline Quiz Support
- Dark Mode
- Multiplayer Quiz Battles
- Push Notifications
- AI-Based Question Generation

---

## 👩‍💻 Developer

**Bharti**

Flutter Developer

### Skills
- Flutter
- Dart
- Firebase
- REST APIs
- Git & GitHub
- Android Development
- UI/UX Design

---


This project is developed for educational and portfolio purposes.

© 2026 Bharti Thakur. All Rights Reserved.
