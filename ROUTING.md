# Flutter Routing Guide

This document provides comprehensive documentation for the routing setup in the Cyneox Test application, which uses `go_router` for navigation and state management.

## Table of Contents
- [Overview](#overview)
- [Routing Structure](#routing-structure)
- [Route Types](#route-types)
- [Navigation](#navigation)
- [State Restoration](#state-restoration)
- [Custom Transitions](#custom-transitions)
- [Error Handling](#error-handling)
- [Best Practices](#best-practices)

## Overview

The application uses `go_router` for declarative routing with support for:
- Nested navigation
- Stateful shell routes (for bottom navigation)
- Custom page transitions
- State restoration
- Deep linking

## Routing Structure

### Main Router
- **Entry Point**: `/` (Home/Onboarding)
- **Navigation Shell**: Stateful navigation with bottom tabs
- **Error Handling**: Custom error page for route errors

### Route Branches
1. **Home Branch** (`/`)
   - Main screen with onboarding
   - Accessible to all users

2. **Shopping Branch** (`/shopping`)
   - Shopping section
   - Includes item detail pages (`/shopping/item/:itemId`)

3. **Profile Branch** (`/profile`)
   - User profile section
   - Authentication required

4. **Menu Branch** (`/menu`)
   - Application menu
   - Additional navigation options

## Navigation

### Basic Navigation
```dart
// Navigate to a route
context.go('/shopping');

// Push a route
context.push('/profile');

// Go back
context.pop();
```

### Navigation with Parameters
```dart
// Navigate with path parameters
context.go('/shopping/item/123');

// Navigate with query parameters
context.go('/search?query=shoes');

// Navigate with extra data
context.go('/details', extra: {'id': 123, 'name': 'Product'});
```

### Navigation Helpers
```dart
// Go to shopping item with data
extension NavigationHelper on BuildContext {
  void goToShoppingItem(String itemId, [Map<String, dynamic>? data]) {
    go('/shopping/item/$itemId', extra: data);
  }
  
  // Pop with result
  void popWithResult<T>(T result) {
    Navigator.of(this).pop<T>(result);
  }
  
  // Safe navigation with error handling
  void safeGo(String route) {
    try {
      go(route);
    } catch (e) {
      log('Navigation error: $e');
      // Handle error or redirect to error page
    }
  }
}
```

## State Restoration

### Restoration Scope
- Root router has a `restorationScopeId`
- Each `StatefulShellBranch` has its own `restorationScopeId`
- Individual pages can have `restorationId`

### Implementation
```dart
StatefulShellRoute.indexedStack(
  restorationScopeId: 'mainShell',
  // ...
  branches: [
    StatefulShellBranch(
      restorationScopeId: 'homeBranch',
      // ...
    ),
    // Other branches...
  ],
),
```

## Custom Transitions

### Available Transitions
- `fade`: Fade in/out
- `slideFromRight`: Slide from right
- `slideFromBottom`: Slide from bottom
- `scale`: Scale up/down
- `rotation`: Rotate with scale

### Usage
```dart
_buildPageWithTransition(
  key: state.pageKey,
  child: const MyPage(),
  transitionType: TransitionType.slideFromRight,
  duration: const Duration(milliseconds: 300),
  restorationId: 'myPage',
);
```

## Error Handling

### Error Page
- Shown when a navigation error occurs
- Displays the error message
- Provides a way to navigate back home

### Custom Error Handling
```dart
GoRouter(
  errorBuilder: (context, state) => _ErrorPage(error: state.error.toString()),
  // ...
);
```

## Best Practices

1. **Route Naming**
   - Use kebab-case for path segments
   - Define route names as constants
   - Keep route logic separate from UI

2. **Navigation**
   - Use extension methods for common navigation patterns
   - Handle navigation errors gracefully
   - Use type-safe route parameters

3. **State Management**
   - Use restoration IDs for state preservation
   - Keep route parameters minimal
   - Use `extra` for complex data passing

4. **Performance**
   - Lazy load routes when possible
   - Use `StatefulShellRoute` for tab navigation
   - Implement `AutomaticKeepAliveClientMixin` where needed

5. **Testing**
   - Test all routes
   - Verify state restoration
   - Test deep linking scenarios

## Common Patterns

### Protected Routes
```dart
GoRoute(
  path: '/profile',
  name: 'profile',
  pageBuilder: (context, state) {
    final authState = Provider.of<AuthState>(context);
    if (!authState.isAuthenticated) {
      return _buildPageWithTransition(
        key: state.pageKey,
        child: const LoginScreen(),
      );
    }
    return _buildPageWithTransition(
      key: state.pageKey,
      child: const ProfileScreen(),
    );
  },
),
```

### Deep Linking
```dart
// Handle deep links
final _router = GoRouter(
  // ...
  initialLocation: _getInitialLocation(),
  // ...
);

String _getInitialLocation() {
  // Check for deep links or initial route
  return '/'; // Default to home
}
```

## Troubleshooting

### Common Issues
1. **Route Not Found**
   - Verify route paths are correctly defined
   - Check for typos in route names
   - Ensure parent routes are properly nested

2. **State Not Restored**
   - Verify `restorationScopeId` is set
   - Check for proper `restorationId` on pages
   - Ensure `RestorationMixin` is used in stateful widgets

3. **Navigation Errors**
   - Check for proper context
   - Verify route names/paths
   - Ensure proper error handling is in place
