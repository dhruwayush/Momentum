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
  `Normalize → Classify → Local rules → Gemini AI fallback → Category fallback → Validate`
  Works completely offline out of the box across categories (`study`, `exercise`, `cleaning`, `writing`, `coding`, `communication`, `admin`, `creative`, `personal`).
- **Optional Gemini AI Integration**
  Bring your own Google Gemini API key (`gemini-1.5-flash`) inside the Stats screen to generate tailored micro-actions and smarter "I'm stuck" decompositions. Stored locally on device via `shared_preferences`.
- **2-Minute Start Timer**
  Animated countdown ring with encouraging, low-pressure prompts (`120s` start, with `10 min` and `25 min` continuation options).
- **"I'm Stuck" Cascade**
  If even the starter feels too big, select what's blocking you (*Don't know where to start*, *It's too difficult*, *I'm overwhelmed*, *I'm distracted*, or *I don't feel like doing it*) and Momentum shrinks the action further (up to 5 levels deep).
- **Session History & Starting Stats**
  Tracks total starts, completed/continued starts, continuation rate, and active streak days locally using JSON persistence via `shared_preferences`.
- **Onboarding**
  Quick intro flow to explain the 2-minute starting mindset.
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
- **AI (Optional)**: `google_generative_ai` (`gemini-1.5-flash`)
- **UI & Motion**: `google_fonts`, `flutter_animate`
- **Utilities**: `intl`, `uuid`, `http`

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
├── shared/widgets/       # CountdownRing, MomentumButton, MomentumCard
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

---

## Suggested GitHub Repository Metadata

- **Description**: `A behavioral anti-procrastination Flutter app — you don't need to finish, you only need to start.`
- **Topics**: `flutter`, `dart`, `productivity`, `anti-procrastination`, `riverpod`, `go-router`, `gemini-ai`, `offline-first`
