# Contributing to OneGate

Thank you for considering contributing to OneGate! This document outlines the guidelines for contributing to this project.

## 🚀 Getting Started

1. **Fork the repository**
2. **Clone your fork**:
   ```bash
   git clone https://github.com/oguzhandede/onegate.git
   cd onegate
   ```
3. **Install dependencies**:
   ```bash
   flutter pub get
   ```
4. **Run the app**:
   ```bash
   flutter run
   ```

## 📋 Development Workflow

### 1. Create a Branch

Create a feature or bugfix branch:
```bash
git checkout -b feature/your-feature-name
# or
git checkout -b fix/bug-description
```

### 2. Make Changes

- Follow the existing code style and architecture
- Write clean, readable code
- Add comments for complex logic
- Update documentation if needed

### 3. Test Your Changes

```bash
# Run tests
flutter test

# Check formatting
flutter format .

# Run analyzer
flutter analyze
```

### 4. Commit Your Changes

Use clear, descriptive commit messages:
```bash
git commit -m "feat: add category management feature"
git commit -m "fix: resolve URL validation issue"
git commit -m "docs: update README with setup instructions"
```

**Commit Message Format**:
- `feat:` - New feature
- `fix:` - Bug fix
- `docs:` - Documentation changes
- `style:` - Code style changes (formatting, etc.)
- `refactor:` - Code refactoring
- `test:` - Adding or updating tests
- `chore:` - Maintenance tasks

### 5. Push and Create PR

```bash
git push origin feature/your-feature-name
```

Then create a Pull Request on GitHub with:
- Clear title and description
- Screenshots (if UI changes)
- Related issue number (if applicable)

## 🎨 Code Style

### Dart/Flutter Conventions

- Use `lowerCamelCase` for variables and methods
- Use `UpperCamelCase` for classes
- Use `snake_case` for file names
- Follow the [Effective Dart](https://dart.dev/guides/language/effective-dart) guidelines
- Keep lines under 80 characters when possible
- Use `const` constructors whenever possible

### Project Structure

```
lib/
├─ core/           # Infrastructure (theme, storage, utils)
├─ data/           # Data layer (models, repositories)
├─ features/       # Feature modules (UI + controllers)
└─ services/       # Cross-cutting services (webview, etc.)
```

### Widget Guidelines

- Keep widgets small and focused
- Extract reusable widgets to separate files
- Use `ConsumerWidget` for state management (Riverpod)
- Prefer composition over inheritance

### State Management

- Use Riverpod for state management
- Controllers in `features/*/controllers/`
- Use `StateNotifier` for complex state
- Use `FutureProvider` for async data

## 🧪 Testing

- Write unit tests for models and repositories
- Write widget tests for UI components
- Maintain test coverage above 70%

```bash
# Run tests with coverage
flutter test --coverage
```

## 📝 Documentation

- Add DartDoc comments for public APIs
- Update README.md if adding new features
- Update CHANGELOG.md with your changes
- Add examples for complex features

## 🐛 Reporting Bugs

Please use GitHub Issues to report bugs. Include:
- Clear description of the issue
- Steps to reproduce
- Expected vs actual behavior
- Screenshots (if applicable)
- Device/OS information
- Flutter version

## 💡 Suggesting Features

Feature suggestions are welcome! Please:
- Check existing issues first
- Provide clear use case
- Explain why it would be useful
- Consider implementation complexity

## 📜 Code of Conduct

- Be respectful and inclusive
- Provide constructive feedback
- Help others learn and grow
- Follow the project's values: simplicity, performance, user experience

## ✅ Pull Request Checklist

Before submitting a PR, ensure:
- [ ] Code follows project style guidelines
- [ ] Tests pass (`flutter test`)
- [ ] No analyzer warnings (`flutter analyze`)
- [ ] Code is formatted (`flutter format .`)
- [ ] Documentation is updated
- [ ] CHANGELOG.md is updated
- [ ] PR description is clear and complete

## 📞 Questions?

If you have questions:
- Open a GitHub Discussion
- Check existing documentation
- Ask in Issues (with `question` label)

---

Thank you for contributing to OneGate! 🎉
