# # CitySense AI: Smart Citizen Complaint & Proactive Management System

A comprehensive Flutter application that revolutionizes municipal complaint handling by leveraging AI to move beyond reactive issue reporting, enabling intelligent triage, proactive maintenance, and transparent citizen engagement.

## 🚀 Features

### Core Features
- **Smart Routing & Triage**: AI-powered complaint categorization and routing
- **Predictive Insights**: Priority scoring based on urgency and impact
- **AI Vision Analysis**: Image analysis for problem classification and severity
- **Multi-User Support**: Citizen, Staff, and Admin roles
- **Real-time Updates**: Live status tracking and notifications
- **Interactive Maps**: Location-based complaint reporting and visualization

### User Roles

#### Citizens
- Report complaints with photos and location
- Track complaint status in real-time
- View community complaints on interactive map
- Provide feedback and verification
- Gamification elements (coming soon)

#### Staff
- Dashboard with prioritized complaint list
- Complaint assignment and status updates
- Analytics and reporting tools
- Real-time notifications

#### Administrators
- System-wide analytics and insights
- User and department management
- AI configuration and monitoring
- Advanced reporting capabilities

## 🛠 Tech Stack

### Frontend
- **Flutter**: Cross-platform mobile and web development
- **Provider**: State management
- **Go Router**: Navigation and routing
- **Flutter Map**: Interactive maps
- **Material Design 3**: Modern UI components

### Backend
- **Supabase**: Backend-as-a-Service
  - PostgreSQL database
  - Authentication
  - Real-time subscriptions
  - File storage
  - Edge Functions for AI integration

### AI Integration
- **Natural Language Processing**: Text classification and entity extraction
- **Computer Vision**: Image analysis for problem detection
- **Predictive Analytics**: Priority scoring and routing
- **Duplicate Detection**: Smart complaint deduplication

## 🔧 Setup Instructions

### Prerequisites
- Flutter SDK (>=3.8.1)
- Dart SDK
- Android Studio / VS Code
- Git

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Supabase Setup

⚠️ **IMPORTANT**: Before running the app, you need to set up Supabase:

1. Create a Supabase project at [supabase.com](https://supabase.com)
2. Update `lib/core/constants.dart` with your credentials:
```dart
static const String supabaseUrl = 'YOUR_ACTUAL_SUPABASE_URL';
static const String supabaseAnonKey = 'YOUR_ACTUAL_SUPABASE_ANON_KEY';
```

### 3. Run the Application
```bash
flutter run
```

## 📱 Current Implementation Status

✅ **Completed Features:**
- Complete UI/UX design with Material Design 3
- Authentication system (login/signup/logout)
- Multi-role dashboard (Citizen/Staff/Admin)
- Complaint reporting with image upload
- Interactive map integration
- State management with Provider
- Routing with Go Router
- AI service integration structure
- Responsive design

🚧 **In Progress:**
- Full Supabase database schema
- AI Edge Functions implementation
- Real-time updates
- Advanced analytics

## 🎯 Quick Start (Demo Mode)

To test the app without full Supabase setup:

1. The app includes fallback implementations for AI features
2. Update the Supabase credentials in `constants.dart`
3. Run `flutter run` to see the UI and basic functionality

## 🏗 Architecture

```
lib/
├── core/           # App configuration and constants
├── features/       # Feature-based modules
│   ├── auth/       # Authentication screens
│   ├── dashboard/  # Role-based dashboards  
│   ├── complaints/ # Complaint management
│   └── profile/    # User profile management
├── models/         # Data models
├── providers/      # State management
├── services/       # External services (Supabase, AI, Location)
└── utils/          # Utility functions
```

## 🤝 Contributing

This is a demonstration project showcasing modern Flutter development with AI integration. Feel free to explore the code and adapt it for your own municipal management needs.

---

**Built with ❤️ for better cities and citizen engagement**

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
