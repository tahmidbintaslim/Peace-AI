# Contributing to Peace AI

Thank you for your interest in contributing to Peace AI! This document provides guidelines for contributing to this project.

## How to Contribute

### Reporting Bugs

If you find a bug, please open an issue with:
- A clear description of the bug
- Steps to reproduce
- Expected vs actual behavior
- Screenshots if applicable
- Your environment details (OS, Flutter version, etc.)

### Suggesting Enhancements

We welcome enhancement suggestions! Please open an issue with:
- A clear description of the enhancement
- Why this enhancement would be useful
- Any implementation ideas you have

### Pull Requests

1. Fork the repository
2. Create a new branch (`git checkout -b feature/your-feature-name`)
3. Make your changes
4. Test your changes thoroughly
5. Commit your changes with clear commit messages
6. Push to your fork
7. Submit a pull request

## Development Setup

### Prerequisites

- Flutter 3.24.5 (as pinned in CI)
- Node 18+ (for `node test/api_check.mjs`)
- Git
- Code editor (VS Code, Android Studio, or IntelliJ IDEA recommended)

### Setting Up Your Development Environment

1. Install Flutter by following the official guide: https://flutter.dev/docs/get-started/install

2. Clone your fork:
```bash
git clone https://github.com/YOUR-USERNAME/Peace-AI.git
cd Peace-AI
```

3. Install dependencies:
```bash
flutter pub get
```

4. Verify your setup:
```bash
flutter doctor
```

5. Run the app:
```bash
flutter run
```

## Code Style

- Follow the official Dart style guide
- Use `flutter analyze` to check for issues
- Format code with `dart format .`
- Ensure all tests pass before submitting

## Testing

### Running Tests

```bash
flutter test
node test/api_check.mjs
```

### Writing Tests

- Write unit tests for new services and models
- Write widget tests for new UI components
- Ensure test coverage for critical functionality

## Islamic Content Guidelines

When adding or modifying Islamic content:

1. **References**: Every text needs its reference (Surah:Verse or Collection, book and number).
2. **Grades**: Give a hadith grade only when the source states one; never add your own.
3. **No rulings**: Do not add text that interprets or rules; point to a scholar instead.
4. **Accuracy**: Double-check Arabic text and translations against the source.

The full Quran and hadith corpus lives in peace-api (Shikhbo-AI repository);
this repository only holds the small offline set in
`lib/services/islamic_knowledge_service.dart`.

## Commit Message Guidelines

- Use clear, descriptive commit messages
- Start with a verb (Add, Fix, Update, Remove, etc.)
- Keep the first line under 50 characters
- Add detailed description if needed

Examples:
```
Add search functionality for Hadith collections
Fix navigation bug in chat screen
Update Quran verse database with new entries
```

## Code Review Process

1. All pull requests will be reviewed by maintainers
2. Address any feedback or requested changes
3. Once approved, your PR will be merged

## Community

- Be respectful and inclusive
- Help others in discussions
- Share knowledge and learn together

## Questions?

If you have questions, feel free to:
- Open an issue
- Start a discussion
- Email the maintainer at tahmidbintaslimrafi@gmail.com

Security issues go by email only; see [SECURITY.md](SECURITY.md).

Thank you for contributing to Peace AI!
