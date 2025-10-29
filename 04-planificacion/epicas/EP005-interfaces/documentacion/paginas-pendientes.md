# Pending Pages Specification

## Overview

This document provides detailed specifications for the 15 pending pages in EPIC-005. Each page includes wireframe descriptions, component requirements, user flows, and technical specifications.

**Status**: PENDING
**Total Pages**: 15
**Total Story Points**: 192 SP
**Estimated Duration**: 7 weeks

---

## Core Student Pages (5 pages - 67 SP)

### 1. ExercisePage (21 SP)

**Priority**: HIGH
**User Story**: US-005-10
**Route**: `/exercise/:exerciseId`

#### Page Description
Interactive exercise completion page with multiple question types, real-time feedback, hints, and rewards. The page supports various exercise formats including multiple choice, fill-in-the-blank, matching, and ordering questions.

#### Wireframe Layout

```
┌────────────────────────────────────────────────────┐
│ Header: Exercise Title | Timer: 15:00 | Progress 3/10 │
├────────────────────────────────────────────────────┤
│                                                    │
│  ┌──────────────────────────────────────────┐    │
│  │ Question 3 of 10                         │    │
│  │                                          │    │
│  │ What is the Maya word for "sun"?        │    │
│  │                                          │    │
│  │ ○ K'in                                  │    │
│  │ ○ K'an                                  │    │
│  │ ○ Yax                                   │    │
│  │ ○ Cacao                                 │    │
│  │                                          │    │
│  │ [💡 Hint (50 Cacao)]  [Skip Question]  │    │
│  └──────────────────────────────────────────┘    │
│                                                    │
│  [←  Previous]           [Check Answer →]         │
│                                                    │
│  ┌────────────────────────────────────────┐       │
│  │ Progress: ████████░░░░░░░░░░ 30%      │       │
│  │ Score: 2/3 correct (66%)               │       │
│  │ XP Earned: +15 XP                      │       │
│  │ Cacao Earned: +10 Cacao                │       │
│  └────────────────────────────────────────┘       │
└────────────────────────────────────────────────────┘
```

#### Components Required
- **QuestionCard**: Main question display container
- **MultipleChoiceInput**: Radio buttons for multiple choice
- **FillInBlankInput**: Text input for fill-in-blank
- **MatchingInput**: Drag-and-drop matching interface
- **OrderingInput**: Sortable list for ordering questions
- **Timer**: Countdown timer component
- **ProgressBar**: Visual progress indicator
- **HintButton**: Button to reveal hints (Cacao cost)
- **SkipButton**: Skip current question
- **NavigationButtons**: Previous/Next/Check Answer
- **FeedbackModal**: Correct/Incorrect feedback
- **RewardDisplay**: XP and Cacao earned
- **AchievementNotification**: Achievement unlock toast
- **ScoreCard**: Running score display

#### User Flow
1. User navigates to exercise from module or dashboard
2. Exercise loads with first question
3. User reads question and selects/inputs answer
4. User can:
   - Click "Hint" (costs Cacao, reveals clue)
   - Click "Skip" (no penalty, marks as skipped)
   - Click "Check Answer" (validates and gives feedback)
5. System validates answer:
   - Correct: Green feedback, +XP, +Cacao, optional achievement
   - Incorrect: Red feedback, shows correct answer, -0 XP
6. User proceeds to next question
7. After all questions, show summary screen
8. Summary displays:
   - Total score
   - Time taken
   - XP earned
   - Cacao earned
   - Achievements unlocked
   - "Return to Module" or "Try Again" buttons

#### Data Requirements
```typescript
interface Exercise {
  id: string;
  moduleId: string;
  title: string;
  description: string;
  timeLimit?: number;
  questions: Question[];
  passingScore: number;
  rewards: {
    xp: number;
    cacao: number;
  };
}

interface Question {
  id: string;
  type: 'multiple_choice' | 'fill_blank' | 'matching' | 'ordering';
  question: string;
  options?: string[];
  correctAnswer: string | string[];
  hint?: string;
  hintCost: number;
  explanation?: string;
  xpValue: number;
  cacaoValue: number;
}

interface ExerciseAttempt {
  exerciseId: string;
  userId: string;
  startTime: Date;
  endTime?: Date;
  answers: UserAnswer[];
  score: number;
  timeSpent: number;
  hintsUsed: number;
  completed: boolean;
}
```

