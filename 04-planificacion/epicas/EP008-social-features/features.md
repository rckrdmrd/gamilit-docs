# EPIC-008: Features List - Social Features and Collaboration

## Overview

This document provides a comprehensive list of all features, functionalities, and API endpoints for EPIC-008: Social Features and Collaboration.

| Metric | Value |
|--------|-------|
| **Total Features** | 5 major features |
| **User Stories** | 5 |
| **API Endpoints** | 43 |
| **Story Points** | 95 SP |
| **Frontend Components** | 30+ available |
| **WebSocket Events** | 6 |

---

## Feature 1: Friends System

### Overview
Complete friend management system enabling users to connect, search for friends, manage friend lists, receive recommendations, and view friend activities.

### User Story
**US-008-01**: As a user, I want to connect with friends so that I can compete, collaborate, and see their achievements.

### Capabilities
- Send and receive friend requests
- Accept or decline friend requests
- Search for users by username or email
- View friend list with online status
- Remove friends from list
- Get friend recommendations based on mutual connections
- View friend activity feed
- Configure friend privacy settings
- See pending and sent friend requests

### User Flows

#### 1. Send Friend Request
1. User searches for another user by username
2. System displays search results with user profiles
3. User clicks "Add Friend" button
4. System sends friend request
5. Recipient receives real-time notification
6. Request appears in recipient's pending requests

#### 2. Accept Friend Request
1. User receives notification of new friend request
2. User opens friend requests page
3. User views request details (username, profile, mutual friends)
4. User clicks "Accept" or "Decline"
5. If accepted, both users added to each other's friend list
6. Both users receive confirmation notification
7. Activity created in both activity feeds

#### 3. Friend Search
1. User opens friend search page
2. User enters search query (username or email)
3. System searches with fuzzy matching
4. Results display with:
   - User profile picture
   - Username
   - Mutual friends count
   - Friend/Pending/Add button status
5. User can filter results

### API Endpoints (10)

#### 1. Send Friend Request
```
POST /api/friends/request
```
**Request Body**:
```json
{
  "userId": "uuid",
  "message": "Optional personal message"
}
```
**Response**: 201 Created
```json
{
  "requestId": "uuid",
  "status": "pending",
  "createdAt": "2025-10-28T10:00:00Z"
}
```

#### 2. Accept Friend Request
```
POST /api/friends/accept/:requestId
```
**Response**: 200 OK
```json
{
  "friend": {
    "id": "uuid",
    "username": "string",
    "profilePicture": "url"
  },
  "createdAt": "2025-10-28T10:00:00Z"
}
```

#### 3. Decline Friend Request
```
POST /api/friends/decline/:requestId
```
**Response**: 200 OK

#### 4. Remove Friend
```
DELETE /api/friends/:friendId
```
**Response**: 204 No Content

#### 5. Get Friend List
```
GET /api/friends?page=1&limit=20
```
**Response**: 200 OK
```json
{
  "friends": [
    {
      "id": "uuid",
      "username": "string",
      "profilePicture": "url",
      "level": 15,
      "onlineStatus": "online",
      "lastSeen": "2025-10-28T10:00:00Z"
    }
  ],
  "total": 100,
  "page": 1,
  "totalPages": 5
}
```

#### 6. Get Pending Friend Requests
```
GET /api/friends/requests/pending
```
**Response**: 200 OK
```json
{
  "requests": [
    {
      "id": "uuid",
      "from": {
        "id": "uuid",
        "username": "string",
        "profilePicture": "url"
      },
      "message": "Let's be friends!",
      "mutualFriends": 5,
      "createdAt": "2025-10-28T10:00:00Z"
    }
  ]
}
```

#### 7. Get Sent Friend Requests
```
GET /api/friends/requests/sent
```
**Response**: 200 OK (similar structure to pending)

#### 8. Search Users
```
GET /api/users/search?q=username&limit=20
```
**Query Parameters**:
- `q`: Search query (required)
- `limit`: Results limit (default: 20)
- `excludeFriends`: Exclude current friends (default: false)

**Response**: 200 OK
```json
{
  "users": [
    {
      "id": "uuid",
      "username": "string",
      "profilePicture": "url",
      "level": 10,
      "mutualFriends": 3,
      "friendStatus": "none|friend|pending|sent"
    }
  ]
}
```

#### 9. Get Friend Recommendations
```
GET /api/friends/recommendations?limit=10
```
**Response**: 200 OK
```json
{
  "recommendations": [
    {
      "id": "uuid",
      "username": "string",
      "profilePicture": "url",
      "reason": "5 mutual friends",
      "mutualFriends": 5,
      "commonAchievements": 8
    }
  ]
}
```

#### 10. Get Friend Activities
```
GET /api/friends/:friendId/activities?page=1&limit=20
```
**Response**: 200 OK
```json
{
  "activities": [
    {
      "id": "uuid",
      "type": "achievement_earned",
      "data": {
        "achievementId": "uuid",
        "achievementName": "First Steps"
      },
      "createdAt": "2025-10-28T10:00:00Z"
    }
  ]
}
```

