# AquaVital - Week-by-Week Development Roadmap

## Overview
**Total Duration**: 8 Weeks  
**Goal**: Build production-ready lab project from scratch  
**Deliverable**: Working Flutter app + documentation + tests

---

## Week 1: Requirement Analysis + Design

### Tasks
- [ ] Define project scope and objectives
- [ ] Research existing health tracking apps
- [ ] Create feature breakdown (Core, Smart, Optional)
- [ ] Design user flow and screen wireframes
- [ ] Choose tech stack (Flutter, Provider, SQLite, fl_chart)
- [ ] Design color palette and typography
- [ ] Create database schema

### Deliverables
- Feature specification document
- User flow diagram
- Screen wireframes (text or Figma)
- Database schema diagram
- Tech stack justification

### Files to Create
- `Roadmap.md` (this file)
- `DESIGN.md` (UI/UX specifications)

### Checkpoints
- ✅ Clear understanding of what to build
- ✅ All screens mapped with navigation flow
- ✅ Database schema finalized

### Common Mistakes
- ❌ Over-scoping (trying to build Fitbit competitor)
- ❌ Under-scoping (just a water counter with no intelligence)
- ❌ Skipping design and jumping straight to code

### Demo Milestone
Present project plan with feature breakdown and screen designs

---

## Week 2: Project Setup + Navigation + Models

### Tasks
- [ ] Initialize Flutter project
- [ ] Configure `pubspec.yaml` with dependencies
- [ ] Set up folder structure (core, models, services, providers, agents, screens, widgets)
- [ ] Create theme configuration (light/dark)
- [ ] Build all data models (User, WaterLog, HealthLog, Reminder, Goal, Streak, AIInsight, WeeklySummary)
- [ ] Write model serialization/deserialization
- [ ] Create splash screen
- [ ] Create onboarding screen

### Deliverables
- Working Flutter project
- All 8 models with tests
- Theme configuration
- Splash and onboarding screens

### Files to Create
```
pubspec.yaml
lib/core/theme.dart
lib/core/theme_colors.dart
lib/models/user_model.dart
lib/models/water_log_model.dart
lib/models/health_log_model.dart
lib/models/reminder_model.dart
lib/models/goal_model.dart
lib/models/streak_model.dart
lib/models/ai_insight_model.dart
lib/models/weekly_summary_model.dart
lib/screens/splash_screen.dart
lib/screens/onboarding_screen.dart
test/model_test.dart
```

### Checkpoints
- [x] `flutter pub get` runs successfully
- [x] All models pass unit tests
- [x] App launches with splash → onboarding flow

### Common Mistakes
- ❌ Forgetting to run `flutter pub get`
- [x] Not testing model serialization
- ❌ Hardcoding colors instead of using theme constants

### Demo Milestone
Show app launching with onboarding flow and theme configuration

---

## Week 3: Water Logging Module

### Tasks
- [ ] Create database helper with all CRUD operations
- [ ] Build water tracker screen
- [ ] Implement quick-add buttons (150ml, 250ml, 350ml, 500ml)
- [ ] Create custom amount input
- [ ] Build water log entry widget
- [ ] Build water progress card (ring + stats)
- [ ] Implement water log deletion (swipe to delete)
- [ ] Create AppProvider for state management
- [ ] Connect UI to database via Provider

### Deliverables
- Complete water logging flow
- Working database with CRUD
- State management integration

### Files to Create
```
lib/services/database_helper.dart
lib/providers/app_provider.dart
lib/screens/water_tracker_screen.dart
lib/widgets/water_progress_card.dart
lib/widgets/water_log_entry.dart
lib/widgets/quick_add_buttons.dart
```

### Checkpoints
- [x] Can add water with quick-add buttons
- [x] Custom amount entry works
- [x] Progress ring updates
- [x] Today's logs display correctly
- [x] Swipe to delete works
- [x] Data persists after app restart