#### API Endpoints
- `GET /api/exercises/:id` - Fetch exercise details
- `POST /api/exercises/:id/start` - Start exercise attempt
- `POST /api/exercises/:id/answer` - Submit answer
- `POST /api/exercises/:id/complete` - Complete exercise
- `POST /api/exercises/:id/hint` - Purchase hint

#### Accessibility Requirements
- Keyboard navigation for all question types
- Screen reader announcements for feedback
- Clear focus indicators
- Alt text for images in questions
- Time extension option for accessibility

#### Mobile Considerations
- Vertical stacking of UI elements
- Touch-friendly answer selection (min 44x44px)
- Bottom-fixed navigation buttons
- Swipe gestures for next/previous
- Responsive timer and progress bar

---

### 2. GamificationPage (21 SP)

**Priority**: HIGH
**User Story**: US-005-11
**Route**: `/gamification`

#### Page Description
Comprehensive gamification dashboard showing K'in rank progress, XP breakdown, streaks, quests, and upcoming rewards. Central hub for all gamification mechanics.

#### Wireframe Layout

```
┌────────────────────────────────────────────────────┐
│ Gamification Dashboard                            │
├────────────────────────────────────────────────────┤
│                                                    │
│  ┌────────────────┐  ┌─────────────────────────┐ │
│  │   K'IN RANK    │  │   XP PROGRESS           │ │
│  │   ☀️ Level 5   │  │   750 / 1000 XP         │ │
│  │   Chak         │  │   ████████░░░░ 75%      │ │
│  │   Student      │  │   250 XP to Level 6     │ │
│  └────────────────┘  └─────────────────────────┘ │
│                                                    │
│  ┌──────────────────────────────────────────────┐ │
│  │ XP BREAKDOWN                                 │ │
│  │                                              │ │
│  │ Lessons:    300 XP ████████░░ 40%           │ │
│  │ Exercises:  250 XP ██████░░░░ 33%           │ │
│  │ Quests:     150 XP ████░░░░░░ 20%           │ │
│  │ Social:     50 XP  ██░░░░░░░░ 7%            │ │
│  └──────────────────────────────────────────────┘ │
│                                                    │
│  ┌──────────────┐  ┌──────────────────────────┐  │
│  │ STREAK       │  │ DAILY QUESTS (2/5)       │  │
│  │ 🔥 7 days    │  │                          │  │
│  │ Longest: 12  │  │ ✓ Complete 1 lesson      │  │
│  │              │  │ ✓ Earn 50 XP             │  │
│  │ +2x XP Bonus │  │ ○ Practice 3 exercises   │  │
│  └──────────────┘  │ ○ Spend 100 Cacao        │  │
│                    │ ○ Help a classmate       │  │
│                    └──────────────────────────┘  │
│                                                    │
│  ┌────────────────────────────────────────────┐   │
│  │ NEXT RANK PREVIEW: Level 6 - Ah K'in      │   │
│  │                                            │   │
│  │ Unlocks:                                   │   │
│  │ • +10% XP Bonus                            │   │
│  │ • Exclusive shop items                     │   │
│  │ • Special achievement glyphs               │   │
│  └────────────────────────────────────────────┘   │
└────────────────────────────────────────────────────┘
```

#### Components Required
- **RankCard**: Current K'in rank display
- **XPProgressBar**: Progress to next rank
- **XPBreakdownChart**: Pie/bar chart of XP sources
- **StreakCounter**: Daily streak with flame icon
- **DailyQuestList**: List of daily quests with progress
- **WeeklyQuestList**: List of weekly quests
- **NextRankPreview**: Upcoming rank benefits
- **LeaderboardWidget**: Quick view of position
- **XPHistoryChart**: XP earned over time
- **BonusMultiplierDisplay**: Active bonuses
- **QuestProgressCard**: Individual quest progress
- **RewardPreview**: Upcoming rewards

#### User Flow
1. User navigates to gamification page
2. Page loads current rank, XP, and quest data
3. User views:
   - Current rank and progress to next level
   - XP breakdown by category
   - Current streak and bonuses
   - Daily and weekly quests
   - Next rank preview
4. User can:
   - Click on quest to see details and navigate to action
   - View XP history chart
   - See leaderboard position
   - Claim completed quest rewards