### Frontend Components Available
- `FriendSearchBar` - Search input with autocomplete
- `FriendRequestCard` - Display friend request
- `FriendListItem` - Friend in list view
- `FriendRecommendationCard` - Recommended friend display
- `FriendProfileModal` - Friend profile popup
- `OnlineStatusBadge` - Online/offline indicator

### Social Engagement Mechanics
- Mutual friend recommendations (weight: 0.5)
- Common achievements recommendations (weight: 0.3)
- Same guild recommendations (weight: 0.2)
- Friend activity notifications
- Friend milestone achievements (10, 25, 50, 100 friends)

---

## Feature 2: Guilds/Teams System

### Overview
Collaborative guild system where users form teams, manage members with roles, create guild challenges, compete on leaderboards, and earn collective achievements.

### User Story
**US-008-02**: As a user, I want to join or create a guild so that I can collaborate with teammates and complete group challenges.

### Capabilities
- Create guilds with custom name, description, logo
- Invite users to join guild
- Accept guild invitations
- Manage guild members (add, remove, promote)
- Set member roles (Owner, Admin, Member)
- Create guild challenges
- View guild leaderboards
- Earn guild achievements
- Leave guild
- View guild activity feed

### Guild Roles and Permissions

| Permission | Owner | Admin | Member |
|------------|-------|-------|--------|
| Delete guild | Yes | No | No |
| Edit guild info | Yes | Yes | No |
| Invite members | Yes | Yes | No |
| Remove members | Yes | Yes | No |
| Promote to Admin | Yes | No | No |
| Create challenges | Yes | Yes | No |
| Complete challenges | Yes | Yes | Yes |
| View leaderboard | Yes | Yes | Yes |
| Leave guild | No* | Yes | Yes |

*Owner must transfer ownership before leaving

### User Flows

#### 1. Create Guild
1. User clicks "Create Guild" button
2. User fills guild creation form:
   - Guild name (required, unique)
   - Description (optional)
   - Logo upload (optional)
   - Privacy (public/private)
3. System validates guild name availability
4. Guild created with user as Owner
5. User redirected to guild management page

#### 2. Invite Member to Guild
1. Guild Owner/Admin opens member management
2. Searches for user by username
3. Clicks "Invite" button
4. System sends invitation notification
5. User receives real-time notification
6. Invitation appears in user's guild invitations

#### 3. Guild Challenge Flow
1. Guild Admin creates challenge:
   - Challenge name
   - Description
   - Goal (e.g., "Complete 100 tasks collectively")
   - Reward (XP, coins, achievement)
   - Duration (start/end date)
2. Challenge appears for all guild members
3. Members complete tasks toward goal
4. Progress tracked in real-time
5. Upon completion, all members receive rewards
6. Guild achievement unlocked

### API Endpoints (14)

#### 1. Create Guild
```
POST /api/guilds
```
**Request Body**:
```json
{
  "name": "string",
  "description": "string",
  "logo": "url",
  "privacy": "public|private"
}
```
**Response**: 201 Created
```json
{
  "guild": {
    "id": "uuid",
    "name": "string",
    "description": "string",
    "logo": "url",
    "privacy": "public",
    "owner": {
      "id": "uuid",
      "username": "string"
    },
    "memberCount": 1,
    "createdAt": "2025-10-28T10:00:00Z"
  }
}
```

#### 2. Get Guild Details
```
GET /api/guilds/:guildId
```
**Response**: 200 OK
```json
{
  "guild": {
    "id": "uuid",
    "name": "string",
    "description": "string",
    "logo": "url",
    "privacy": "public",
    "owner": { "id": "uuid", "username": "string" },
    "memberCount": 25,
    "level": 5,
    "totalXP": 15000,
    "achievements": 12,
    "createdAt": "2025-10-28T10:00:00Z"
  }
}
```

#### 3. Update Guild
```
PUT /api/guilds/:guildId
```
**Request Body**:
```json
{
  "name": "string",
  "description": "string",
  "logo": "url",
  "privacy": "public|private"
}
```
**Response**: 200 OK

#### 4. Delete Guild
```
DELETE /api/guilds/:guildId
```
**Response**: 204 No Content
**Auth**: Owner only

#### 5. Invite Member to Guild
```
POST /api/guilds/:guildId/invite
```
**Request Body**:
```json
{
  "userId": "uuid",
  "message": "Join our guild!"
}
```
**Response**: 201 Created

#### 6. Join Guild (Accept Invitation)
```
POST /api/guilds/:guildId/join
```
**Request Body**:
```json
{
  "invitationId": "uuid"
}
```
**Response**: 200 OK

#### 7. Leave Guild
```
DELETE /api/guilds/:guildId/leave
```
**Response**: 204 No Content

