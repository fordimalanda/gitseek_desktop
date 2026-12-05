# GitSeek Desktop

A beautiful, modern multi-repo dashboard with AI-assisted workflows.

GitSeek allows you to scan multiple local Git repositories, view their diffs, and use AI (DeepSeek, OpenAI, Anthropic, Local) to generate perfect commits, create issues, and manage Pull Requests — all in one stunning interface.

## Features (Roadmap)

- **Multi-Repo Management:** Scan a root folder and access all your Git projects instantly.
- **Beautiful UI:** Built with `shadcn_ui`, Glassmorphism, and smooth animations (`flutter_animate`, `Rive`, `Lottie`).
- **AI-Powered Workflows:**
  - Generate conventional commit messages based on your custom skills.
  - Chat with AI to refine commits, issues, or PRs.
  - Create Issues directly from code analysis.
- **Bring Your Own Key (BYOK):** Use DeepSeek, OpenAI, Claude, or local models (Ollama). Keys are stored securely on your machine.
- **GitHub Integration:** Create and manage Pull Requests and Reviews without leaving the app.

## Tech Stack

- **Framework:** Flutter (Desktop - Windows, macOS, Linux)
- **Architecture:** Clean Architecture + BLoC (Business Logic Component)
- **UI/UX:** Shadcn UI, Material 3 (Custom Theme), Glassmorphism
- **State Management:** `flutter_bloc`
- **Dependency Injection:** `get_it`
- **API Client:** `http`
- **Secure Storage:** `flutter_secure_storage`

## Getting Started

1. Ensure you have Flutter installed (version 3.19 or higher).
2. Clone this repository.
3. Run `flutter pub get` to install dependencies.
4. Run the app on your desktop:
   ```bash
   flutter run -d windows
   # or
   flutter run -d macos
   # or
   flutter run -d linux