5. Animations for:
   - Quest completion
   - Streak milestones
   - Rank progress updates

#### Data Requirements
```typescript
interface GamificationData {
  userId: string;
  rank: KinRank;
  xp: number;
  nextRankXP: number;
  xpBreakdown: {
    lessons: number;
    exercises: number;
    quests: number;
    social: number;
    achievements: number;
  };
  streak: {
    current: number;
    longest: number;
    multiplier: number;
  };
  dailyQuests: Quest[];
  weeklyQuests: Quest[];
  bonuses: Bonus[];
  leaderboardPosition: number;
}

interface Quest {
  id: string;
  type: 'daily' | 'weekly' | 'special';
  title: string;
  description: string;
  progress: number;
  required: number;
  rewards: {
    xp: number;
    cacao: number;
  };
  expiresAt: Date;
  completed: boolean;
  claimed: boolean;
}

interface Bonus {
  type: string;
  multiplier: number;
  source: string;
  expiresAt?: Date;
}
```

#### API Endpoints
- `GET /api/gamification/overview` - Fetch all gamification data
- `GET /api/quests/daily` - Fetch daily quests
- `GET /api/quests/weekly` - Fetch weekly quests
- `POST /api/quests/:id/claim` - Claim quest reward
- `GET /api/xp/history` - Fetch XP history
- `GET /api/ranks/:current/next` - Fetch next rank info

#### Accessibility Requirements
- Chart alternatives (data tables)
- Clear quest status indicators
- Screen reader announcements for progress
- Keyboard navigation for quests

#### Mobile Considerations
- Vertical card stacking
- Swipeable quest cards
- Collapsible sections
- Touch-friendly quest claims

---

### 3. AchievementsPage (13 SP)

**Priority**: MEDIUM
**User Story**: US-005-12
**Route**: `/achievements`

#### Page Description
Gallery view of all achievement glyphs (locked and unlocked) with filtering, progress tracking, and showcase selection.

#### Wireframe Layout

```
┌────────────────────────────────────────────────────┐
│ Achievements                    [Filter ▼] [Sort ▼]│
├────────────────────────────────────────────────────┤
│                                                    │
│ Total: 12 / 50 (24%)  | Showcase: [Edit Showcase] │
│                                                    │
│ Filters: [All] [Lessons] [Exercises] [Social]     │
│ Rarity: [All] [Common] [Rare] [Epic] [Legendary]  │
│                                                    │
│  ┌────┐ ┌────┐ ┌────┐ ┌────┐ ┌────┐ ┌────┐      │
│  │ 🗿 │ │ 🗿 │ │ 🔒 │ │ 🗿 │ │ 🔒 │ │ 🗿 │      │
│  │GLYPH│ │GLYPH│ │LOCK│ │GLYPH│ │LOCK│ │GLYPH│      │
│  └────┘ └────┘ └────┘ └────┘ └────┘ └────┘      │
│  First   Speed  Triple  Social  Master Century    │
│  Lesson  Reader Threat  Butter  Mind  Scholar    │
│                                                    │
│  ┌────┐ ┌────┐ ┌────┐ ┌────┐ ┌────┐ ┌────┐      │
│  │ 🔒 │ │ 🗿 │ │ 🔒 │ │ 🔒 │ │ 🗿 │ │ 🔒 │      │
│  │LOCK│ │GLYPH│ │LOCK│ │LOCK│ │GLYPH│ │LOCK│      │
│  └────┘ └────┘ └────┘ └────┘ └────┘ └────┘      │
│                                                    │
│  ┌───────────────────────────────────────┐        │
│  │ [Preview on hover/click]              │        │
│  │                                       │        │
│  │ 🗿 FIRST LESSON                       │        │
│  │ Rarity: COMMON                        │        │
│  │                                       │        │
│  │ Complete your first lesson            │        │
│  │                                       │        │
│  │ Rewards: +50 XP, +25 Cacao            │        │
│  │ Unlocked: Jan 15, 2025                │        │
│  │                                       │        │
│  │ [Add to Showcase] [Share]             │        │
│  └───────────────────────────────────────┘        │
└────────────────────────────────────────────────────┘
```