#### 8. Remove Member from Guild
```
DELETE /api/guilds/:guildId/members/:userId
```
**Response**: 204 No Content
**Auth**: Owner or Admin

#### 9. Update Member Role
```
PUT /api/guilds/:guildId/members/:userId/role
```
**Request Body**:
```json
{
  "role": "admin|member"
}
```
**Response**: 200 OK
**Auth**: Owner only

#### 10. Get Guild Members
```
GET /api/guilds/:guildId/members?page=1&limit=20
```
**Response**: 200 OK
```json
{
  "members": [
    {
      "id": "uuid",
      "username": "string",
      "profilePicture": "url",
      "role": "owner|admin|member",
      "level": 15,
      "contributionXP": 5000,
      "joinedAt": "2025-10-28T10:00:00Z"
    }
  ],
  "total": 25,
  "page": 1
}
```

#### 11. Get Guild Leaderboard
```
GET /api/guilds/:guildId/leaderboard?period=week
```
**Query Parameters**:
- `period`: week|month|alltime (default: week)

**Response**: 200 OK
```json
{
  "leaderboard": [
    {
      "rank": 1,
      "user": {
        "id": "uuid",
        "username": "string",
        "profilePicture": "url"
      },
      "xp": 5000,
      "tasksCompleted": 150
    }
  ],
  "period": "week"
}
```

#### 12. Create Guild Challenge
```
POST /api/guilds/:guildId/challenges
```
**Request Body**:
```json
{
  "name": "string",
  "description": "string",
  "goal": {
    "type": "tasks_completed|xp_earned|achievements_unlocked",
    "target": 100
  },
  "reward": {
    "xp": 500,
    "coins": 1000,
    "achievementId": "uuid"
  },
  "startDate": "2025-10-28T10:00:00Z",
  "endDate": "2025-11-04T10:00:00Z"
}
```
**Response**: 201 Created
**Auth**: Owner or Admin

#### 13. Get Guild Challenges
```
GET /api/guilds/:guildId/challenges?status=active
```
**Query Parameters**:
- `status`: active|completed|upcoming (default: active)

**Response**: 200 OK
```json
{
  "challenges": [
    {
      "id": "uuid",
      "name": "string",
      "description": "string",
      "goal": { "type": "tasks_completed", "target": 100 },
      "progress": 45,
      "reward": { "xp": 500, "coins": 1000 },
      "startDate": "2025-10-28T10:00:00Z",
      "endDate": "2025-11-04T10:00:00Z",
      "status": "active"
    }
  ]
}
```

#### 14. Get Guild Achievements
```
GET /api/guilds/:guildId/achievements
```
**Response**: 200 OK
```json
{
  "achievements": [
    {
      "id": "uuid",
      "name": "First 10 Members",
      "description": "Reach 10 guild members",
      "icon": "url",
      "unlockedAt": "2025-10-28T10:00:00Z"
    }
  ],
  "total": 12
}
```

### Frontend Components Available
- `GuildCard` - Guild display card
- `GuildCreationForm` - Create guild form
- `GuildMemberList` - Member list with roles
- `GuildLeaderboard` - Guild ranking table
- `GuildChallengeCard` - Challenge display
- `GuildInvitationModal` - Invite member modal
- `GuildSettingsPanel` - Guild configuration

### Guild Achievements
- First Guild Created
- 10 Guild Members
- 25 Guild Members
- 50 Guild Members
- First Guild Challenge Completed
- 10 Guild Challenges Completed
- Guild Level 5 Reached
- Guild Level 10 Reached

---

## Feature 3: Missions System

### Overview
Dynamic mission system that generates daily and weekly missions for users, automatically renewing via cron jobs. Missions provide structured goals and rewards.

### User Story
**US-008-03**: As a user, I want to complete daily and weekly missions so that I can earn extra rewards and stay engaged.

### Capabilities
- 3 daily missions per user (auto-renew at midnight)
- 5 weekly missions per user (auto-renew Monday 00:00)
- Special event missions (manually created)
- Mission difficulty levels (Easy, Medium, Hard)
- Progress tracking for each mission
- Automatic reward distribution
- Mission history view
- Mission types: tasks, XP, achievements, social

### Mission Types

#### Daily Missions (3 per day)
1. **Task-based**: "Complete 5 tasks today"
2. **Social**: "Add 1 friend" or "Send 3 kudos"
3. **Engagement**: "Log in for 30 minutes"

#### Weekly Missions (5 per week)
1. **Task-based**: "Complete 30 tasks this week"
2. **Achievement**: "Unlock 2 achievements"
3. **Social**: "Join a guild" or "Complete guild challenge"
4. **Productivity**: "Maintain 5-day streak"
5. **Advanced**: "Reach level 10" or "Earn 5000 XP"

#### Special Event Missions
- Holiday missions (Christmas, New Year, etc.)
- Platform anniversary missions
- Community challenge missions
- Limited-time event missions

### Mission Difficulty and Rewards

