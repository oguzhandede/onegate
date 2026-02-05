# Changelog

All notable changes to the OneGate project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Error handling framework with custom exceptions
- Centralized logging service with different log levels
- Enhanced URL validators with comprehensive validation
- Input sanitization for XSS prevention
- Production-ready error reporting hooks

### Changed
- Improved validators with better error messages (Turkish)

### Fixed
- URL validation now properly checks scheme and host

## [1.0.0] - 2025-12-01

### Added
- ✅ Clean Architecture + Modular structure
- ✅ Riverpod state management
- ✅ Hive local storage (offline-first)
- ✅ Multi-language support (TR/EN/DE)
- ✅ Dark/Light/System theme
- ✅ App CRUD operations
- ✅ Search functionality
- ✅ Favorites management
- ✅ Drag-to-reorder apps
- ✅ Edit app dialog
- ✅ Clear all data feature
- ✅ License page
- ✅ WebView integration with cookie persistence

### Features Completed
- Splash screen
- Onboarding page
- Home page with bottom navigation
- App tree page with grid layout
- Add/Edit/Delete apps
- Search apps by name/URL
- Favorites page
- Settings page (theme, language, data management)
- WebView for app opening

### Documentation
- README.md with comprehensive project info
- DESIGN_SPEC.md with UI/UX specifications
- COMPLETED_FEATURES.md with feature list
- projectBase.md with architecture details

[Unreleased]: https://github.com/oguzhandede/onegate/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/oguzhandede/onegate/releases/tag/v1.0.0