#### Components Required
- **GlyphCard**: Individual achievement card (locked/unlocked)
- **GlyphGrid**: Responsive grid layout
- **FilterBar**: Category and rarity filters
- **CategoryFilter**: Filter by achievement type
- **RarityFilter**: Filter by rarity level
- **SortDropdown**: Sort options
- **ProgressBar**: Progress for locked achievements
- **DetailModal**: Achievement details on click
- **ShowcaseSelector**: Select achievements for showcase
- **ShareButton**: Share achievement
- **StatsDisplay**: Total achievements and percentage
- **SearchInput**: Search achievements by name

#### User Flow
1. User navigates to achievements page
2. Page loads all achievements (locked and unlocked)
3. User can:
   - View all achievements in grid
   - Filter by category or rarity
   - Click achievement for details
   - See progress on locked achievements
   - Add/remove from showcase (max 5)
   - Share unlocked achievements
4. Detail modal shows:
   - Achievement name and description
   - Rarity level
   - Requirements (if locked) or unlock date
   - Rewards
   - Progress bar (if locked)
   - Actions (showcase, share)

#### Data Requirements
```typescript
interface Achievement {
  id: string;
  name: string;
  description: string;
  category: 'lessons' | 'exercises' | 'quests' | 'social' | 'special';
  rarity: 'common' | 'rare' | 'epic' | 'legendary';
  iconUrl: string;
  requirements: Requirement[];
  rewards: {
    xp: number;
    cacao: number;
  };
  unlocked: boolean;
  unlockedAt?: Date;
  progress?: number;
  total?: number;
}

interface Requirement {
  type: string;
  description: string;
  current: number;
  required: number;
}

interface Showcase {
  userId: string;
  achievements: string[];
  maxSlots: number;
}
```

#### API Endpoints
- `GET /api/achievements` - Fetch all achievements
- `GET /api/achievements/:id` - Fetch achievement details
- `POST /api/achievements/:id/showcase` - Add to showcase
- `DELETE /api/achievements/:id/showcase` - Remove from showcase
- `POST /api/achievements/:id/share` - Share achievement

#### Accessibility Requirements
- Alt text for all glyph icons
- Clear locked/unlocked status
- Keyboard navigation for grid
- Screen reader progress announcements

#### Mobile Considerations
- 2-column grid on mobile
- Bottom sheet for details
- Touch-friendly cards (min 80x80px)
- Pull-to-refresh

---

### 4. LeaderboardPage (13 SP)

**Priority**: MEDIUM
**User Story**: US-005-13
**Route**: `/leaderboard`

#### Page Description
Competitive leaderboard showing user rankings with filters for time range, category, and scope (global/class/friends).

#### Wireframe Layout

```
┌────────────────────────────────────────────────────┐
│ Leaderboard                                       │
├────────────────────────────────────────────────────┤
│                                                    │
│ [Global] [Class] [Friends]   [Daily▼] [XP▼]      │
│                                                    │
│  ┌──────────────────────────────────────────────┐ │
│  │           TOP 3 PODIUM                       │ │
│  │                                              │ │
│  │      🥈2nd        🥇1st       🥉3rd          │ │
│  │      Sarah       John        Mike           │ │
│  │      1,250       1,500       1,100          │ │
│  └──────────────────────────────────────────────┘ │
│                                                    │
│  ┌────────────────────────────────────────────┐   │
│  │ #  Player          XP    Rank    Change    │   │
│  ├────────────────────────────────────────────┤   │
│  │ 1  John Doe        1500  L6      --        │   │
│  │ 2  Sarah Smith     1250  L5      ↑2        │   │
│  │ 3  Mike Johnson    1100  L5      ↓1        │   │
│  │ 4  Emma Wilson     1050  L5      --        │   │
│  │ 5  Alex Brown      1000  L4      ↑3        │   │
│  │ ...                                        │   │
│  │ 15 You             750   L5      ↑2        │   │ ← Highlighted
│  │ ...                                        │   │
│  └────────────────────────────────────────────┘   │
│                                                    │
│  Your Position: #15 of 150                        │
│  Top 10%: Need 250 more XP                        │
│                                                    │
│  [Load More]                                       │
└────────────────────────────────────────────────────┘
```