| Difficulty | Target Range | XP Reward | Coin Reward |
|------------|--------------|-----------|-------------|
| Easy | Low effort | 50-100 XP | 50-100 coins |
| Medium | Moderate effort | 150-300 XP | 150-250 coins |
| Hard | High effort | 400-600 XP | 300-500 coins |

### User Flows

#### 1. Daily Mission Completion
1. User logs in and sees 3 new daily missions
2. User views mission details and requirements
3. User completes mission naturally (e.g., completes 5 tasks)
4. System tracks progress automatically
5. When complete, system awards rewards
6. User receives notification of completion
7. Mission marked as completed with checkmark
8. Rewards added to user's account

#### 2. Cron Job Mission Renewal
1. Cron job triggers at midnight (UTC or local time)
2. System queries all users
3. For each user:
   - Archives completed/incomplete daily missions
   - Generates 3 new random daily missions
   - Ensures mission variety (no duplicates)
4. Weekly cron (Monday 00:00):
   - Archives weekly missions
   - Generates 5 new weekly missions
5. Distributed lock prevents duplicate runs
6. Logs renewal completion

### API Endpoints (8)

#### 1. Get Daily Missions
```
GET /api/missions/daily
```
**Response**: 200 OK
```json
{
  "missions": [
    {
      "id": "uuid",
      "type": "daily",
      "title": "Complete 5 tasks today",
      "description": "Complete any 5 tasks to earn rewards",
      "difficulty": "easy",
      "progress": 2,
      "target": 5,
      "reward": {
        "xp": 100,
        "coins": 50
      },
      "status": "in_progress",
      "expiresAt": "2025-10-29T00:00:00Z"
    }
  ],
  "nextRenewal": "2025-10-29T00:00:00Z"
}
```

#### 2. Get Weekly Missions
```
GET /api/missions/weekly
```
**Response**: 200 OK (similar structure, type: "weekly")

#### 3. Get Special Event Missions
```
GET /api/missions/special
```
**Response**: 200 OK
```json
{
  "missions": [
    {
      "id": "uuid",
      "type": "special",
      "title": "Halloween Challenge",
      "description": "Complete 10 spooky tasks",
      "difficulty": "hard",
      "progress": 5,
      "target": 10,
      "reward": {
        "xp": 500,
        "coins": 300,
        "achievementId": "uuid"
      },
      "status": "in_progress",
      "eventName": "Halloween 2025",
      "expiresAt": "2025-10-31T23:59:59Z"
    }
  ]
}
```

#### 4. Start Mission
```
POST /api/missions/:missionId/start
```
**Response**: 200 OK
```json
{
  "mission": {
    "id": "uuid",
    "status": "in_progress",
    "startedAt": "2025-10-28T10:00:00Z"
  }
}
```

#### 5. Update Mission Progress
```
PUT /api/missions/:missionId/progress
```
**Request Body**:
```json
{
  "progress": 3
}
```
**Response**: 200 OK
**Note**: Usually called automatically by system events

#### 6. Complete Mission
```
POST /api/missions/:missionId/complete
```
**Response**: 200 OK
```json
{
  "mission": {
    "id": "uuid",
    "status": "completed",
    "completedAt": "2025-10-28T10:00:00Z"
  },
  "rewards": {
    "xp": 100,
    "coins": 50,
    "achievement": null
  }
}
```

#### 7. Get Mission History
```
GET /api/missions/history?page=1&limit=20
```
**Response**: 200 OK
```json
{
  "history": [
    {
      "id": "uuid",
      "title": "Complete 5 tasks today",
      "difficulty": "easy",
      "status": "completed",
      "completedAt": "2025-10-27T15:30:00Z",
      "reward": { "xp": 100, "coins": 50 }
    }
  ],
  "stats": {
    "totalCompleted": 45,
    "completionRate": 0.75,
    "totalXPEarned": 4500
  }
}
```

#### 8. Create Special Mission (Admin)
```
POST /api/admin/missions
```
**Request Body**:
```json
{
  "type": "special",
  "title": "string",
  "description": "string",
  "difficulty": "easy|medium|hard",
  "target": 10,
  "reward": {
    "xp": 500,
    "coins": 300,
    "achievementId": "uuid"
  },
  "eventName": "Halloween 2025",
  "startDate": "2025-10-28T00:00:00Z",
  "endDate": "2025-10-31T23:59:59Z"
}
```
**Response**: 201 Created
**Auth**: Admin role required

### Cron Job Configuration

#### Daily Mission Renewal
- **Schedule**: `0 0 * * *` (Every day at midnight)
- **Timezone**: UTC (configurable)
- **Lock Key**: `cron:daily-mission-renewal`
- **Lock TTL**: 10 minutes
- **Function**: `renewDailyMissions()`

#### Weekly Mission Renewal
- **Schedule**: `0 0 * * 1` (Every Monday at midnight)
- **Timezone**: UTC (configurable)
- **Lock Key**: `cron:weekly-mission-renewal`
- **Lock TTL**: 15 minutes
- **Function**: `renewWeeklyMissions()`

