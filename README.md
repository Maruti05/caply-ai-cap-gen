<div align="center">
  <img src="assets/images/logo.png" alt="Caply" width="128" height="128" />
  <h1 align="center">⚡ CAPLY ⚡</h1>
  <p align="center">
    <b>AI-Powered Social Media Content Engine</b><br />
    <i>Captions · Bios · Quotes · Hashtags — Generated Instantly</i>
  </p>
  <p>
    <a href="https://flutter.dev">
      <img src="https://img.shields.io/badge/Flutter-3.50-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
    </a>
    <a href="https://dart.dev">
      <img src="https://img.shields.io/badge/Dart-3.14-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
    </a>
    <a href="https://groq.com">
      <img src="https://img.shields.io/badge/Groq%20API-GPT--OSS%2020B-F55036?style=for-the-badge&logo=openai&logoColor=white" alt="Groq API" />
    </a>
    <a href="https://pub.dev/packages/provider">
      <img src="https://img.shields.io/badge/State-Provider-764ABC?style=for-the-badge&logo=flutter&logoColor=white" alt="Provider" />
    </a>
    <a href="LICENSE">
      <img src="https://img.shields.io/badge/License-Proprietary-ff69b4?style=for-the-badge" alt="License" />
    </a>
  </p>
  <p>
    <img src="https://img.shields.io/badge/version-1.2.0+10-00E676?style=flat-square" alt="Version" />
    <img src="https://img.shields.io/badge/build-passing-success?style=flat-square" alt="Build" />
    <img src="https://img.shields.io/badge/platform-iOS%20|%20Android%20|%20Web%20|%20macOS-9cf?style=flat-square" alt="Platforms" />
    <img src="https://img.shields.io/badge/Material%20You-3-6750A4?style=flat-square&logo=materialdesign&logoColor=white" alt="Material You" />
  </p>
  <br />
</div>

---

## 🧠 Overview

**Caply** is a next-generation, cross-platform mobile application that leverages **LLM inference at the edge** via the **Groq API** to generate high-quality social media content in real time. No backend infrastructure, no authentication overhead, no data persistence — just pure, distilled AI generation with local state management.

Powered by the **GPT-OSS 20B** (`openai/gpt-oss-20b`) model, Caply delivers sub-second content generation across four content verticals with an adaptive, zero-latency architecture.

---

## 🚀 Features

| Module | Description |
|--------|-------------|
| **📝 Caption Engine** | Context-aware social media captions for Instagram, Twitter, LinkedIn, TikTok, and more |
| **👤 Bio Architect** | Professional, witty, or minimalist bio generation for any platform |
| **💬 Quote Synthesizer** | Categorized inspirational quotes with thematic grouping |
| **🔖 Hashtag Optimizer** | AI-curated hashtag clusters for maximum reach |
| **❤️ Local Vault** | Save, organize, and swipe-to-delete your favorite generations |
| **🎨 Material You** | Dynamic theming with light/dark mode — persisted via `SharedPreferences` |
| **📤 Share & Copy** | Instant clipboard copy and system share sheet integration |
| **🛡️ GDPR Compliant** | Consent management via Google's UMP SDK |

---

## 🏗 Architecture

```mermaid
graph TD
    A[Flutter UI Layer] --> B[Provider State]
    A --> C[Hooks Local State]
    B --> D[ThemeProvider]
    C --> E[AiService]
    E --> F[Groq API / GPT-OSS 20B]
    A --> G[AdMob Service]
    A --> H[Consent Manager]
    D --> I[SharedPreferences]
    style E fill:#4a0,color:#fff
    style F fill:#f50,color:#fff
```

### Design Philosophy

- **💉 Zero Dependencies**: No backend, database, or auth — fully self-contained
- **⚡ Edge Inference**: Direct REST calls to Groq's ultra-low-latency inference engine
- **🔁 Resilient Networking**: Automatic retry logic with exponential backoff
- **📦 Stateless-by-Default**: All ephemeral UI state managed via `flutter_hooks` hooks
- **🎭 Adaptive UI**: Full Material 3 with dynamic color extraction and custom Google Fonts typography (Plus Jakarta Sans + Manrope)

---

## 📁 Project Topology