#### Components Required
- **LeaderboardTable**: Main table component
- **LeaderboardEntry**: Individual row
- **PodiumDisplay**: Top 3 visualization
- **UserCard**: User information display
- **RankChangeIndicator**: Up/down arrows
- **FilterTabs**: Global/Class/Friends
- **TimeRangeSelector**: Daily/Weekly/Monthly/All-Time
- **CategorySelector**: XP/Exercises/Achievements
- **UserHighlight**: Highlight current user
- **Pagination**: Load more entries
- **PositionWidget**: Your current position
- **Avatar**: User avatar images

#### User Flow
1. User navigates to leaderboard page
2. Default view: Global, All-Time, XP
3. Top 3 displayed in podium
4. User scrolls through rankings
5. User can:
   - Switch between Global/Class/Friends
   - Filter by time range
   - Filter by category (XP, exercises, achievements)
   - Click user to view profile
   - Load more entries
6. User's position always visible (sticky or highlighted)
7. Auto-refresh every 60 seconds

#### Data Requirements
```typescript
interface LeaderboardEntry {
  rank: number;
  userId: string;
  username: string;
  avatar?: string;
  score: number;
  rankLevel: KinRank;
  change: number;
  changeDirection: 'up' | 'down' | 'same';
}

interface LeaderboardData {
  scope: 'global' | 'class' | 'friends';
  timeRange: 'daily' | 'weekly' | 'monthly' | 'alltime';
  category: 'xp' | 'exercises' | 'achievements';
  entries: LeaderboardEntry[];
  currentUser: {
    rank: number;
    percentile: number;
    nextMilestone?: {
      rank: number;
      scoreNeeded: number;
    };
  };
  totalUsers: number;
}
```

#### API Endpoints
- `GET /api/leaderboard` - Fetch leaderboard data
- `GET /api/leaderboard/global` - Global leaderboard
- `GET /api/leaderboard/class/:classId` - Class leaderboard
- `GET /api/leaderboard/friends` - Friends leaderboard
- `GET /api/leaderboard/position/:userId` - User position

#### Accessibility Requirements
- Table keyboard navigation
- Screen reader support for rankings
- Clear rank change indicators
- ARIA labels for filters

#### Mobile Considerations
- Horizontal scroll for table
- Compact user cards
- Bottom tabs for filters
- Pull-to-refresh

---

### 5. SettingsPage (8 SP)

**Priority**: MEDIUM
**User Story**: US-005-14
**Route**: `/settings`

#### Page Description
User settings and preferences page with account management, notifications, privacy, and customization options.

#### Wireframe Layout

```
┌────────────────────────────────────────────────────┐
│ Settings                                          │
├────────────────────────────────────────────────────┤
│                                                    │
│ [Account] [Notifications] [Privacy] [Preferences] │
│                                                    │
│  ┌──────────────────────────────────────────────┐ │
│  │ ACCOUNT SETTINGS                             │ │
│  │                                              │ │
│  │ Email: john@example.com        [Change]     │ │
│  │ Password: ************          [Change]     │ │
│  │ Two-Factor Auth: Enabled       [Manage]     │ │
│  │                                              │ │
│  │ [Save Changes]                               │ │
│  └──────────────────────────────────────────────┘ │
│                                                    │
│  ┌──────────────────────────────────────────────┐ │
│  │ NOTIFICATION PREFERENCES                     │ │
│  │                                              │ │
│  │ Email Notifications:            [Toggle ON]  │ │
│  │   • New achievements             [ON]        │ │
│  │   • Quest reminders              [ON]        │ │
│  │   • Leaderboard updates          [OFF]       │ │
│  │   • Messages                     [ON]        │ │
│  │                                              │ │
│  │ Push Notifications:             [Toggle ON]  │ │
│  │   • Exercise reminders           [ON]        │ │
│  │   • Streak warnings              [ON]        │ │
│  │                                              │ │
│  │ [Save Changes]                               │ │
│  └──────────────────────────────────────────────┘ │
│                                                    │
│  ┌──────────────────────────────────────────────┐ │
│  │ PRIVACY SETTINGS                             │ │
│  │                                              │ │
│  │ Profile Visibility:    [Friends Only ▼]     │ │
│  │ Show on Leaderboard:   [Toggle ON]          │ │
│  │ Activity Visibility:   [Public ▼]           │ │
│  │                                              │ │
│  │ [Save Changes]                               │ │
│  └──────────────────────────────────────────────┘ │
│                                                    │
│  ┌──────────────────────────────────────────────┐ │
│  │ PREFERENCES                                  │ │
│  │                                              │ │
│  │ Language:              [English ▼]          │ │
│  │ Theme:                 [Auto ▼]             │ │
│  │ Time Zone:             [UTC-5 ▼]            │ │
│  │                                              │ │
│  │ [Save Changes]                               │ │
│  └──────────────────────────────────────────────┘ │
│                                                    │
│  ┌──────────────────────────────────────────────┐ │
│  │ DATA & PRIVACY                               │ │
│  │                                              │ │
│  │ [Export My Data]                             │ │
│  │ [Delete Account]  ⚠️ Permanent action       │ │
│  └──────────────────────────────────────────────┘ │
└────────────────────────────────────────────────────┘
```

