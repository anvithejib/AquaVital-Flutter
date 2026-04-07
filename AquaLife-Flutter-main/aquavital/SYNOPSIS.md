# AquaVital - Water and Health Tracker
## Lab Project Synopsis & Report

---

## Abstract

AquaVital is a cross-platform mobile application designed to help users track their daily water intake and monitor basic health habits such as sleep, exercise, mood, and weight. Built as a student lab project using Flutter, the app combines offline-first local storage with a lightweight agentic AI system that provides contextual wellness suggestions based on user behavior patterns. The application features a modern, calming UI with interactive charts, smart reminders, and personalized insights—all without requiring an internet connection or making medical diagnosis claims.

---

## 1. Project Overview

### 1.1 Problem Statement
Many individuals struggle to maintain proper hydration and track their daily wellness habits consistently. Existing health apps are often either too simplistic (lacking intelligence) or too complex (enterprise-level with medical claims). There is a need for a simple, student-project-friendly wellness tracker that combines logging, analytics, and contextual AI suggestions in a single platform.

### 1.2 Solution
AquaVital addresses this gap by providing:
- An intuitive water intake logger with quick-add functionality
- A comprehensive health log for sleep, exercise, mood, and weight
- Interactive analytics dashboards with weekly trends
- A rule-based AI agent system that generates personalized wellness suggestions
- Smart reminders that adapt to user behavior patterns

### 1.3 Target Users
- Students seeking to build healthy hydration habits
- Office workers who forget to drink water during busy days
- Fitness beginners tracking exercise and hydration correlation
- Anyone interested in monitoring basic wellness metrics

---

## 2. Objectives

The primary objectives of AquaVital are:

1. **Hydration Tracking**: Enable users to log daily water intake with customizable goals
2. **Habit Monitoring**: Track sleep hours, step count, exercise duration, mood scores, and weight
3. **Progress Visualization**: Display daily and weekly progress through interactive charts and progress rings
4. **Smart Reminders**: Schedule context-aware notifications that adapt to user response patterns
5. **AI Wellness Guidance**: Generate personalized, non-medical suggestions based on observed patterns
6. **Offline-First Design**: Store all data locally for privacy, speed, and reliability

---

## 3. Key Features

### 3.1 Core Features

| Feature | Description | User Benefit |
|---------|-------------|--------------|
| Water Intake Logger | Quick-add buttons (150ml, 250ml, 350ml, 500ml) + custom amount entry | Easy, fast logging with one tap |
| Daily Goal Setting | Adjustable water intake goal (1000ml - 4000ml) with slider | Personalized targets |
| Health Log | Track sleep, steps, exercise, mood (1-5 scale), weight, and notes | Comprehensive wellness monitoring |
| Progress Dashboard | Visual progress ring showing consumed/remaining/goal | Instant goal progress awareness |
| Analytics Charts | Line charts for weekly water intake, sleep trends, mood & exercise | Pattern recognition over time |
| Reminder System | Time-based push notifications for hydration and wellness checks | Consistent habit building |

### 3.2 Smart Features (AI Agents)

| Agent | Mission | Example Output |
|-------|---------|----------------|
| Hydration Agent | Analyze drinking behavior and suggest better timing | "You usually drink less water in the afternoon. Should I remind you at 3 PM?" |
| Wellness Agent | Observe sleep, mood, exercise patterns | "Your sleep was low for 3 days. Suggest a lighter goal for today." |
| Reminder Agent | Optimize notification timing based on response history | Dynamic scheduling to avoid notification fatigue |
| Insight Agent | Convert raw data into readable wellness summaries | "You've logged water 6/7 days this week. Average: 1.8L/day" |
| Goal Agent | Adapt goals gradually based on consistency | "You hit your goal 7 days straight. Try 2250ml?" |

### 3.3 Additional Features

- **Dark Mode**: Full light/dark theme support with aqua-mint palette
- **Streak Tracking**: Track consecutive days for water, sleep, exercise, and mood
- **Weekly Summaries**: Auto-generated wellness reports with averages and achievements
- **Offline-First**: All data stored locally using SQLite—no internet required
- **Guest Mode**: Quick start without account creation

---

## 4. Technical Stack

| Category | Technology | Version | Purpose |
|----------|-----------|---------|---------|
| Framework | Flutter | 3.0+ | Cross-platform UI development |
| Language | Dart | 3.0+ | Application logic |
| State Management | Provider | 6.1+ | Reactive state management |
| Database | SQLite (sqflite) | 2.3+ | Local data persistence |
| Charts | fl_chart | 0.65+ | Interactive data visualization |
| Notifications | flutter_local_notifications | 16.3+ | Push notification scheduling |
| Date/Time | intl | 0.18+ | Date formatting |
| Storage | shared_preferences | 2.2+ | Simple key-value storage |
| Utilities | uuid, path, path_provider | Latest | ID generation, file paths |

