# DynamicList

Swift package that builds SwiftUI lists, simple or with sections, with loading, error, search and refresh states. Metro CDMX (`metro-ios`) uses it through a version tag for News, Settings and Help.

## Git

- Commit subjects have no ticket prefix.
- Apps take the package by tag, so a change reaches them only after a new tag. Tagging is a release: ask first.

## Map

- `Sources/DynamicList/Public/`: the API that apps use: builders, configuration, search and default views.
- `Sources/DynamicList/Private/UI/`: the list views and their view models. `Shared/UnifiedDynamicListContent.swift` draws both kinds of list.
- `Sources/DynamicList/Private/Presentation/`: the presenter and its texts, in `en` (default), `es-MX`, `fr` and `pt`.
- `Sources/DynamicList/Documentation/`: guides. They are not part of the build.
- `Tests/DynamicListTests/`: Swift Testing tests.

## Project commands

Run the commands from the repo root.

- Platform: ios
- Build: `swift build`
- Fast tests: `swift test`
- Slow tests: none
- Skip tests for: `README.md`, `AGENTS.md`, `Sources/DynamicList/Documentation/**`
- Format: `base="$(git merge-base main HEAD)" && { git diff --name-only -z --diff-filter=d "$base" -- '*.swift'; git ls-files -z --others --exclude-standard -- '*.swift'; } | xargs -0 ../../scripts/swift-format.sh`
  - It uses Atelier's script, so it works only when the repo is in Atelier's `repositories/`.
- Tickets: none
- CI: github-actions