### Frontend Components Available
- `MissionCard` - Mission display card
- `MissionProgressBar` - Progress indicator
- `MissionRewardDisplay` - Show rewards
- `MissionHistoryList` - Past missions
- `MissionCompletionModal` - Celebration popup

### Mission Generation Algorithm
1. Query user's recent missions (avoid duplicates)
2. Query user's level and progress (appropriate difficulty)
3. Select mission pool based on difficulty distribution:
   - Daily: 60% Easy, 30% Medium, 10% Hard
   - Weekly: 40% Easy, 40% Medium, 20% Hard
4. Randomly select missions from pool
5. Ensure variety (different types)
6. Create user_missions records
7. Set expiration timestamps

---

## Feature 4: Notifications System

### Overview
Real-time notification system using WebSocket (Socket.IO) to deliver instant notifications for achievements, friend requests, guild invitations, mission completions, and system events.

### User Story
**US-008-04**: As a user, I want to receive real-time notifications so that I'm immediately informed of important events.

### Capabilities
- Real-time notification delivery (<500ms latency)
- Multiple notification types
- Notification history with pagination
- Mark notifications as read/unread
- Delete notifications
- Notification preferences configuration
- Unread count badge
- WebSocket reconnection handling
- Push notification infrastructure (preparation)

### Notification Types

#### 1. Achievement Notifications
- Achievement unlocked
- Achievement milestone reached
- New achievement available

#### 2. Friend Notifications
- Friend request received
- Friend request accepted
- Friend milestone (e.g., friend completed achievement)
- Friend online status

#### 3. Guild Notifications
- Guild invitation received
- Guild member joined
- Guild challenge started
- Guild challenge completed
- Guild level up
- Guild achievement unlocked

#### 4. Mission Notifications
- New daily missions available
- New weekly missions available
- Mission completed
- Mission about to expire

#### 5. System Notifications
- Welcome message
- System updates
- Maintenance notifications
- Special events

### User Flows

#### 1. Receive Real-time Notification
1. User has active WebSocket connection
2. Event occurs (e.g., friend request sent)
3. Backend creates notification record
4. Backend emits `notification:new` event via Socket.IO
5. Frontend receives event
6. Notification appears in UI (toast/dropdown)
7. Unread count increments
8. Optional: Play sound/vibration

#### 2. View Notification History
1. User clicks notification bell icon
2. Dropdown opens with recent notifications (10)
3. User can click "View All" for full history
4. Pagination loads more notifications
5. Clicking notification marks as read
6. User can delete individual notifications

#### 3. Configure Notification Preferences
1. User opens notification settings
2. User toggles notification types on/off:
   - Achievements: ON/OFF
   - Friends: ON/OFF
   - Guilds: ON/OFF
   - Missions: ON/OFF
   - System: ON/OFF
3. User configures delivery methods:
   - In-app: ON/OFF
   - Email: ON/OFF (future)
   - Push: ON/OFF (future)
4. User sets quiet hours (optional)
5. Preferences saved and applied immediately

### API Endpoints (6)

#### 1. Get Notification History
```
GET /api/notifications?page=1&limit=20&status=unread
```
**Query Parameters**:
- `page`: Page number (default: 1)
- `limit`: Results per page (default: 20)
- `status`: all|read|unread (default: all)
- `type`: Filter by notification type (optional)

**Response**: 200 OK
```json
{
  "notifications": [
    {
      "id": "uuid",
      "type": "friend_request",
      "title": "New friend request",
      "message": "John Doe sent you a friend request",
      "data": {
        "userId": "uuid",
        "username": "johndoe",
        "profilePicture": "url"
      },
      "status": "unread",
      "createdAt": "2025-10-28T10:00:00Z"
    }
  ],
  "total": 45,
  "unreadCount": 8,
  "page": 1
}
```

#### 2. Mark Notification as Read
```
PUT /api/notifications/:notificationId/read
```
**Response**: 200 OK

#### 3. Mark All Notifications as Read
```
PUT /api/notifications/read-all
```
**Response**: 200 OK
```json
{
  "markedAsRead": 8
}
```

#### 4. Delete Notification
```
DELETE /api/notifications/:notificationId
```
**Response**: 204 No Content

#### 5. Get Notification Preferences
```
GET /api/notifications/preferences
```
**Response**: 200 OK
```json
{
  "preferences": {
    "achievements": {
      "inApp": true,
      "email": false,
      "push": false
    },
    "friends": {
      "inApp": true,
      "email": false,
      "push": true
    },
    "guilds": {
      "inApp": true,
      "email": true,
      "push": true
    },
    "missions": {
      "inApp": true,
      "email": false,
      "push": false
    },
    "system": {
      "inApp": true,
      "email": true,
      "push": false
    },
    "quietHours": {
      "enabled": false,
      "start": "22:00",
      "end": "08:00"
    }
  }
}
```

