# 📁 File Structure

This documentation describes the file organization of the `DynamicList` package and how the different components are structured.

## 🏗️ General Structure

```
DynamicList/
├── Sources/
│   └── DynamicList/
│       ├── Public/                    # Public APIs of the package
│       ├── Private/                   # Internal implementations
│       │   ├── UI/                    # User interface components
│       │   │   ├── Dynamic List/      # Components for simple lists
│       │   │   ├── Sectioned Dynamic List/ # Components for sectioned lists
│       │   │   └── Shared/            # Shared components
│       │   ├── Domain/                # Domain logic
│       │   └── Presentation/          # Presentation components
│       ├── Examples/                  # SwiftUI Examples and Previews
│       └── Documentation/             # Project documentation
└── Tests/
    └── DynamicListTests/              # Unit and UI tests
```

## 📋 Public APIs

### 🎯 DynamicListBuilder
Main public API for creating simple dynamic lists.

```
Public/
└── DynamicListBuilder.swift           # Builder pattern for simple lists
```

**Features:**
- Fluent and chainable API
- Support for static and reactive data
- Advanced search configuration
- Complete UI customization
  - Factory methods for common cases

### 📋 SectionedDynamicListBuilder
Public API for creating dynamic lists with sections.

```
Public/
└── SectionedDynamicListBuilder.swift  # Builder pattern for sectioned lists
```

**Features:**
- Fluent API for sectioned lists
- Support for arrays of arrays `[[Item]]`
- Headers and footers per section
- Same functionality as simple lists

### 🔍 SearchConfiguration
Public API for configuring search functionality.

```
Public/
└── SearchConfiguration.swift          # Search configuration builder
```

**Features:**
- Configurable search strategies
- Customizable search behavior
- Integration with both list types

### 🎨 ListStyleType
Public API for list styling options.

```
Public/
└── ListStyleType.swift                # List style configuration
```

**Features:**
- Predefined list styles
- Customizable appearance options

### 🔍 Domain Layer
Public domain components and search system.

```
Public/Domain/
├── Functional.swift                   # Functional utilities
└── Search Engine/
    ├── Searchable.swift               # Protocol for searchable items
    ├── SearchStrategy.swift           # Protocol for search strategies
    └── Search Strategies/
        ├── ExactMatchStrategy.swift   # Exact match search
        ├── PartialMatchStrategy.swift # Partial search (default)
        └── TokenizedMatchStrategy.swift # Token-based search
```

**Features:**
- Multiple search algorithms
- Customizable search behavior
- Easy integration with lists
- Functional programming utilities
- Protocol-based architecture

### 🎨 Default Views
Public default view implementations.

```
Public/Default Views/
├── DefaultRowView.swift               # Default row view
├── DefaultDetailView.swift            # Default detail view
├── DefaultErrorView.swift             # Default error view
├── DefaultSkeletonView.swift          # Default skeleton loading
└── DefaultSectionedSkeletonView.swift # Skeleton for sections
```

**Features:**
- Configurable default views
- Customizable skeleton loading
- Consistent error handling
- Reusable UI across components

## 🔒 Private Implementation

### 🎨 UI Components

#### **Dynamic List**
Components for simple dynamic lists (without sections).

```
UI/Dynamic List/
├── DynamicListViewModel.swift         # ViewModel for simple lists
├── DynamicListViewState.swift         # View states for simple lists
├── DynamicListContent.swift           # Internal list content
└── DynamicListWrapper.swift           # Wrapper with NavigationStack
```

**Features:**
- Simple lists with flat items
- Support for static and reactive data
- Loading, error, and success states
- Integrated pull-to-refresh
- Automatic navigation to details
- Advanced search system

#### **Sectioned Dynamic List**
Components for dynamic lists with sections and headers/footers.

```
UI/Sectioned Dynamic List/
├── SectionedDynamicListViewModel.swift     # ViewModel for sectioned lists
├── SectionedListViewState.swift            # View states for sectioned lists
├── SectionedDynamicListContent.swift       # Internal content for sectioned lists
├── SectionedDynamicListWrapper.swift       # Wrapper with NavigationStack
└── ListSection.swift                       # Data model for sections
```

**Features:**
- Lists organized in sections
- Headers and footers per section
- Support for arrays of arrays `[[Item]]`
- Advanced search system
- Intelligent filtering by section
- Same functionality as simple lists
- Section-specific skeleton loading

#### **Shared Components**
Components shared between both types of lists.

