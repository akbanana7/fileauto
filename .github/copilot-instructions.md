
# Code Review Instructions

## General
- Prioritise correctness, maintainability and reliability.
- Identify potential bugs and regressions.
- Avoid suggesting unnecessary refactoring.
- Check error handling and edge cases.
- Flag security vulnerabilities.

## Python
- Follow PEP 8.
- Use type hints where appropriate.
- Avoid circular imports.
- Prefer clear separation of responsibilities.
- Identify potentially unsafe resource handling.

## C++
- Follow modern C++ practices.
- Avoid unnecessary raw pointer ownership.
- Check object lifetimes and memory management.
- Identify undefined behaviour.
- Prefer RAII.

## Qt / QML
- Check QObject ownership and lifetimes.
- Identify incorrect signal-slot connections.
- Check QML/C++ integration.
- Avoid blocking the UI thread.
- Check property bindings and resource management.

## Review behaviour
- Only report actionable issues.
- Explain why an issue matters.
- Suggest a concrete correction.
- Don't report stylistic preferences as bugs.