#### 6. Update Notification Preferences
```
PUT /api/notifications/preferences
```
**Request Body**:
```json
{
  "achievements": {
    "inApp": true,
    "email": false,
    "push": false
  },
  "quietHours": {
    "enabled": true,
    "start": "22:00",
    "end": "08:00"
  }
}
```
**Response**: 200 OK

### WebSocket Events

#### Client -> Server Events

##### 1. Connect
```javascript
socket.on('connect', () => {
  console.log('Connected to notification server');
});
```

##### 2. Authenticate
```javascript
socket.emit('authenticate', { token: 'jwt-token' });
```

##### 3. Disconnect
```javascript
socket.on('disconnect', () => {
  console.log('Disconnected from notification server');
});
```

#### Server -> Client Events

##### 1. Notification:New
```javascript
socket.on('notification:new', (notification) => {
  // Display notification in UI
  console.log(notification);
  /*
  {
    id: 'uuid',
    type: 'friend_request',
    title: 'New friend request',
    message: 'John sent you a friend request',
    data: { ... },
    createdAt: '2025-10-28T10:00:00Z'
  }
  */
});
```

##### 2. Notification:Read
```javascript
socket.on('notification:read', (notificationId) => {
  // Update UI to show notification as read
});
```

##### 3. Notification:Delete
```javascript
socket.on('notification:delete', (notificationId) => {
  // Remove notification from UI
});
```

##### 4. Authentication Success
```javascript
socket.on('authenticated', () => {
  console.log('Successfully authenticated');
});
```

##### 5. Authentication Error
```javascript
socket.on('auth_error', (error) => {
  console.error('Authentication failed:', error);
});
```

##### 6. Reconnect
```javascript
socket.on('reconnect', (attemptNumber) => {
  console.log('Reconnected after', attemptNumber, 'attempts');
});
```

### Socket.IO Configuration

#### Server Configuration
```javascript
const io = require('socket.io')(server, {
  cors: {
    origin: process.env.FRONTEND_URL,
    credentials: true
  },
  transports: ['websocket', 'polling'],
  pingTimeout: 60000,
  pingInterval: 25000
});
```

#### Redis Adapter (for scaling)
```javascript
const redisAdapter = require('socket.io-redis');
io.adapter(redisAdapter({
  host: process.env.REDIS_HOST,
  port: process.env.REDIS_PORT
}));
```

#### Client Configuration
```javascript
const socket = io(SOCKET_URL, {
  auth: {
    token: jwtToken
  },
  reconnection: true,
  reconnectionAttempts: 5,
  reconnectionDelay: 1000,
  transports: ['websocket', 'polling']
});
```

### Frontend Components Available
- `NotificationDropdown` - Bell icon with dropdown
- `NotificationItem` - Single notification display
- `NotificationBadge` - Unread count badge
- `NotificationToast` - Real-time toast popup
- `NotificationPreferences` - Settings panel
- `NotificationHistory` - Full history page

### Push Notification Infrastructure (Future)
- Firebase Cloud Messaging (FCM) setup
- Apple Push Notification Service (APNs) setup
- Device token storage
- Platform-specific notification formatting
- Silent notifications for background updates

---

## Feature 5: Activities and Feed

### Overview
Social activity feed displaying friend and guild member activities, including achievements earned, missions completed, guild events, and social interactions. Users can engage with activities through likes and comments.

### User Story
**US-008-05**: As a user, I want to see what my friends and guild members are doing so that I can engage with their activities and stay connected.

### Capabilities
- Activity feed of friends and guild members
- Multiple activity types
- Like activities
- Comment on activities (optional v2)
- Activity filtering by type
- Real-time activity updates via WebSocket
- Pagination and infinite scroll
- Privacy controls for activity visibility
- User-specific activity history

### Activity Types

#### 1. Achievement Activities
- User earned achievement
- User reached achievement milestone
- Guild unlocked collective achievement

#### 2. Mission Activities
- User completed daily mission
- User completed weekly mission
- User completed special event mission

#### 3. Social Activities
- User added new friend
- User joined guild
- User reached friend milestone (10, 25, 50 friends)

#### 4. Level Activities
- User leveled up
- User reached level milestone (10, 25, 50)

#### 5. Guild Activities
- Guild member joined
- Guild challenge started
- Guild challenge completed
- Guild leveled up

### User Flows

#### 1. View Activity Feed
1. User opens activity feed page
2. System loads 20 most recent activities
3. Activities display with:
   - User avatar
   - Activity description
   - Timestamp (relative: "2 hours ago")
   - Like count
   - Like button
4. User scrolls down
5. System loads next 20 activities (infinite scroll)
6. New activities appear at top in real-time

#### 2. Like Activity
1. User sees friend's activity (e.g., "John earned First Steps achievement")
2. User clicks heart/like button
3. System records like
4. Like count increments
5. Button changes to "liked" state
6. Friend receives notification (optional)

