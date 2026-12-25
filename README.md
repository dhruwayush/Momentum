# Momentum

> **You don't need to finish. You only need to start.**

Momentum is a behavioral anti-procrastination Flutter app built to remove the friction of starting. It is **not** a task manager, calendar, or complex Pomodoro suite — you type what you're avoiding, get one tiny physical first step, and run a 2-minute countdown to build momentum.

---

## Why Momentum?

> *"I know what I need to do, but I can't get myself to begin."*

Traditional productivity apps add friction before you even begin (priorities, deadlines, tags, projects). Momentum flips that around with five principles:

1. **Starting > Planning** — No priority pickers, deadlines, projects, or energy ratings.
2. **One Action Only** — Surfaces the single smallest first barrier, never a full checklist.
3. **Minimum Viable Action** — A concrete physical step you can execute in under 30 seconds.
4. **No Guilt** — Stopping early shows *"That's okay. You started."* instead of failure messaging.
5. **Speed** — Designed to take you from open → task → starter → timer in under 5 seconds.

---

## Core Loop

```text
Avoiding a task
  → Type what you're avoiding
  → Get one tiny physical starter action
  → Start a 2-minute timer
      ├── Stuck? → Pick why → Make the action even smaller (up to 5x cascade)
      └── Started! → Keep going (10 min / 25 min) or finish guilt-free
```

---

## Features

- **Instant Starter Engine (Offline-First)**
  Generates a tiny first action using the pipeline:
  `Normalize → Classify → Local rules → Gemini AI (if set up) → Everyday rules → Category fallback`
  Works completely offline out of the box across categories (`study`, `exercise`, `cleaning`, `writing`, `coding`, `communication`, `admin`, `creative`, `personal`), plus everyday life: going out, sleep, showers, errands, chores and hard conversations.
- **Optional Gemini AI Integration**
  Bring your own Google Gemini API key (`gemini-3.8-flash`) inside the Stats screen to generate tailored micro-actions and smarter "I'm stuck" decompositions. Saving a key checks it straight away, and any Gemini problem is shown under the key field. Stored locally on device via `shared_preferences`.
- **2-Minute Start Timer**
  Animated countdown ring with encouraging, low-pressure prompts (`120s` start, with `10 min` and `25 min` continuation options). It follows the clock, so it stays right while the phone is locked, keeps the screen on while it runs, and plays a sound and vibrates at the end. If the phone is locked or another app is open, a notification tells you instead. A running timer survives Android closing the app. Leaving early still counts as a start.
- **"I'm Stuck" Cascade**
  If even the starter feels too big, select what's blocking you (*it feels too big*, *don't know where to start*, *overwhelmed*, or *too tired*). *It feels too big* shrinks the action step by step (up to 5 levels), starting with a smaller version of the task itself.
- **Start Again**
  Recent tasks are on the home screen, and tapping any session in History starts that task again.
- **Session History & Starting Stats**
  Tracks total starts, time spent, starts per day, continuation rate, and active streak days locally using JSON persistence via `shared_preferences`.
- **Onboarding**
  A one-screen intro to the 2-minute starting mindset, shown the first time the app opens.
- **Dark-First Aesthetic**
  Warm basalt backdrop (`#0C0A09` / `#161311`), ember spark activation accents (`#F97316`), and terra sage calming tones (`#4A7C59`).

---

## Screens

| Screen | Route | Purpose |
| --- | --- | --- |
| **Home** | `/` | Prompt (*"What are you avoiding?"*) + task input + start trigger |
| **Starter** | `/starter` | Shows the smallest physical first step to kick things off |
| **Timer** | `/timer` | Focused countdown ring with an **I'm stuck** escape hatch |
| **Completion** | `/completion` | Celebrate starting; choose to keep going (`10m` / `25m`) or finish |
| **Stuck** | `/stuck` | Identifies friction and decomposes the step into a smaller action |
| **History** | `/history` | Log of past starting sessions |
| **Stats** | `/stats` | Starting metrics, streak, and optional Gemini API key configuration |
| **Onboarding** | `/onboarding` | Introduces the Momentum loop |

---

## Tech Stack

- **Framework**: Flutter (Dart SDK `>=3.0.0 <4.0.0`) — Android & Web ready
- **State Management**: `flutter_riverpod`
- **Navigation**: `go_router`
- **Local Storage**: `shared_preferences` (JSON-encoded tasks & sessions)
- **AI (Optional)**: Gemini REST API via `http` (`gemini-3.8-flash`)
- **Font**: Hanken Grotesk, bundled in `assets/fonts` ([OFL licence](assets/fonts/OFL.txt))

---

## Project Structure

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/        # App identity, timer durations, encouraging copy
│   ├── providers/        # Riverpod app-level providers
│   ├── router/           # GoRouter routes & navigation flow
│   ├── services/         # TimerAlerts (screen on, sound, alarm; see TimerAlarm.kt)
│   ├── storage/          # LocalStorageService (SharedPreferences JSON)
│   ├── theme/            # Colors, typography, spacing, dark theme
│   └── utils/            # String & time helpers
├── engine/
│   ├── ai/               # Optional GeminiService
│   ├── classifier/       # TaskClassifier (rule-based category detection)
│   ├── generator/        # StarterGenerator (offline-first pipeline)
│   ├── personalization/  # PatternEngine
│   ├── rules/            # Built-in starter rules & category fallbacks
│   └── validator/        # StarterValidator
├── features/
│   ├── home/
│   ├── onboarding/
│   ├── starter/
│   ├── timer/            # Timer & Completion screens
│   ├── stuck/
│   ├── history/
│   └── stats/            # Stats & Gemini API key settings
├── shared/widgets/       # CountdownRing, MomentumButton, MomentumCard, SpreadRow
└── types/                # Data models & enums
```

---

## Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (with Dart `>=3.0.0 <4.0.0`)
- An Android emulator/device or Chrome for web

### Run Locally

```bash
git clone https://github.com/dhruwayush/Momentum.git
cd Momentum
flutter pub get
flutter run
```

### Enable Optional Gemini AI

1. Create an API key in [Google AI Studio](https://aistudio.google.com/).
2. Open **Stats** inside the app.
3. Paste your key into the Gemini API Key field and save.

If no key is provided (or you're offline), Momentum automatically falls back to its built-in rule engine.

### Run Tests & Analyzer

```bash
flutter analyze
flutter test
```

### Release Builds

```bash
flutter build apk --release        # APK to install directly
flutter build appbundle --release  # bundle for Google Play
```

Without a release key these are signed with your debug key: fine for your own phone, but Google Play rejects them. To use your own key, create it once:

```bash
keytool -genkey -v -keystore android/upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

Then create `android/key.properties`:

```properties
storeFile=upload.jks
storePassword=your-password
keyAlias=upload
keyPassword=your-password
```

Both files are ignored by git. Keep a backup: updates must be signed with the same key.

Google Play asks why the app uses `USE_EXACT_ALARM`: it is a timer, and the notification has to arrive on time.
