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
      ├── Stuck? → Pick why → Get a smaller step, or a different one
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
- **"Not This" and Your Own Step**
  Turn a step down to get a different one, or write your own. Momentum remembers the step you started with and offers it the next time you enter that task.
- **"I'm Stuck"**
  Say what's blocking you during the timer: *it feels too big* makes the step smaller, *don't know where to start* gives a different one, *overwhelmed* starts with slow breaths, and *too tired* stops without guilt.
- **Start Again in One Tap**
  Recent tasks on the home screen start straight away with the step you used last time. On Android, a home screen widget opens them too.
- **Daily Reminder (Android, Optional)**
  One notification a day at a time you pick. It is off by default, and skipped on days you have already started something.
- **Stats & History**
  Total starts, time spent, starts per day, continuation rate, streak and past sessions, stored only on the device. You can delete one session or all of them.
- **Onboarding**
  Three short pages on how it works, shown the first time the app opens. You can skip them, or open them again from Stats.
- **Dark-First Aesthetic**
  Warm basalt backdrop (`#0C0A09` / `#161311`), ember spark activation accents (`#F97316`), and terra sage calming tones (`#4A7C59`).

---

## Screens

| Screen | Route | Purpose |
| --- | --- | --- |
| **Home** | `/` | Prompt (*"What are you avoiding?"*) + task input + start trigger |
| **Starter** | `/starter` | The first step: start it, shrink it, swap it or write your own |
| **Timer** | `/timer` | Focused countdown ring with an **I'm stuck** escape hatch |
| **Completion** | `/completion` | Celebrate starting; choose to keep going (`10m` / `25m`) or finish |
| **Stats** | `/stats` | Stats, history, daily reminder, and optional Gemini API key |
| **Onboarding** | `/onboarding` | Introduces the Momentum loop |

---

## Website

The product page, [momentum-start.vercel.app](https://momentum-start.vercel.app), is in `website/public` (plain HTML, CSS and JavaScript) and is hosted on Vercel, which uses `website` as its root directory. Its demo runs the app's own suggestion engine. After changing anything in `lib/engine`, compile it again:

```bash
dart compile js -O2 --csp --no-source-maps -o website/public/engine.js website/engine.dart
```

---

## Tech Stack

- **Framework**: Flutter (Dart SDK `>=3.0.0 <4.0.0`) — Android & Web ready
- **State Management**: `flutter_riverpod`
- **Navigation**: `go_router`
- **Local Storage**: `shared_preferences` (JSON-encoded sessions and first steps)
- **AI (Optional)**: Gemini REST API via `http` (`gemini-3.8-flash`)
- **Font**: Hanken Grotesk, bundled in `assets/fonts` ([OFL licence](assets/fonts/OFL.txt))

---

## Project Structure

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/        # App name, timer durations, limits
│   ├── providers/        # Riverpod app-level providers
│   ├── router/           # GoRouter routes & navigation flow
│   ├── services/         # Timer alerts, daily reminder and home screen widget (Android side in Kotlin)
│   ├── storage/          # LocalStorageService (SharedPreferences JSON)
│   ├── theme/            # Colors, typography, spacing, dark theme
│   └── utils/            # String & time helpers
├── engine/
│   ├── ai/               # Optional GeminiService
│   ├── classifier/       # TaskClassifier (rule-based category detection)
│   ├── generator/        # StarterGenerator (offline-first pipeline)
│   ├── rules/            # Built-in steps, alternatives & category fallbacks
│   └── validator/        # StarterValidator
├── features/
│   ├── home/
│   ├── onboarding/
│   ├── starter/
│   ├── timer/            # Timer & Completion screens
│   ├── history/
│   └── stats/            # Stats, history, reminder & Gemini API key settings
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

### iPhone App

The iPhone app is in `ios/`, with a home screen widget. It needs iOS 15 or newer. Building it takes a Mac with Xcode:

```bash
flutter run               # on a simulated iPhone
```

Without a Mac, GitHub does it: the [iPhone app workflow](.github/workflows/ios.yml) builds the app after each change and tests it on a simulated iPhone, with screenshots. Putting it on a real iPhone needs signing with an Apple account, and TestFlight and the App Store need the paid Apple Developer Program.

### Web Version

The app also runs in a browser, at [momentum-start.vercel.app/app](https://momentum-start.vercel.app/app/). iPhone users can add it to their home screen. It has no alarm while the phone is locked, no daily reminder and no widget.

```bash
flutter run -d chrome     # try it
website/build_app.sh      # build it into website/public/app, then commit that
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