```
UI/Shared/
├── DynamicListViewModelProtocol.swift # Protocol for view models
├── DynamicListViewStateProtocol.swift # Protocol for view states
├── ListStyleModifier.swift            # List style modifiers
├── ListType.swift                     # List type definitions
├── LoadingState.swift                 # Shared loading states
├── ScrollToTopButton.swift            # Scroll to top functionality
├── UnifiedDynamicListContent.swift    # Unified list content
└── View+Extensions.swift              # SwiftUI view extensions
```

**Features:**
- Reusable loading states
- Shared enums and types
- Common logic between components
- View model and view state protocols
- Unified content management
- SwiftUI extensions and utilities

### 🧠 Domain Layer

#### **Search System**
Advanced search system with customizable strategies.

```
Domain/
├── Functional.swift                   # Functional utilities
└── Search Engine/
    ├── Searchable.swift               # Protocol for searchable items
    ├── SearchStrategy.swift           # Protocol for search strategies
    └── Search Strategies/
        ├── ExactMatchStrategy.swift   # Exact match implementation
        ├── PartialMatchStrategy.swift # Partial match implementation
        └── TokenizedMatchStrategy.swift # Tokenized match implementation
```

**Features:**
- `Searchable` protocol for searchable items
- `SearchStrategy` protocol for customizable strategies
- Functional utilities for data processing
- Clear separation between data and search logic
- Extensible for custom strategies

### 🎭 Presentation Layer

#### **Localization**
Support for multiple languages.

```
Presentation/
├── DynamicListPresenter.swift         # Presenter for localization
├── de.lproj/                          # German resources
├── en.lproj/                          # English resources
├── es-MX.lproj/                       # Mexican Spanish resources
├── fr.lproj/                          # French resources
├── it.lproj/                          # Italian resources
├── ja.lproj/                          # Japanese resources
├── pt.lproj/                          # Portuguese resources
└── zh-Hans.lproj/                     # Simplified Chinese resources
```

**Features:**
- Complete package localization
- Support for 8 languages
- Localized texts for errors and UI
- Easy extension to new languages

## 📚 Examples and Previews

SwiftUI examples and previews for development and testing, organized by functionality.

```
Examples/
├── SharedExampleData.swift            # Shared models and sample data
├── BasicListsExample.swift            # Basic lists with static data
├── ReactiveListsExample.swift         # Reactive lists with publishers
├── SectionedListsExample.swift        # Sectioned lists and search
├── ListConfigurationExample.swift     # List configuration and styles
└── AdvancedFeaturesExample.swift      # Advanced features and default views
```

**Features:**
- **Modular organization**: Each example focuses on specific functionality
- **Shared data**: Common models and sample data in `SharedExampleData.swift`
- **Comprehensive coverage**: All DynamicList features demonstrated
- **Real-world patterns**: Practical usage examples
- **SwiftUI previews**: Interactive development and testing
- **TabView navigation**: Multiple examples per preview for easy exploration

## 🧪 Tests

Unit and UI tests.

```
Tests/DynamicListTests/
├── DynamicListViewModelTests.swift    # Unit tests for simple list ViewModels
├── SectionedDynamicListViewModelTests.swift # Unit tests for sectioned list ViewModels
├── SearchViewModelTests.swift         # Tests for search functionality
├── SearchStrategyTests.swift          # Tests for search strategies
├── FunctionalTests.swift              # Functional integration tests
├── DynamicListPresenterTests.swift    # Tests for presentation layer
└── Helpers/
    └── TestItem.swift                 # Test model
```

**Features:**
- Comprehensive test coverage
- Tests organized by functionality
- Helper utilities for testing
- Integration and unit tests

## 🔗 Component Relationships

### Dynamic List Dependencies
```
DynamicListBuilder (Public)
├── DynamicListContent (Private)
├── DynamicListViewModel (Private)
├── DynamicListViewState (Private)
├── DynamicListWrapper (Private)
├── ListConfiguration (Public)
├── LoadingState (Private/Shared)
├── Shared Components (Private/Shared)
└── Default Views (Public)
```

### Sectioned Dynamic List Dependencies
```
SectionedDynamicListBuilder (Public)
├── SectionedDynamicListContent (Private)
├── SectionedDynamicListViewModel (Private)
├── SectionedListViewState (Private)
├── SectionedDynamicListWrapper (Private)
├── ListSection (Public)
├── LoadingState (Private/Shared)
├── Shared Components (Private/Shared)
└── Default Views (Public)
```

### Search System Dependencies
```
SearchConfiguration (Public)
├── Searchable (Public/Domain)
├── SearchStrategy (Public/Domain)
└── Search Strategies (Public/Domain)
```

