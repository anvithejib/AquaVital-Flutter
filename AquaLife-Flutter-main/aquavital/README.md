# AquaVital - Water and Health Tracker

[![Lab Project](https://img.shields.io/badge/Lab-Project-blue)]()
[![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B)]()
[![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2)]()

> **A cross-platform wellness tracker that combines hydration logging, habit monitoring, analytics, and contextual AI suggestions.**

---

## 📱 Overview

AquaVital is a student lab project that provides a unified platform for:
1. **Hydration Tracking** - Log daily water intake with smart goal suggestions
2. **Health Habit Monitoring** - Track sleep, exercise, mood, and weight
3. **Progress Visualization** - View daily/weekly progress through interactive charts
4. **Contextual Reminders** - Receive smart notifications based on behavior patterns
5. **AI Wellness Guidance** - Get personalized suggestions from 4 specialized AI agents

---

## ✨ Features

### Core Features
- 💧 **Water Intake Logger** - Quick-add buttons (150ml, 250ml, 350ml, 500ml) + custom amount
- 🎯 **Adaptive Daily Goals** - Adjust water goals based on your patterns
- 📊 **Progress Dashboard** - Visual progress ring with consumed/remaining/goal stats
- 📈 **Analytics Charts** - Weekly water intake, sleep trends, mood & exercise charts
- 🔔 **Smart Reminders** - Time-based notifications for hydration and wellness checks

### Smart Features (AI Agents)
- 🤖 **Hydration Agent** - Analyzes drinking behavior, suggests better timing
- 💚 **Wellness Agent** - Observes sleep, mood, exercise patterns
- ⏰ **Reminder Agent** - Optimizes notification timing based on response history
- 💡 **Insight Agent** - Converts raw data into readable wellness insights
- 🎯 **Goal Agent** - Gradually adapts goals based on consistency

### Additional Features
- 🌙 **Dark Mode** - Full light/dark theme support
- 🔥 **Streak Tracking** - Track consecutive days for each habit
- 📋 **Weekly Summaries** - Auto-generated wellness reports
- 💾 **Offline-First** - All data stored locally with SQLite
- 🎨 **Modern UI** - Clean, calming health-oriented design

---

## 🏗️ Architecture

```
lib/
├── core/                    # Theme, constants, utilities
│   ├── theme.dart          # Light/dark theme configuration
│   └── theme_colors.dart   # Color palette constants
├── models/                  # Data models
│   ├── user_model.dart
│   ├── water_log_model.dart
│   ├── health_log_model.dart
│   ├── reminder_model.dart
│   ├── goal_model.dart
│   ├── streak_model.dart
│   ├── ai_insight_model.dart
│   └── weekly_summary_model.dart
├── services/                # Business logic services
│   ├── database_helper.dart    # SQLite CRUD operations
│   └── notification_service.dart  # Push notification management
├── providers/               # State management (Provider)
│   └── app_provider.dart   # Main app state manager
├── agents/                  # AI agent logic
│   ├── hydration_agent.dart
│   ├── wellness_agent.dart
│   ├── reminder_agent.dart
│   ├── insight_agent.dart
│   ├── goal_agent.dart
│   └── agent_orchestrator.dart
├── screens/                 # App screens
│   ├── splash_screen.dart
│   ├── onboarding_screen.dart
│   ├── home_screen.dart
│   ├── water_tracker_screen.dart
│   ├── health_log_screen.dart
│   ├── analytics_screen.dart
│   ├── insights_screen.dart
│   └── settings_screen.dart
├── widgets/                 # Reusable UI components
│   ├── water_progress_card.dart
│   ├── water_log_entry.dart
│   └── quick_add_buttons.dart
└── main.dart                # App entry point
```

---

## 🛠️ Tech Stack

| Category | Technology |
|----------|-----------|
| Framework | Flutter 3.0+ |
| Language | Dart 3.0+ |
| State Management | Provider |
| Local Database | SQLite (sqflite) |
| Charts | fl_chart |
| Notifications | flutter_local_notifications |
| Utilities | intl, shared_preferences, uuid |

---

## 📦 Installation

### Prerequisites
- Flutter SDK (3.0 or higher)
- Dart SDK (3.0 or higher)
- Android Studio / VS Code with Flutter extensions

### Setup Steps

```bash
# Clone the repository
cd aquavital

# Install dependencies
flutter pub get

# Run the app
flutter run

# Run on specific device
flutter run -d chrome  # Web
flutter run -d android # Android
flutter run -d ios     # iOS (macOS only)
```

---

## 🎨 Design Language

### Color Palette
- **Primary**: Aqua Blue (#00B4D8)
- **Secondary**: Mint Green (#95D5B2)
- **Background**: Soft White (#F8F9FA)
- **Text**: Dark Navy (#2B2D42)

### Typography
- **Font Family**: Poppins
- **Headings**: SemiBold (600)
- **Body**: Regular (400)

### Design Principles
- Calming and minimal
- Fresh and trustworthy
- Modern and accessible

---

## 🤖 AI Agent System

### How It Works

```
User Logs Data → Agent Orchestrator → Specialized Agents → Insights → UI Display
```

### Agent Responsibilities

| Agent | Mission | Example Output |
|-------|---------|----------------|
| **Hydration** | Analyze water intake patterns | "You usually drink less in the afternoon. Set a 3 PM reminder?" |
| **Wellness** | Observe sleep, mood, exercise | "Your sleep was low for 3 days. Try a lighter goal today." |
| **Reminder** | Optimize notification timing | Response rate analysis, quiet hour detection |
| **Insight** | Generate readable summaries | "7-day water streak! Average 2.1L/day this week." |
| **Goal** | Adapt goals gradually | "You've hit your goal 7 days straight. Try 2250ml?" |

**Important**: AI provides wellness suggestions, NOT medical advice. All insights are labeled as "suggestions" and "patterns observed."

---

## 🗄️ Database Schema

### Tables
- **users** - User profiles and preferences
- **water_logs** - Water intake entries
- **health_logs** - Sleep, exercise, mood, weight
- **reminders** - Notification schedules
- **goals** - Active wellness goals
- **streaks** - Habit consistency tracking
- **ai_insights** - Generated AI suggestions
- **weekly_summaries** - Auto-generated weekly reports

### Offline-First Strategy
- All data stored locally in SQLite
- No internet connection required
- Instant load times
- Privacy-first design

---

## 🧪 Testing

### Run Tests
```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/model_test.dart

# Run with coverage
flutter test --coverage
```

### Test Coverage
- ✅ Model serialization/deserialization
- ✅ Database CRUD operations
- ✅ Agent logic (hydration, wellness, reminders)
- ✅ UI widget rendering
- ✅ State management updates

---

## 📝 Project Structure for Lab Evaluation

### Synopsis Sections
1. Abstract
2. Introduction
3. Problem Statement
4. Objectives
5. Key Features
6. Technical Stack
7. System Architecture
8. AI Agent Workflow
9. Database Design
10. UI/UX Design
11. Expected Outcome
12. Future Enhancements
13. Conclusion

### Viva Preparation
See `VIVA_PREP.md` for 50+ questions and answers covering:
- Technical architecture
- Design decisions
- AI agent logic
- Database schema
- Flutter specifics

---

## 🎓 Learning Outcomes

This project demonstrates:
- ✅ Cross-platform mobile development (Flutter)
- ✅ State management with Provider
- ✅ Local database design (SQLite)
- ✅ Agentic AI system implementation
- ✅ Notification scheduling
- ✅ Data visualization with charts
- ✅ Clean architecture principles
- ✅ Test-driven development

---

## 🚀 Future Enhancements

### Immediate Future
- [ ] Cloud sync with Firebase
- [ ] Export data to CSV/PDF
- [ ] Custom reminder sounds
- [ ] Achievement badges

### Academic Extension
- [ ] Wearable device integration (Fitbit API)
- [ ] Voice logging with speech-to-text
- [ ] Weather-based hydration suggestions
- [ ] Social accountability features

### Industry-Grade Upgrade
- [ ] ML-based predictive analytics
- [ ] Doctor dashboard for patient monitoring
- [ ] Multi-language support
- [ ] OCR from water bottle labels
- [ ] AI chatbot for wellness Q&A

---

## 📄 License

This project is created for educational/lab purposes.

---

## 👨‍💻 Developer

**AquaVital** - Water and Health Tracker  
*Lab Project | Flutter | AI-Powered Wellness*

---

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- fl_chart for beautiful charts
- SQLite for reliable local storage
- Material Design for UI inspiration

---

**Built with 💧 and 💙**