#### Components Required
- **SettingsGroup**: Grouped settings sections
- **Toggle**: On/off switches
- **Select**: Dropdown selectors
- **Input**: Text inputs for editing
- **Button**: Action buttons
- **ConfirmModal**: Confirmation for critical actions
- **EmailPreferences**: Email notification settings
- **PrivacyControls**: Privacy setting controls
- **ThemeSelector**: Light/Dark/Auto theme
- **LanguageSelector**: Language dropdown
- **DataExportButton**: Export data action
- **DeleteAccountButton**: Account deletion

#### User Flow
1. User navigates to settings page
2. Tabs for different setting categories
3. User can:
   - Update account details (email, password)
   - Manage 2FA settings
   - Configure notification preferences
   - Set privacy settings
   - Choose language and theme
   - Export personal data
   - Delete account (with confirmation)
4. Changes saved per section
5. Confirmation messages for successful saves
6. Critical actions (delete account) require confirmation

#### Data Requirements
```typescript
interface UserSettings {
  userId: string;
  account: {
    email: string;
    twoFactorEnabled: boolean;
  };
  notifications: {
    email: {
      enabled: boolean;
      achievements: boolean;
      quests: boolean;
      leaderboard: boolean;
      messages: boolean;
    };
    push: {
      enabled: boolean;
      reminders: boolean;
      streaks: boolean;
    };
  };
  privacy: {
    profileVisibility: 'public' | 'friends' | 'private';
    showOnLeaderboard: boolean;
    activityVisibility: 'public' | 'friends' | 'private';
  };
  preferences: {
    language: string;
    theme: 'light' | 'dark' | 'auto';
    timezone: string;
  };
}
```

#### API Endpoints
- `GET /api/settings` - Fetch user settings
- `PUT /api/settings/account` - Update account settings
- `PUT /api/settings/notifications` - Update notifications
- `PUT /api/settings/privacy` - Update privacy settings
- `PUT /api/settings/preferences` - Update preferences
- `POST /api/settings/export` - Export user data
- `DELETE /api/settings/account` - Delete account

#### Accessibility Requirements
- Clear labels for all controls
- Keyboard navigation
- Screen reader announcements for changes
- Focus management for modals

#### Mobile Considerations
- Accordion sections
- Touch-friendly toggles
- Bottom save bar
- Confirmation bottom sheets

---

## Economy Pages (2 pages - 16 SP)

### 6. ShopPage (8 SP)

**Priority**: MEDIUM
**User Story**: US-005-15
**Route**: `/shop`

#### Page Description
Shop interface for browsing and purchasing items with Cacao currency. Includes filtering, categories, and purchase flow.

#### Wireframe Layout

