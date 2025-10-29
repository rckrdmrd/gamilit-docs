# Sprint 3 - Quick Start Guide

This guide will help you quickly get started with the new gamification features.

---

## 1. Running the Test Suite

The easiest way to verify everything works:

```bash
# Start backend (in another terminal)
cd ../glit-backend
npm run dev

# Start frontend
npm run dev

# Navigate to test page
open http://localhost:5173/gamification-test
```

Click **"Run All Tests"** and verify all tests pass ✅

---

## 2. Viewing New Leaderboards

```bash
# Navigate to new leaderboards page
open http://localhost:5173/new-leaderboard
```

You should see 4 tabs:
- 🏆 Global - Combined score leaderboard
- ⭐ Experience - XP-based ranking
- 💰 ML Coins - Lifetime coins ranking
- 🔥 Streaks - Current streak ranking

---

## 3. Adding Streak Indicator to Your Page

### Compact Version (for headers/navbar)

```typescript
import { StreakIndicator } from '@/features/gamification/components';

function Header() {
  return (
    <nav>
      {/* Your existing nav items */}
      <StreakIndicator variant="compact" />
    </nav>
  );
}
```

### Full Version (for profile/dashboard)

```typescript
import { StreakIndicator } from '@/features/gamification/components';

function ProfilePage() {
  return (
    <div>
      <h1>My Profile</h1>
      <StreakIndicator variant="full" showDetails={true} />
    </div>
  );
}
```

---

## 4. Using New Leaderboards Store

```typescript
import { useNewLeaderboardsStore } from '@/features/gamification/social/store/newLeaderboardsStore';
import { useEffect } from 'react';

function MyComponent() {
  const {
    globalLeaderboard,
    myGlobalRank,
    isLoading,
    fetchAllLeaderboards
  } = useNewLeaderboardsStore();

  useEffect(() => {
    fetchAllLeaderboards();
  }, [fetchAllLeaderboards]);

  if (isLoading) return <div>Loading...</div>;

  return (
    <div>
      <h2>Your Rank: #{myGlobalRank}</h2>
      <ul>
        {globalLeaderboard.map(entry => (
          <li key={entry.userId}>
            {entry.fullName} - {entry.globalScore} pts
          </li>
        ))}
      </ul>
    </div>
  );
}
```

---

## 5. Enhanced CompletionModal Usage

When calling CompletionModal after exercise completion, include new fields:

```typescript
import { CompletionModal } from '@/apps/student/components/exercise';

function ExerciseView() {
  const [completionData, setCompletionData] = useState(null);

  const handleSubmit = async () => {
    // Submit exercise to backend
    const response = await submitExercise(exerciseId, answers);

    // Backend returns:
    // {
    //   score, xpGained, mlCoinsGained,
    //   achievements, rankUp, streakInfo
    // }

    setCompletionData(response);
  };

  return (
    <>
      {/* Your exercise UI */}

      <CompletionModal
        isOpen={!!completionData}
        success={completionData?.score >= passingScore}
        score={completionData?.score}
        maxScore={100}
        xpGained={completionData?.xpGained}
        mlCoinsGained={completionData?.mlCoinsGained}
        timeSpent={timeSpent}
        hintsUsed={hintsUsed}
        moduleId={moduleId}
        exerciseId={exerciseId}
        onClose={() => setCompletionData(null)}
        onRetry={handleRetry}
        // NEW Sprint 2 props:
        achievements={completionData?.achievements}
        rankUp={completionData?.rankUp}
        streakInfo={completionData?.streakInfo}
      />
    </>
  );
}
```

---

## 6. API Endpoints Reference

All new endpoints are under `/api/gamification/leaderboards/`:

| Endpoint | Description |
|----------|-------------|
| `GET /xp?limit=100&offset=0` | Get XP leaderboard |
| `GET /coins?limit=100&offset=0` | Get ML Coins leaderboard |
| `GET /streaks?limit=100&offset=0` | Get Streaks leaderboard |
| `GET /global-view?limit=100&offset=0` | Get Global leaderboard |
| `GET /my-rank/xp` | Get your XP rank |
| `GET /my-rank/coins` | Get your Coins rank |
| `GET /my-rank/streaks` | Get your Streaks rank |
| `GET /my-rank/global` | Get your Global rank |

---

## 7. Testing Individual Features

### Test XP Leaderboard
```typescript
import { getXPLeaderboard } from '@/features/gamification/social/api/socialAPI';

const data = await getXPLeaderboard(10); // Top 10
console.log(data);
```

### Test User Rank
```typescript
import { getMyLeaderboardRank } from '@/features/gamification/social/api/socialAPI';

const { rank } = await getMyLeaderboardRank('global');
console.log(`Your global rank: #${rank}`);
```

### Test Streak Data
```typescript
import { useProgression } from '@/features/gamification/ranks/hooks/useProgression';

const { activityStreak, userProgress } = useProgression();
console.log(`Current streak: ${activityStreak} days`);
console.log(`Max streak: ${userProgress.maxStreak} days`);
```

---

## 8. Common Tasks

### Refresh Leaderboards
```typescript
const { refreshCurrentLeaderboard } = useNewLeaderboardsStore();
await refreshCurrentLeaderboard();
```

### Switch Leaderboard Tab
```typescript
const { setActiveTab } = useNewLeaderboardsStore();
setActiveTab('xp'); // 'xp' | 'coins' | 'streaks' | 'global'
```

### Get Specific Leaderboard
```typescript
const {
  xpLeaderboard,
  coinsLeaderboard,
  streaksLeaderboard,
  globalLeaderboard
} = useNewLeaderboardsStore();
```

---

## 9. Environment Setup

Ensure your `.env` file has:

```bash
VITE_API_URL=http://localhost:3006/api
VITE_USE_MOCK_DATA=false
```

---

## 10. Troubleshooting

### Leaderboards Not Loading?
1. Check backend is running on port 3006
2. Verify `VITE_API_URL` in `.env`
3. Check browser console for errors
4. Visit `/gamification-test` and run tests

### Achievements Not Showing?
1. Verify backend returns `achievements` array in exercise completion response
2. Check achievement format matches interface in `CompletionModal.tsx`
3. Look for console errors

### Streak Indicator Shows 0?
1. Check `userProgress` has `currentStreak` and `maxStreak`
2. Verify progression store is initialized
3. Complete an exercise to trigger streak update

### Tests Failing?
1. Ensure backend is running
2. Check API URL configuration
3. Verify authentication token is valid
4. Check network tab for failed requests

---

## 11. Next Steps

After everything is working:

1. **Add to Routes**: Add NewLeaderboardPage and GamificationTestPage to your router
2. **Integrate StreakIndicator**: Add to header/navbar
3. **Update Exercise Pages**: Pass new props to CompletionModal
4. **Custom Styling**: Adjust colors/spacing to match your brand
5. **Analytics**: Add tracking events for leaderboard views
6. **Notifications**: Add toast notifications for achievements/rank ups

---

## Support

- **Full Documentation**: See `SPRINT_3_IMPLEMENTATION_REPORT.md`
- **Backend API**: Check Sprint 2 documentation
- **Component Props**: See TypeScript interfaces in source files
- **Test Page**: `/gamification-test` for live testing

---

## Quick Links

- **New Leaderboards Page**: `/new-leaderboard`
- **Test Page**: `/gamification-test`
- **API Docs**: `http://localhost:3006/api-docs`
- **Store**: `src/features/gamification/social/store/newLeaderboardsStore.ts`
- **Components**: `src/features/gamification/components/`

---

Happy coding! 🚀