### Common Mistakes
- ❌ Not awaiting database operations
- ❌ Forgetting to call `notifyListeners()` in Provider
- ❌ Not handling empty states
- ❌ Hardcoding user ID instead of getting from Provider

### Demo Milestone
Complete water logging demo: add, view, delete with progress tracking

---

## Week 4: Health Logging Module

### Tasks
- [ ] Build health log screen
- [ ] Implement sleep hours input
- [ ] Implement step counter input
- [ ] Implement exercise duration input
- [ ] Create mood selector (1-5 emoji scale)
- [ ] Add weight input (optional)
- [ ] Add notes field
- [ ] Implement save/update logic (check if today's log exists)
- [ ] Connect to AppProvider
- [ ] Implement streak tracking logic

### Deliverables
- Complete health logging flow
- Streak tracking working

### Files to Create
```
lib/screens/health_log_screen.dart
```

### Checkpoints
- [x] All health fields save correctly
- [x] Updating today's log works (not creating duplicate)
- [x] Streaks increment on consecutive days
- [x] Streaks reset if day missed

### Common Mistakes
- ❌ Creating duplicate health logs for same day
- ❌ Not handling nullable fields (user might only log mood)
- ❌ Streak logic off-by-one errors

### Demo Milestone
Health logging flow with streak tracking

---

## Week 5: Dashboard + Charts

### Tasks
- [ ] Create home screen with bottom navigation
- [ ] Build analytics screen
- [ ] Implement weekly water intake chart (LineChart)
- [ ] Implement sleep trend chart
- [ ] Implement mood & exercise chart
- [ ] Build streaks summary grid
- [ ] Fetch and aggregate data from database
- [ ] Handle empty chart states

### Deliverables
- Working analytics dashboard
- Interactive charts

### Files to Create
```
lib/screens/home_screen.dart
lib/screens/analytics_screen.dart
```

### Checkpoints
- [x] Bottom navigation switches screens
- [x] Weekly chart displays correctly
- [x] Charts handle empty data gracefully
- [x] Streak cards show current + best streaks

### Common Mistakes
- ❌ Not grouping data by date for charts
- ❌ Chart Y-axis not scaling with data
- ❌ Not handling null values in health data

### Demo Milestone
Analytics dashboard with working charts

---

## Week 6: Reminder Engine

### Tasks
- [ ] Set up flutter_local_notifications
- [ ] Create notification service
- [ ] Request notification permissions
- [ ] Build reminder creation UI
- [ ] Implement time picker for reminders
- [ ] Schedule notifications with zoned scheduling
- [ ] Create reminder management screen (view, toggle, delete)
- [ ] Create default reminders on user creation
- [ ] Test notifications on device

### Deliverables
- Working notification system
- Reminder scheduling and management

### Files to Create
```
lib/services/notification_service.dart
lib/screens/reminder_planner_screen.dart (or integrate into settings)
```

### Checkpoints
- [x] Permission requested and granted
- [x] Notification fires at scheduled time
- [x] Can toggle reminders on/off
- [x] Can delete reminders
- [x] Default reminders created on signup

### Common Mistakes
- ❌ Not requesting notification permission
- ❌ Wrong timezone configuration
- ❌ Notifications not firing in background
- ❌ Not canceling old notifications before rescheduling

### Demo Milestone
Scheduled notifications firing at correct times

---

## Week 7: Agentic AI Insights

### Tasks
- [ ] Implement Hydration Agent
- [ ] Implement Wellness Agent
- [ ] Implement Reminder Agent
- [ ] Implement Insight Agent
- [ ] Implement Goal Agent
- [ ] Create Agent Orchestrator
- [ ] Wire agents to AppProvider (run on log save)
- [ ] Build insights screen to display AI suggestions
- [ ] Test insight generation with various scenarios
- [ ] Tune confidence scores and decision rules

### Deliverables
- All 5 AI agents working
- Agent orchestrator coordinating insights
- Insights screen displaying suggestions

### Files to Create
```
lib/agents/hydration_agent.dart
lib/agents/wellness_agent.dart
lib/agents/reminder_agent.dart
lib/agents/insight_agent.dart
lib/agents/goal_agent.dart
lib/agents/agent_orchestrator.dart
lib/screens/insights_screen.dart
```

### Checkpoints
- [x] Hydration agent detects low afternoon intake
- [x] Wellness agent praises consistency
- [x] Insight agent generates daily insights
- [x] Orchestrator deduplicates and prioritizes
- [x] Insights display in UI
- [x] No contradictory advice

### Common Mistakes
- ❌ Agents making medical claims
- ❌ Not handling empty data (agents crash on no logs)
- ❌ Generating too many insights (spam)
- ❌ Not saving insights to database

### Demo Milestone
AI insights appearing based on user behavior patterns

---

## Week 8: Testing + Polish + Report

### Tasks
- [ ] Write unit tests for all models
- [ ] Write widget tests for key screens
- [ ] Manual testing checklist
- [ ] Fix all bugs found in testing
- [ ] Polish UI (spacing, animations, edge cases)
- [ ] Add error handling and loading states
- [ ] Write comprehensive README
- [ ] Write synopsis/report document
- [ ] Prepare viva questions and answers
- [ ] Create demo video or screenshots for PPT
- [ ] Final code review

### Deliverables
- Test suite passing
- Bug-free application
- Complete documentation
- Viva preparation guide

### Files to Create
```
test/model_test.dart
test/widget_test.dart (optional)
README.md
SYNOPSIS.md
VIVA_PREP.md
```

### Checkpoints
- [x] All tests pass (`flutter test`)
- [x] No console errors or warnings
- [x] App works after fresh install
- [x] Dark mode works throughout
- [x] All navigation flows smooth
- [x] Documentation complete and polished

### Common Mistakes
- ❌ Not testing on physical device
- ❌ Submitting with known bugs
- ❌ Incomplete documentation
- ❌ Not practicing viva answers

### Demo Milestone
Final app demo + presentation + documentation submission

---

## Post-Submission (Optional Enhancements)

### Week 9-10
- [ ] Add weekly summary generation
- [ ] Export data to CSV
- [ ] Achievement badges system
- [ ] Voice logging
- [ ] Weather-based hydration suggestions

### Week 11-12
- [ ] Firebase cloud sync
- [ ] User authentication
- [ ] Wearable integration mock
- [ ] Multi-language support
- [ ] Advanced ML recommendations

---

## Checkpoint Summary

| Week | Milestone | Status Criteria |
|------|-----------|-----------------|
| 1 | Plan & Design | Feature spec, wireframes, schema done |
| 2 | Foundation | Project runs, models tested, onboarding works |
| 3 | Water Module | Full logging flow working with provider |
| 4 | Health Module | Health logs + streaks tracking |
| 5 | Analytics | Charts displaying, bottom nav working |
| 6 | Reminders | Notifications firing on schedule |
| 7 | AI Agents | Insights generating based on patterns |
| 8 | Polish | Tests pass, docs complete, demo ready |

---

## Time Allocation Guide

| Activity | Hours/Week | Total Hours |
|----------|-----------|-------------|
| Coding | 10-15 | 80-120 |
| Testing | 3-5 | 24-40 |
| Documentation | 2-3 | 16-24 |
| Research/Design | 2-3 | 16-24 |
| **Total** | **17-26** | **136-208** |

---

## Risk Mitigation

| Risk | Mitigation |
|------|-----------|
| Flutter setup issues | Start Week 2 early, have fallback emulator |
| Database complexity | Keep schema simple, add features incrementally |
| AI agents too complex | Start with rule-based if-else, add sophistication later |
| Not enough time | Prioritize core features, cut optional features |
| Testing overhead | Write tests alongside code, not after |

---

**Stick to the roadmap, test frequently, and don't skip documentation!**