### Shared Components
```
Shared/
├── LoadingState
│   ├── DynamicList (uses)
│   └── SectionedDynamicList (uses)
├── DynamicListViewModelProtocol
│   ├── DynamicListViewModel (implements)
│   └── SectionedDynamicListViewModel (implements)
├── DynamicListViewStateProtocol
│   ├── DynamicListViewState (implements)
│   └── SectionedListViewState (implements)
├── UnifiedDynamicListContent
│   ├── DynamicList (uses)
│   └── SectionedDynamicList (uses)
└── View+Extensions
    ├── DynamicList (uses)
    └── SectionedDynamicList (uses)

Default Views (Public)/
├── DynamicList (uses)
└── SectionedDynamicList (uses)

Domain (Public)/
├── Searchable
│   ├── DynamicList (uses)
│   └── SearchStrategy (uses)
└── SearchStrategy
    └── DynamicList (uses)
```

## 🎯 Organization Principles

### 1. **Separation of Responsibilities**
- **Public APIs**: Builders, configurations, and default views are publicly exposed
- **Private Implementation**: All internal logic is encapsulated
- **Domain Layer**: Business logic separated from UI
- **UI Components**: Specific components per list type
- **Examples**: Organized by functionality with shared data models

### 2. **Modularity**
- **Independent components**: Each list type has its own components
- **Clear dependencies**: Clear hierarchy of dependencies
- **Easy maintenance**: Isolated changes per component
- **Extensibility**: Easy to add new list types

### 3. **Reusability**
- **Shared components**: LoadingState and Default Views reusable
- **Reusable domain**: Search system independent of UI
- **Flexible configurations**: SearchConfiguration for different use cases

### 4. **Scalability**
- **Prepared architecture**: Structure ready for future extensions
- **Stable APIs**: Well-defined and stable public APIs
- **Complete testing**: Tests organized by functionality
- **Modular examples**: Easy to add new example categories

## 🚀 Benefits of the New Structure

### For Developers
- **Clarity**: Clear separation between public APIs and private implementation
- **Maintenance**: Isolated changes per component and layer
- **Reusability**: Well-defined shared components
- **Testing**: Tests organized by functionality
- **Examples**: Comprehensive examples organized by functionality
- **Learning**: Easy navigation through different features

### For the Project
- **Scalability**: Easy to add new list types and features
- **Performance**: Only import what's necessary
- **Documentation**: Clear and documented structure
- **Quality**: Clear separation of responsibilities

## 📝 Naming Conventions

### Component Files
- `[ComponentName].swift` - Main component
- `[ComponentName]ViewModel.swift` - Component ViewModel
- `[ComponentName]ViewState.swift` - View states
- `[ComponentName]Builder.swift` - Builder pattern
- `[ComponentName]Content.swift` - Internal content
- `[ComponentName]Wrapper.swift` - Wrapper with navigation

### Domain Files
- `[Feature].swift` - Main protocols and types
- `[Feature]Strategy.swift` - Specific strategies
- `[Feature]Configuration.swift` - Configurations

### Test Files
- `[ComponentName]Tests.swift` - UI tests
- `[ComponentName]ViewModelTests.swift` - ViewModel tests
- `[Feature]Tests.swift` - Specific functionality tests

### Example Files
- `[Feature]Example.swift` - Feature-specific examples
- `[Component]Previews.swift` - SwiftUI previews

## 🔒 Access Control

### Public APIs
- `DynamicListBuilder<Item>` - Main builder for simple lists
- `SectionedDynamicListBuilder<Item>` - Builder for sectioned lists
- `SearchConfiguration<Item>` - Search configuration
- `ListConfiguration` - List configuration options
- `ListSection<Item>` - Section model for sectioned lists
- `ListStyleType` - List styling options
- `Searchable` - Protocol for searchable items
- `SearchStrategy` - Protocol for search strategies
- `Functional` - Functional programming utilities
- `PartialMatchStrategy` - Partial search implementation
- `ExactMatchStrategy` - Exact match search implementation
- `TokenizedMatchStrategy` - Token-based search implementation
- `DefaultRowView` - Default row view
- `DefaultDetailView` - Default detail view
- `DefaultErrorView` - Default error view
- `DefaultSkeletonView` - Default skeleton loading
- `DefaultSectionedSkeletonView` - Sectioned skeleton loading

### Private Implementation
- All UI components are marked as `internal`
- ViewModels and ViewStates are `internal`
- Shared components and protocols are `internal`
- View extensions and utilities are `internal`

This structure provides a solid and scalable foundation for the `DynamicList` package, with clear separation of responsibilities and well-defined public APIs.