### Why This Stack?

- **Flutter**: Single codebase for Android and iOS, hot reload for fast development, rich widget library
- **Provider**: Beginner-friendly state management, widely documented, sufficient for this scale
- **SQLite**: Reliable offline storage, complex queries for analytics, no server costs
- **fl_chart**: Beautiful, customizable charts with minimal code
- **Local Notifications**: No backend server needed, works offline, battery-efficient

---

## 5. UI/UX Design

### 5.1 Design Philosophy
The app follows a "simple + calm + motivating + data-driven" design philosophy. Every screen is designed to feel approachable and non-intimidating, encouraging consistent daily use.

### 5.2 Color Palette

**Light Mode:**
- Primary: Aqua Blue (#00B4D8)
- Secondary: Mint Green (#95D5B2)
- Background: Soft White (#F8F9FA)
- Surface: White (#FFFFFF)
- Text Primary: Dark Navy (#2B2D42)
- Text Secondary: Grey Blue (#8D99AE)

**Dark Mode:**
- Background: Deep Navy (#1A1A2E)
- Surface: Dark Blue (#16213E)
- Card: Navy (#0F3460)
- Primary: Light Aqua (#48CAE4)
- Text Primary: Off White (#EDF2F4)

### 5.3 Typography
- **Font Family**: Poppins (modern, clean, highly readable)
- **Headings**: SemiBold (600), 20-28px
- **Body**: Regular (400), 14-16px
- **Captions**: Regular (400), 12px

### 5.4 Screen Flow

```
Splash Screen (2s animation)
    ↓
Onboarding (3 pages + guest/registered choice)
    ↓
Home Screen (Bottom Navigation)
    ├── Water Tracker (quick add + custom amount + today's logs)
    ├── Health Log (sleep, steps, exercise, mood, weight, notes)
    ├── Analytics (weekly charts + streak summary)
    ├── Insights (AI-generated wellness suggestions)
    └── Settings (profile, goal adjustment, dark mode, data management)
```

### 5.5 Accessibility
- Minimum touch target size: 48x48
- Color contrast ratio: WCAG AA compliant
- Text scaling: Supports system font size settings
- Icon + text labels for all actions

---

## 6. System Architecture

### 6.1 Architecture Pattern
The app follows a **layered architecture** with clear separation of concerns:

```
┌─────────────────────────────────────────┐
│         Presentation Layer              │
│    (Screens, Widgets, UI Components)    │
└─────────────────┬───────────────────────┘
                  │
┌─────────────────▼───────────────────────┐
│       State Management Layer            │
│         (AppProvider)                   │
└─────────────────┬───────────────────────┘
                  │
┌─────────────────▼───────────────────────┐
│          Service Layer                  │
│  (Database, Notifications, Agents)      │
└─────────────────┬───────────────────────┘
                  │
┌─────────────────▼───────────────────────┐
│          Storage Layer                  │
│      (SQLite, SharedPreferences)        │
└─────────────────────────────────────────┘
```

### 6.2 Data Flow

```
User Action (UI)
    ↓
AppProvider (State Management)
    ↓
Service Layer (Business Logic)
    ↓
Database Helper (CRUD Operations)
    ↓
SQLite (Local Storage)
    ↓
Agent Orchestrator (Daily Analysis)
    ↓
AI Insights Generated
    ↓
UI Updates (Reactive via Provider)
```

### 6.3 Offline-First Strategy
- All data operations use local SQLite
- No API calls or internet dependency
- Instant load times (< 100ms for most queries)
- Data privacy: no cloud sync (unless added in future)
- Indexes on frequently queried fields (user_id, date)

---

## 7. Agentic AI Workflow

### 7.1 Agent Architecture

AquaVital implements a **multi-agent system** where each agent has a specific mission:

```
┌──────────────────────────────────────┐
│      Agent Orchestrator              │
│  (Coordinates all agents, prevents   │
│   conflicts, prioritizes insights)   │
└──────┬──────┬──────┬──────┬─────────┘
       │      │      │      │
┌──────▼──┐ ┌─▼────┐┌▼─────┐┌▼───────┐
│Hydration│ │Well- ││Reminder││Insight │
│  Agent  │ │ness  ││ Agent  ││ Agent  │
└─────────┘ └──────┘└────────┘└────────┘
                    │
              ┌─────▼─────┐
              │   Goal     │
              │   Agent    │
              └───────────┘
```

### 7.2 How Each Agent Works

#### Hydration Agent
- **Trigger**: User logs water or opens water tracker
- **Context**: Today's logs, daily goal, current hour, recent exercise
- **Decision Rules**:
  - If no logs by 10 AM → "Start your hydration day"
  - If afternoon intake < 20% of goal → "Afternoon hydration alert"
  - If 6 PM and progress < 60% → "Behind your goal"
  - If progress >= 100% → "Goal achieved celebration"
- **Output**: Insight card with title, message, confidence %
- **Fallback**: Generic encouragement if no patterns detected

#### Wellness Agent
- **Trigger**: Health log saved or daily analysis run
- **Context**: Last 7 days of sleep, mood, exercise logs
- **Decision Rules**:
  - If low sleep (< 6 hrs) for 3+ days → "Sleep pattern alert"
  - If average mood <= 2 for 3 days → "Wellness check-in"
  - If exercise logged today → "Great exercise day, hydrate more!"
  - If 6/7 days tracked → "Consistency champion" praise
- **Output**: Suggestion card with actionable advice
- **Wellness Score**: Composite score (0-100) based on sleep, mood, exercise, water

#### Reminder Agent
- **Trigger**: Reminder created/updated or effectiveness analysis
- **Context**: User response history, time of day, reminder count
- **Decision Rules**:
  - If response rate < 30% → "Too many reminders?" suggestion
  - If active reminders > 5 → "Reminder overload" warning
  - If time between 10 PM - 7 AM → "Silent mode"
- **Output**: Optimized reminder schedule, priority level (1-10)

#### Insight Agent
- **Trigger**: Daily analysis or weekly summary generation
- **Context**: All logs, streaks, goals
- **Decision Rules** (priority order):
  1. Streak milestone (every 7 days) → Celebration
  2. Water progress 80-100% → "Almost there"
  3. Exercise + low hydration → "Post-workout hydration"
  4. High mood score → "Positive vibes"
  5. Default → "Daily check-in" encouragement
- **Output**: Readable insight card with emoji, title, message

#### Goal Agent
- **Trigger**: Streak update or weekly review
- **Context**: Current goal, streak length, missed days, recent performance
- **Decision Rules**:
  - If streak >= 7 days and achieving goal → Suggest 5-10% increase
  - If missed days >= 3 → Suggest easier target
  - If new user → Beginner-friendly goal
- **Output**: Goal adjustment suggestion

### 7.3 Agent Orchestrator
The orchestrator prevents conflicting advice by:
1. Running all agents in sequence
2. Collecting all generated insights
3. Sorting by confidence score (highest first)
4. Deduplicating by insight type (max 1 per type)
5. Returning top 3 insights to display

### 7.4 Safety Measures
- **No medical claims**: All outputs labeled as "suggestions" or "patterns"
- **Explainable logic**: Rule-based decisions, not black-box ML
- **Confidence scores**: Transparency in certainty level
- **User control**: Can ignore/disable any suggestion

---

## 8. Database Design

### 8.1 Entity Relationship

```
users (1) ──┬── (N) water_logs
            ├── (N) health_logs
            ├── (N) reminders
            ├── (N) goals
            ├── (N) streaks
            ├── (N) ai_insights
            └── (N) weekly_summaries
```

All tables have foreign key constraints with ON DELETE CASCADE.

### 8.2 Key Tables

**users**
| Field | Type | Description |
|-------|------|-------------|
| id | INTEGER PK | Auto-increment ID |
| name | TEXT | User's name |
| email | TEXT | Optional email |
| dailyWaterGoal | INTEGER | Goal in ml (default 2000) |
| isGuest | INTEGER | Guest flag (0/1) |
| createdAt | TEXT | ISO 8601 timestamp |

**water_logs**
| Field | Type | Description |
|-------|------|-------------|
| id | INTEGER PK | Auto-increment ID |
| userId | INTEGER FK | Reference to users |
| amountMl | INTEGER | Water amount |
| timestamp | TEXT | ISO 8601 timestamp |
| note | TEXT | Optional note |

**health_logs**
| Field | Type | Description |
|-------|------|-------------|
| id | INTEGER PK | Auto-increment ID |
| userId | INTEGER FK | Reference to users |
| date | TEXT | ISO 8601 date |
| sleepHours | REAL | Hours of sleep (nullable) |
| steps | INTEGER | Step count (nullable) |
| exerciseMinutes | INTEGER | Exercise duration (nullable) |
| moodScore | INTEGER | Mood 1-5 (nullable) |
| weight | REAL | Weight in kg (nullable) |
| notes | TEXT | Optional notes |

### 8.3 Data Retention Strategy
- No automatic deletion (user owns their data)
- Manual clear option in settings
- Indexes on (userId, timestamp/date) for fast queries
- Weekly summaries aggregate old data for trends

### 8.4 CRUD Mapping
| Operation | Method | Example |
|-----------|--------|---------|
| Create | `insertWaterLog()` | Adds new water log |
| Read | `getWaterLogsByDate()` | Fetches today's logs |
| Update | `updateUser()` | Modifies user profile |
| Delete | `deleteWaterLog()` | Removes specific log |

---

## 9. Expected Outcome

### 9.1 Functional Deliverables
- ✅ Working cross-platform app (Android + iOS)
- ✅ Complete water intake logging flow
- ✅ Health habit tracking (sleep, exercise, mood, weight)
- ✅ Interactive analytics dashboard with charts
- ✅ Smart reminder notifications
- ✅ AI-generated wellness insights
- ✅ Offline-first data persistence
- ✅ Dark mode support
- ✅ Modern, polished UI

### 9.2 Learning Deliveracies
- Cross-platform mobile development with Flutter
- State management with Provider pattern
- Local database design and SQL queries
- Push notification scheduling
- Rule-based AI agent architecture
- Data visualization with charts
- Clean code architecture
- Unit and widget testing

### 9.3 Evaluation Criteria Met
- **Requirement Analysis**: Clear problem statement and objectives
- **Design**: Modern UI/UX with accessibility considerations
- **Implementation**: Complete, working application
- **Testing**: Unit tests for models, manual test checklist
- **Documentation**: Comprehensive report, README, viva prep
- **Innovation**: Agentic AI system for wellness suggestions

---

## 10. Future Enhancements

### Immediate Future (1-2 months)
- Cloud sync with Firebase Firestore
- Export data to CSV/PDF
- Custom reminder sounds
- Achievement badges system
- Voice logging with speech-to-text

### Academic Extension (3-6 months)
- Wearable device integration (Fitbit, Apple Health APIs)
- Weather-based hydration suggestions (OpenWeather API)
- Social accountability features (friend challenges)
- OCR from water bottle labels (ML Kit)
- Multi-language support (i18n)

### Industry-Grade Upgrade (6+ months)
- ML-based predictive analytics (TensorFlow Lite)
- Doctor dashboard for patient monitoring
- AI chatbot for wellness Q&A (LLM integration)
- Advanced recommendation engine
- Enterprise admin panel
- HIPAA compliance for medical use

---

## 11. Conclusion

AquaVital successfully demonstrates how a student lab project can combine practical mobile development, database design, and lightweight AI logic to create a meaningful wellness tracking application. The app provides real value to users trying to build healthier hydration habits while remaining technically achievable within a semester timeline.

The agentic AI system showcases how rule-based intelligence can generate personalized insights without requiring complex machine learning models or cloud infrastructure. By keeping the design offline-first, privacy-respecting, and medically non-diagnostic, AquaVital maintains a responsible, student-project-appropriate scope.

This project serves as an excellent foundation for learning modern app development practices and can be extended incrementally for advanced coursework or portfolio development.

---

## Appendix A: Installation Instructions

```bash
# Navigate to project directory
cd aquavital

# Install dependencies
flutter pub get

# Run on connected device or emulator
flutter run

# Build APK for submission
flutter build apk --release

# Build for specific platform
flutter build ios --release
flutter build appbundle --release
```

## Appendix B: Testing Checklist

- [ ] Add water intake (quick add + custom amount)
- [ ] Edit and delete water logs
- [ ] Save health log with all fields
- [ ] Reminder scheduling and notification
- [ ] Weekly chart rendering
- [ ] AI insight generation
- [ ] Offline persistence (airplane mode test)
- [ ] Invalid input handling (negative numbers, empty fields)
- [ ] Dark mode toggle
- [ ] Goal adjustment slider

## Appendix C: Project Metrics

- **Total Files**: 25+
- **Lines of Code**: ~5000+
- **Models**: 8
- **Screens**: 8
- **AI Agents**: 5 + Orchestrator
- **Database Tables**: 8
- **Test Cases**: 15+

---

**Document Version**: 1.0  
**Last Updated**: April 2026  
**Project Status**: Complete