```
lib/
├── main.dart                         # Entrypoint — dotenv → prefs → consent → AdMob → run
├── core/
│   ├── theme/
│   │   └── app_theme.dart            # M3 light/dark — Google Fonts, custom seed color
│   ├── utils/
│   │   └── ai_service.dart           # Groq API client — retry, JSON/fallback parsing
│   ├── services/
│   │   ├── admob_service.dart        # Singleton — test IDs in dev, production in release
│   │   └── consent_manager.dart      # GDPR consent form via Google UMP
│   ├── providers/
│   │   └── theme_provider.dart       # ChangeNotifier — theme mode persisted in SharedPreferences
│   └── widgets/
│       └── ad_banner_widget.dart     # Adaptive anchored banner with retry
└── features/
    ├── navigation/
    │   └── main_screen.dart          # 4-tab bottom nav + shared axis transitions
    ├── tabs/
    │   ├── caption_tab.dart          # PlatformContentTab — caption specialization
    │   ├── bio_tab.dart              # PlatformContentTab — bio specialization
    │   ├── quote_tab.dart            # Custom tab — quote categories
    │   └── platform_content_tab.dart # Shared platform-selector widget
    ├── input/
    │   └── input_screen.dart         # Prompt + style/emoji/hashtag toggles → AiService
    ├── result/
    │   └── result_screen.dart        # Copy / Share / ❤️-Save — 3 generated options
    ├── saved/
    │   └── saved_screen.dart         # TabBarView — grouped by type, swipe-to-delete
    └── settings/
        └── settings_screen.dart      # Theme toggle, share, rate, privacy policy
```

---

## 🧬 Tech Stack

| Layer | Technology | Purpose |
|-------|-----------|---------|
| **Framework** | Flutter 3.50 + Dart 3.14 | Cross-platform UI |
| **State** | Provider + flutter_hooks | Minimal, composable state |
| **AI** | Groq API (GPT-OSS 20B) | Real-time LLM inference |
| **Storage** | SharedPreferences | Local persistence only |
| **Monetization** | Google AdMob 9.3 | Adaptive banners |
| **Typography** | Google Fonts (Plus Jakarta Sans, Manrope) | Custom type system |
| **Animations** | animations 3.x (Shared Axis Transitions) | Fluid page transitions |
| **Sharing** | share_plus 13.x | Native share sheet |
| **Icons** | Font Awesome 11.x + Material Icons | Comprehensive iconography |
| **Consent** | Google User Messaging Platform | GDPR compliance |

---

## ⚙️ Quick Start

### Prerequisites

- Flutter SDK `3.50` (Dart SDK `^3.14.0`)
- A [Groq API key](https://console.groq.com)

### Setup

```bash
# 1. Clone the repository
git clone https://github.com/your-org/caply.git
cd caply

# 2. Install dependencies
flutter pub get

# 3. Configure environment (never commit the real file)
cp assets/app.env.example assets/app.env
# Edit assets/app.env and set your GROQ_API_KEY

# 4. Run
flutter run
```

### Build

```bash
# Android APK
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web

# macOS
flutter build macos
```

---

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run integration test (requires assets/app.env)
flutter test test/core/utils/ai_service_test.dart
```

> Note: `assets/app.env` is gitignored (copy from `assets/app.env.example`). The `.env` filename is avoided as an app asset because Android's AGP 9 asset merger strips dotfiles from the APK.

---

## 🔮 Development Roadmap

- [ ] **🔄 Multi-model support** — Anthropic, OpenAI fallback chain
- [ ] **🌐 Offline mode** — On-device TFLite generation
- [ ] **📊 Analytics** — Firebase-free privacy-first telemetry
- [ ] **🧩 Plugin system** — Custom prompt templates
- [ ] **🌙 Haptic feedback** — Spatial audio + Taptic Engine integration

---

## 🧑‍💻 Contributing

This is a proprietary project. Internal contributions follow the conventions in [`AGENTS.md`](AGENTS.md) — please adhere to:

- `prefer_const_constructors` / `prefer_final_locals`
- `curly_braces_in_flow_control_structures`
- Run `dart format .` before committing

---

## 📄 License

Proprietary — All rights reserved.

---

<div align="center">
  <sub>Built with ❤️ using Flutter & Groq</sub><br />
  <sub>© 2026 Caply. All rights reserved.</sub>
</div>