```
┌────────────────────────────────────────────────────┐
│ Shop                   Balance: 1,250 🍫           │
├────────────────────────────────────────────────────┤
│                                                    │
│ ┌─────────────┐                                   │
│ │ CATEGORIES  │  [Search items...]    [Sort ▼]   │
│ │             │                                    │
│ │ All Items   │  ┌────┐ ┌────┐ ┌────┐ ┌────┐    │
│ │ Avatars     │  │ 👤 │ │ 🎨 │ │ ⚡ │ │ ✨ │    │
│ │ Themes      │  │ 50 │ │ 100│ │ 75 │ │ 200│    │
│ │ Power-ups   │  └────┘ └────┘ └────┘ └────┘    │
│ │ Cosmetics   │  Avatar  Theme  Boost Premium    │
│ │             │                                    │
│ │ RARITY      │  ┌────┐ ┌────┐ ┌────┐ ┌────┐    │
│ │ All         │  │ 🌟 │ │ 💎 │ │ 🎭 │ │ 🔮 │    │
│ │ Common      │  │ 125│ │ 300│ │ 150│ │ 500│    │
│ │ Rare        │  └────┘ └────┘ └────┘ └────┘    │
│ │ Epic        │                                    │
│ │ Legendary   │  ┌─────────────────────────────┐ │
│ └─────────────┘  │ Item Preview (on hover)     │ │
│                  │                             │ │
│                  │ 👤 Custom Avatar            │ │
│                  │ Rarity: RARE                │ │
│                  │ Price: 50 🍫                │ │
│                  │                             │ │
│                  │ Description: Customize your │ │
│                  │ profile with this avatar    │ │
│                  │                             │ │
│                  │ [Purchase Now]              │ │
│                  └─────────────────────────────┘ │
└────────────────────────────────────────────────────┘
```

#### Components Required
- **ItemGrid**: Grid layout for shop items
- **ItemCard**: Individual item card
- **CategoryFilter**: Category sidebar
- **RarityFilter**: Rarity filter
- **PriceFilter**: Price range slider
- **SortDropdown**: Sort options
- **SearchInput**: Item search
- **ItemPreview**: Hover/click preview modal
- **PurchaseModal**: Purchase confirmation
- **CacaoBalance**: Balance display (sticky)
- **PriceTag**: Item price display
- **OwnedBadge**: Already owned indicator
- **NewBadge**: New items indicator

#### Data Requirements
```typescript
interface ShopItem {
  id: string;
  name: string;
  description: string;
  category: 'avatar' | 'theme' | 'powerup' | 'cosmetic';
  rarity: 'common' | 'rare' | 'epic' | 'legendary';
  price: number;
  imageUrl: string;
  previewUrl?: string;
  owned: boolean;
  limited?: {
    total: number;
    remaining: number;
  };
  new?: boolean;
  featured?: boolean;
}

interface PurchaseRequest {
  itemId: string;
  quantity: number;
}

interface PurchaseResponse {
  success: boolean;
  newBalance: number;
  item: ShopItem;
  transaction: Transaction;
}
```

#### API Endpoints
- `GET /api/shop/items` - Fetch shop items
- `GET /api/shop/items/:id` - Fetch item details
- `POST /api/shop/purchase` - Purchase item
- `GET /api/shop/featured` - Fetch featured items
- `GET /api/shop/categories` - Fetch categories

---

### 7. InventoryPage (8 SP)

**Priority**: MEDIUM
**User Story**: US-005-16
**Route**: `/inventory`

#### Page Description
User inventory management page showing owned items with equip/unequip functionality.

#### Wireframe Layout

```
┌────────────────────────────────────────────────────┐
│ Inventory          Total Value: 2,500 🍫           │
├────────────────────────────────────────────────────┤
│                                                    │
│ [All] [Equipped] [Avatars] [Themes] [Power-ups]  │
│                                Sort: [Recent ▼]   │
│                                                    │
│  CURRENTLY EQUIPPED                                │
│  ┌────┐ ┌────┐ ┌────┐                            │
│  │ 👤 │ │ 🎨 │ │ ⚡ │                            │
│  └────┘ └────┘ └────┘                            │
│  Avatar  Theme  Boost                              │
│                                                    │
│  ALL ITEMS (24)                                    │
│  ┌────┐ ┌────┐ ┌────┐ ┌────┐ ┌────┐ ┌────┐      │
│  │ 👤 │ │ 🎨 │ │ ⚡ │ │ ✨ │ │ 🌟 │ │ 💎 │      │
│  │EQUIP│ │    │ │    │ │    │ │    │ │    │      │
│  └────┘ └────┘ └────┘ └────┘ └────┘ └────┘      │
│                                                    │
│  ┌────┐ ┌────┐ ┌────┐ ┌────┐ ┌────┐ ┌────┐      │
│  │ 🎭 │ │ 🔮 │ │ 👕 │ │ 🎩 │ │ 👓 │ │ 🥾 │      │
│  │    │ │    │ │    │ │    │ │    │ │    │      │
│  └────┘ └────┘ └────┘ └────┘ └────┘ └────┘      │
│                                                    │
│  ┌─────────────────────────────────────────────┐  │
│  │ Item Details (on click)                     │  │
│  │                                             │  │
│  │ 👤 Custom Avatar #1                         │  │
│  │ Rarity: RARE                                │  │
│  │ Acquired: Jan 15, 2025                      │  │
│  │ Value: 50 🍫                                │  │
│  │                                             │  │
│  │ [Equip] [Sell Back (40 🍫)]                │  │
│  └─────────────────────────────────────────────┘  │
└────────────────────────────────────────────────────┘
```