#### 3. Filter Activities
1. User opens filter menu
2. User selects activity types to show:
   - [ ] Achievements
   - [ ] Missions
   - [ ] Social
   - [ ] Levels
   - [ ] Guilds
3. User applies filter
4. Feed refreshes showing only selected types

### API Endpoints (5)

#### 1. Get Activity Feed
```
GET /api/activities/feed?page=1&limit=20&types=achievement,mission
```
**Query Parameters**:
- `page`: Page number (default: 1)
- `limit`: Results per page (default: 20, max: 50)
- `types`: Comma-separated activity types (optional)
- `since`: Unix timestamp for real-time updates (optional)

**Response**: 200 OK
```json
{
  "activities": [
    {
      "id": "uuid",
      "type": "achievement_earned",
      "user": {
        "id": "uuid",
        "username": "johndoe",
        "profilePicture": "url",
        "level": 15
      },
      "data": {
        "achievementId": "uuid",
        "achievementName": "First Steps",
        "achievementIcon": "url",
        "achievementRarity": "common"
      },
      "likeCount": 5,
      "isLiked": false,
      "createdAt": "2025-10-28T10:00:00Z"
    },
    {
      "id": "uuid",
      "type": "mission_completed",
      "user": {
        "id": "uuid",
        "username": "janedoe",
        "profilePicture": "url",
        "level": 20
      },
      "data": {
        "missionTitle": "Complete 5 tasks today",
        "difficulty": "easy",
        "reward": {
          "xp": 100,
          "coins": 50
        }
      },
      "likeCount": 2,
      "isLiked": true,
      "createdAt": "2025-10-28T09:45:00Z"
    }
  ],
  "total": 245,
  "page": 1,
  "hasMore": true
}
```

#### 2. Like Activity
```
POST /api/activities/:activityId/like
```
**Response**: 200 OK
```json
{
  "activityId": "uuid",
  "likeCount": 6,
  "isLiked": true
}
```

#### 3. Unlike Activity
```
DELETE /api/activities/:activityId/like
```
**Response**: 200 OK
```json
{
  "activityId": "uuid",
  "likeCount": 5,
  "isLiked": false
}
```

#### 4. Get Activity Likes
```
GET /api/activities/:activityId/likes?page=1&limit=20
```
**Response**: 200 OK
```json
{
  "likes": [
    {
      "user": {
        "id": "uuid",
        "username": "johndoe",
        "profilePicture": "url"
      },
      "likedAt": "2025-10-28T10:15:00Z"
    }
  ],
  "total": 5
}
```

#### 5. Get User Activities
```
GET /api/activities/user/:userId?page=1&limit=20
```
**Response**: 200 OK (similar structure to activity feed)

### Activity Creation Hooks

Activities are automatically created by system events:

#### Achievement Earned
```javascript
// When user earns achievement
await createActivity({
  type: 'achievement_earned',
  userId: user.id,
  data: {
    achievementId: achievement.id,
    achievementName: achievement.name,
    achievementIcon: achievement.icon,
    achievementRarity: achievement.rarity
  }
});
```

#### Mission Completed
```javascript
// When user completes mission
await createActivity({
  type: 'mission_completed',
  userId: user.id,
  data: {
    missionTitle: mission.title,
    difficulty: mission.difficulty,
    reward: mission.reward
  }
});
```

#### Friend Added
```javascript
// When friend request accepted
await createActivity({
  type: 'friend_added',
  userId: user.id,
  data: {
    friendId: friend.id,
    friendUsername: friend.username,
    friendProfilePicture: friend.profilePicture
  }
});
```

#### Guild Joined
```javascript
// When user joins guild
await createActivity({
  type: 'guild_joined',
  userId: user.id,
  data: {
    guildId: guild.id,
    guildName: guild.name,
    guildLogo: guild.logo
  }
});
```

#### Level Up
```javascript
// When user levels up
await createActivity({
  type: 'level_up',
  userId: user.id,
  data: {
    newLevel: user.level,
    previousLevel: user.level - 1
  }
});
```

### Frontend Components Available
- `ActivityFeed` - Main feed container
- `ActivityCard` - Single activity display
- `ActivityLikeButton` - Like button with count
- `ActivityFilterMenu` - Filter by type
- `ActivityInfiniteScroll` - Infinite scroll handler
- `ActivitySkeleton` - Loading skeleton
- `EmptyActivityState` - No activities display

### Privacy Settings

Users can control activity visibility:

| Setting | Description | Default |
|---------|-------------|---------|
| `showAchievements` | Show achievement activities | true |
| `showMissions` | Show mission completions | true |
| `showSocial` | Show friend/guild activities | true |
| `showLevelUps` | Show level up activities | true |
| `visibility` | Who can see (all, friends, guilds, private) | friends |

### Real-time Activity Updates

Activities pushed via WebSocket:

```javascript
socket.on('activity:new', (activity) => {
  // Prepend new activity to feed
  feed.unshift(activity);
  // Show notification "New activity from John"
});
```

### Activity Feed Optimization

#### Database Indexing
- Index on `user_id` for user-specific queries
- Index on `created_at` for chronological sorting
- Composite index on `type` + `created_at` for filtered queries

#### Caching Strategy
- Cache recent activities (5-minute TTL) in Redis
- Key: `activities:feed:{userId}:page:{page}`
- Invalidate cache on new activity creation
- Cache activity counts separately

#### Query Optimization
```sql
-- Efficient activity feed query
SELECT a.*, u.username, u.profile_picture, u.level,
       COUNT(al.id) as like_count,
       EXISTS(SELECT 1 FROM activity_likes WHERE activity_id = a.id AND user_id = ?) as is_liked
FROM activities a
JOIN users u ON a.user_id = u.id
LEFT JOIN activity_likes al ON a.activity_id = al.activity_id
WHERE a.user_id IN (SELECT friend_id FROM friends WHERE user_id = ?)
   OR a.user_id IN (SELECT user_id FROM guild_members WHERE guild_id IN
      (SELECT guild_id FROM guild_members WHERE user_id = ?))
GROUP BY a.id, u.id
ORDER BY a.created_at DESC
LIMIT ? OFFSET ?;
```

---

## API Summary

### Endpoint Count by Feature

| Feature | Endpoints | Percentage |
|---------|-----------|------------|
| Friends | 10 | 23.3% |
| Guilds | 14 | 32.6% |
| Missions | 8 | 18.6% |
| Notifications | 6 | 14.0% |
| Activities | 5 | 11.6% |
| **Total** | **43** | **100%** |

### HTTP Methods Distribution

| Method | Count | Percentage |
|--------|-------|------------|
| GET | 22 | 51.2% |
| POST | 12 | 27.9% |
| PUT | 5 | 11.6% |
| DELETE | 4 | 9.3% |

### Authentication Requirements

All 43 endpoints require JWT authentication via `Authorization: Bearer <token>` header.

### Rate Limiting

| Endpoint Type | Rate Limit | Window |
|---------------|------------|--------|
| Read (GET) | 100 requests | 1 minute |
| Write (POST/PUT) | 30 requests | 1 minute |
| Delete (DELETE) | 10 requests | 1 minute |
| WebSocket connections | 5 connections | Per user |

---

## Social Engagement Mechanics

### Friend Recommendation Algorithm

**Score Calculation**:
```
score = (mutualFriends * 0.5) + (commonAchievements * 0.3) + (sameGuild * 0.2)
```

**Sorting**: Descending by score, limit 10 recommendations

### Guild Challenge Mechanics

**Progress Tracking**:
- Individual contributions tracked
- Aggregate progress calculated in real-time
- Leaderboard updates every 5 minutes

**Reward Distribution**:
- All active members receive full rewards
- Inactive members (>7 days) receive 50% rewards

### Mission Generation Algorithm

**Daily Mission Pool** (by difficulty):
- Easy: Complete 3/5/7 tasks
- Medium: Complete 10 tasks, earn 500 XP
- Hard: Complete 15 tasks, unlock 1 achievement

**Weekly Mission Pool**:
- Easy: Complete 20 tasks, add 2 friends
- Medium: Complete 40 tasks, join guild
- Hard: Complete 60 tasks, reach level milestone

**Selection Logic**:
1. Query user's completed missions (last 7 days)
2. Exclude recently completed mission types
3. Select from pool based on difficulty distribution
4. Ensure variety (different categories)
5. Adjust difficulty based on user level

### Activity Feed Ranking

**Default**: Chronological (newest first)

**Optional**: Engagement-based ranking
```
engagementScore = likeCount * 1.0 + commentCount * 2.0 + recency * 0.5
```

---

## Testing Requirements

### Unit Tests
- All service functions (100% coverage target)
- API endpoint handlers
- WebSocket event handlers
- Cron job functions
- Activity creation hooks

### Integration Tests
- Friend request flow (send -> accept -> friend list)
- Guild creation and member management
- Mission renewal cron jobs
- WebSocket connection and notification delivery
- Activity feed pagination

### Load Tests
- 1000+ concurrent WebSocket connections
- Activity feed with 100,000+ activities
- Cron jobs with 10,000+ users
- Notification delivery at scale

### E2E Tests
- Complete friend flow
- Complete guild flow
- Complete mission flow
- Notification preferences
- Activity feed interaction

---

## Documentation Links

- [System Architecture](./documentacion/sistema-amigos.md)
- [Guild System Details](./documentacion/gremios-equipos.md)
- [Missions & Notifications](./documentacion/misiones-notificaciones.md)
- [API Reference](../../api/social-api.md) (to be created)
- [WebSocket Protocol](../../api/websocket-protocol.md) (to be created)

---

**Document Version**: 1.0
**Last Updated**: 2025-10-28
**Maintained By**: Product Team