#### Components Required
- **InventoryGrid**: Grid of owned items
- **ItemCard**: Item display card
- **EquipButton**: Equip item action
- **UnequipButton**: Unequip item action
- **EquippedSection**: Currently equipped items
- **FilterBar**: Category filters
- **SortDropdown**: Sort options
- **ItemDetails**: Detail view modal
- **SellbackButton**: Sell item back
- **EquippedBadge**: Equipped indicator
- **InventoryStats**: Total value and count

#### Data Requirements
```typescript
interface InventoryItem {
  id: string;
  itemId: string;
  name: string;
  category: string;
  rarity: string;
  equipped: boolean;
  acquiredAt: Date;
  value: number;
  imageUrl: string;
  sellbackPrice: number;
}

interface EquipRequest {
  itemId: string;
  slot?: string;
}
```

#### API Endpoints
- `GET /api/inventory` - Fetch user inventory
- `POST /api/inventory/equip` - Equip item
- `POST /api/inventory/unequip` - Unequip item
- `POST /api/inventory/sell` - Sell item back

---

## Teacher Suite (5 pages - 35 SP)

Due to length constraints, here are brief specifications for the Teacher Suite pages:

### 8. TeacherDashboardPage (13 SP)
- **Route**: `/teacher/dashboard`
- **Components**: ClassCard, StudentStatsCard, ActivityFeed, AssignmentList
- **Features**: Class overview, performance summaries, quick actions

### 9. ClassManagementPage (8 SP)
- **Route**: `/teacher/classes/:classId`
- **Components**: StudentTable, AddStudentForm, GroupManager
- **Features**: Add/remove students, manage groups, class settings

### 10. StudentAnalyticsPage (8 SP)
- **Route**: `/teacher/students/:studentId`
- **Components**: PerformanceChart, ComparisonView, ExportButton
- **Features**: Individual analytics, trends, comparisons

### 11. ContentCreatorPage (3 SP)
- **Route**: `/teacher/content/create`
- **Components**: RichTextEditor, QuestionBuilder, MediaUploader
- **Features**: Create lessons, build questions, preview

### 12. GradebookPage (3 SP)
- **Route**: `/teacher/gradebook`
- **Components**: GradeTable, GradeEditor, ExportButton
- **Features**: View grades, edit scores, export data

---

## Admin Suite (5 pages - 40 SP)

### 13. AdminDashboardPage (13 SP)
- **Route**: `/admin/dashboard`
- **Components**: MetricCard, SystemHealthWidget, AlertList
- **Features**: Platform metrics, system health, alerts

### 14. UserManagementPage (13 SP)
- **Route**: `/admin/users`
- **Components**: UserTable, UserForm, BulkActionBar
- **Features**: Manage users, roles, bulk operations

### 15. SystemConfigPage (8 SP)
- **Route**: `/admin/config`
- **Components**: ConfigForm, FeatureFlagList, BackupRestore
- **Features**: Platform settings, feature flags, backups

### 16. AnalyticsPage (3 SP)
- **Route**: `/admin/analytics`
- **Components**: AnalyticsChart, MetricCard, FilterPanel
- **Features**: Platform analytics, engagement metrics

### 17. AuditLogPage (3 SP)
- **Route**: `/admin/audit`
- **Components**: LogTable, FilterBar, SearchInput
- **Features**: View audit logs, filter by user/action

---

## Common Patterns

### Error Handling
All pages must implement:
- Loading states
- Error boundaries
- Empty states
- Retry mechanisms
- Toast notifications

### Performance
- Lazy load components
- Virtual scrolling for long lists
- Debounce search inputs
- Optimize images
- Cache API responses

### Testing
- Unit tests for components
- Integration tests for user flows
- Accessibility tests
- Performance tests

---

## Revision History

| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | TBD | Team | Initial pending pages specification |
