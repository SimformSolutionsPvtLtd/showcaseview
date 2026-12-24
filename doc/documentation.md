# Overview

A Flutter package that allows you to showcase or highlight your widgets step by step, providing 
interactive tutorials for your application's UI.

## Preview
_**For live web demo, visit [ShowcaseView Web Example](https://simformsolutionspvtltd.github.io/showcaseview/)**_

![The example app running on mobile](https://raw.githubusercontent.com/SimformSolutionsPvtLtd/showcaseview/master/preview/showcaseview.gif)

## Features

- Guide user through your app by highlighting specific widget step by step.
- Customize tooltips with titles, descriptions, actions, and styling.
- Handles scrolling the widget into view for showcasing.
- Support for custom tooltip widgets.
- Animation and transition effects for tooltip.
- Options to showcase multiple widget at the same time.

## Key Components

- **ShowcaseView**: The class that manages showcase interactions and various configurations.
- **Showcase**: A widget to be wrapped on the your widget enabling creation of a showcase with 
  the default tooltip.
- **Showcase.withWidget**: A widget to be wrapped on the your widget enabling creation of a 
  custom showcase tooltip.

## Main Use Cases

- App onboarding experiences.
- Feature introduction.
- User guidance through complex interfaces.
- Highlighting new features.

## Installation

```yaml
dependencies:
  showcaseview: <latest-version>
```

## Basic Implementation

```dart
// Import the package
import 'package:showcaseview/showcaseview.dart';

// Register the showcase view
ShowcaseView.register();

// Define global keys for your showcases
GlobalKey _one = GlobalKey();

// Add showcases to widgets
Showcase(
  key: _one,
  title: 'Menu',
  description: 'Click here to see menu options',
  child: Icon(Icons.menu),
),

// Start the showcase
void startShowcase() {
  ShowcaseView.get().startShowCase([_one]);
}

// Dispose the showcase view
ShowcaseView.get().unregister();
```

## Customizations

The package offers extensive customization options for:
- Tooltip appearance and positioning.
- Text styling and alignment.
- Overlay colors and opacity.
- Animation effects and durations.
- Interactive controls.
- Auto-scrolling behavior.
- Tooltip action buttons (previous, next, skip) with customizable styling and positioning.
- Floating action widgets for additional interactive elements during showcases.

# Installation

To use the ShowCaseView package in your Flutter project, follow these steps:

## 1. Add dependency to `pubspec.yaml`

Add the following dependency to your project's `pubspec.yaml` file:

```yaml
dependencies:
  showcaseview: <latest-version>
```

## 2. Install packages

Run the following command to install the package:

```bash
flutter pub get
```

## 3. Import the package

Add the import statement in your Dart files where you want to use ShowCaseView:

```dart
import 'package:showcaseview/showcaseview.dart';
```

Now you're ready to use ShowCaseView in your Flutter application!

# Basic Usage

This guide covers the fundamental implementation of ShowCaseView in your Flutter application.

## Setup ShowCaseView

First, register `ShowcaseView` and optionally add configurations as per your requirements:

```dart
ShowcaseView.register();
```

You can add many more configurations than shown below. For more details, refer to the [API 
Reference](https://pub.dev/documentation/showcaseview/latest/showcaseview/).

```dart
ShowcaseView.register(
  autoPlayDelay: const Duration(seconds: 3),
  semanticEnable: true, // Enable accessibility support globally
  globalFloatingActionWidget: (showcaseContext) => FloatingActionWidget(
    left: 16,
    bottom: 16,
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton(
      onPressed: () => ShowcaseView.get().dismiss(),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xffEE5366),
      ),
      child: const Text(
        'Skip',
        style: TextStyle(
            color: Colors.white,
            fontSize: 15,
          ),
        ),
      ),
    ),
  ),
  globalTooltipActionConfig: const TooltipActionConfig(
    position: TooltipActionPosition.inside,
    alignment: MainAxisAlignment.spaceBetween,
    actionGap: 20,
  ),
  globalTooltipActions: [
    TooltipActionButton(
      type: TooltipDefaultActionType.previous,
      textStyle: const TextStyle(
        color: Colors.white,
      ),
      // Here we don't need previous action for the first showcase widget
      // so we hide this action for the first showcase widget
      hideActionWidgetForShowcase: [_firstShowcaseWidget],
    ),
    TooltipActionButton(
      type: TooltipDefaultActionType.next,
      textStyle: const TextStyle(
        color: Colors.white,
      ),
      // Here we don't need next action for the last showcase widget so we
      // hide this action for the last showcase widget
      hideActionWidgetForShowcase: [_lastShowcaseWidget],
    ),
  ],
);
```

## Define Global Keys

Create global keys for each widget you want to showcase:

```dart
// Define in your widget class
final GlobalKey _one = GlobalKey();
final GlobalKey _two = GlobalKey();
final GlobalKey _three = GlobalKey();
```

## Add Showcase to Widgets

Wrap each target widget with a `Showcase` widget for a showcase with default tooltip:

```dart
Showcase(
  key: _one,
  title: 'Menu',
  description: 'Click here to see menu options',
  child: Icon(
    Icons.menu,
    color: Colors.black45,
  ),
)
```

## Start the Showcase

There are several ways to start the showcase sequence:

### On Button Press

```dart
ElevatedButton(
  child: Text('Start Showcase'),
  onPressed: () {
    ShowcaseView.get().startShowCase([_one, _two, _three]);
  },
)
```

### On Screen Load

To start showcase immediately after the screen loads:

```dart
@override
void initState() {
  super.initState();
  // Delayed execution to ensure the UI is fully rendered
  WidgetsBinding.instance.addPostFrameCallback(
    (_) => ShowcaseView.get().startShowCase([_one, _two, _three]),
  );
}
```

### After Animation

If your UI has animations, you can start the showcase after they complete:

```dart
WidgetsBinding.instance.addPostFrameCallback(
  (_) => ShowcaseView.get().startShowCase(
    [_one, _two, _three], 
    delay: Duration(milliseconds: 500),
  ),
);
```

### Dispose ShowcaseView

When you no longer need the showcase view, unregister it:

```dart
ShowcaseView.get().unregister();
```

## Example

Here's a complete basic example:

```dart
import 'package:material_ui/material_ui.dart';
import 'package:showcaseview/showcaseview.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ShowCase Example',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage();

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final GlobalKey _one = GlobalKey();
  final GlobalKey _two = GlobalKey();

  @override
  void initState() {
    super.initState();
    // Register the showcase view
    ShowcaseView.register();

    // Start showcase after the screen is rendered to ensure internal initialization.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => ShowcaseView.get().startShowCase([_one, _two]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ShowCase Example'),
        leading: Showcase(
          key: _one,
          title: 'Menu',
          description: 'Click here to see menu options',
          child: Icon(Icons.menu),
        ),
      ),
      floatingActionButton: Showcase(
        key: _two,
        title: 'Add',
        description: 'Click here to add new items',
        child: FloatingActionButton(
          onPressed: () {},
          child: Icon(Icons.add),
        ),
      ),
      body: Center(
        child: Text('ShowCase Example'),
      ),
    );
  }
  
  @override
  void dispose() {
    // Unregister the showcase view
    ShowcaseView.get().unregister();
    super.dispose();
  }
}
```

# Advanced Usage

This guide covers more advance features and customizations of the ShowCaseView package.

## Auto Play

Enable auto play to automatically advance through showcases:

```dart
ShowcaseView.register(
  autoPlay: true,
  autoPlayDelay: Duration(milliseconds: 3000),
  enableAutoPlayLock: true,
)
```

## Auto Scrolling

Enable auto scrolling to automatically bring off-screen showcase widgets into view:

```dart
ShowcaseView.register(
  enableAutoScroll: true,
  scrollDuration: Duration(milliseconds: 500),
)
```

> **Note:** Auto-scroll does not work with multi-showcase, and in order to scroll to a widget it 
> needs to be attached with widget tree.
>
> If you are using a scrollview that renders widgets on demand like ListView.builder, it is 
> possible that the widget to be showcased is not attached to the widget tree leaving flutter 
> unable to scroll to that widget.
>
> In such cases, you can assign a ScrollController to that scrollview and manually scroll to 
> the position where showcase widget gets rendered. You can add code for that in the onStart 
> parameter of the ShowcaseView.register as shown below.

Example:
```dart
final _controller = ScrollController();

ShowcaseView.register(
  onStart: (index, key) {
    if(index == 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Scroll to approximate position of the showcase widget
        _controller.jumpTo(1000);
      });
    }
  },
),

// In your ListView:
ListView.builder(
  controller: _controller,
  itemCount: 100,
  itemBuilder: (context, index) {
    // Your list items
  },
)
```

## Multi-Showcase View

To show multiple showcases simultaneously, use the same key for multiple showcase widgets:

```dart
// Both will be displayed at the same time
Showcase(
  key: _multiKey,
  title: 'First Widget',
  description: 'This is the first widget',
  child: Icon(Icons.star),
),

Showcase(
  key: _multiKey,
  title: 'Second Widget',
  description: 'This is the second widget',
  child: Icon(Icons.favorite),
),
```

> **Note:** Auto-scroll does not work with multi-showcase, and properties of the first 
> initialized showcase are used for common settings like barrier tap and colors.


## Custom Tooltip Widget

Use `Showcase.withWidget` to create a completely custom tooltip:

```dart
Showcase.withWidget(
  key: _customKey,
  targetShapeBorder: CircleBorder(),
  container: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Text('Custom Tooltip', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      SizedBox(height: 5),
      Text('This is a completely custom tooltip widget', style: TextStyle(color: Colors.white)),
    ],
  ),
  child: Icon(Icons.star),
)
```

## Tooltip Actions

Add action buttons to tooltips:

```dart
Showcase(
  key: _actionKey,
  title: 'With Actions',
  description: 'This showcase has action buttons',
  tooltipActions: [
    TooltipActionButton(
      type: TooltipDefaultActionType.previous,
      backgroundColor: Colors.blue,
      textStyle: TextStyle(color: Colors.white),
      name: 'Previous',
    ),
    TooltipActionButton(
      type: TooltipDefaultActionType.next,
      backgroundColor: Colors.green,
      textStyle: TextStyle(color: Colors.white),
      name: 'Next',
    ),
    TooltipActionButton(
      type: TooltipDefaultActionType.skip,
      backgroundColor: Colors.red,
      textStyle: TextStyle(color: Colors.white),
      name: 'Skip',
    ),
  ],
  tooltipActionConfig: TooltipActionConfig(
    alignment: MainAxisAlignment.spaceEvenly,
    position: TooltipActionPosition.outside,
  ),
  child: MyWidget(),
)
```

## Custom Floating Action Widget

Add a floating action widget that appears during showcases:

```dart
Showcase(
  key: _floatingKey,
  title: 'With Floating Widget',
  description: 'This showcase has a floating widget',
  floatingActionWidget: FloatingActionWidget(
    bottom: 20,
    right: 20,
    child: ElevatedButton(
      onPressed: () {
        // Custom action
      },
      child: Text('Custom Action'),
    ),
  ),
  child: MyWidget(),
)
```

## Advanced Styling

Customize the appearance of showcases:

```dart
Showcase(
  key: _styleKey,
  title: 'Styled Showcase',
  description: 'This showcase has custom styling',
  titleTextStyle: TextStyle(
    color: Colors.red,
    fontSize: 20,
    fontWeight: FontWeight.bold,
  ),
  descTextStyle: TextStyle(
    color: Colors.green,
    fontSize: 16,
    fontStyle: FontStyle.italic,
  ),
  tooltipBackgroundColor: Colors.black87,
  targetPadding: EdgeInsets.all(8),
  targetBorderRadius: BorderRadius.circular(8),
  tooltipBorderRadius: BorderRadius.circular(16),
  child: MyWidget(),
)
```

## Showcase Control Methods

Programmatically control the showcase flow:

```dart
// Navigate to next showcase
ShowcaseView.get().next();

// Navigate to previous showcase
ShowcaseView.get().previous();

// Dismiss all showcases
ShowcaseView.get().dismiss();
```

### Detecting Whether a Target Is Rendered

Since 5.x.x, the `GlobalKey` passed to a `Showcase` is used only as a registry
identifier and is no longer attached to the widget element. As a result,
`key.currentContext` / `key.currentWidget` can no longer be used to detect
whether a target widget is currently built (this worked in 4.x.x).

Use `isTargetRendered` instead to check whether a showcase target exists before
advancing — for example, to avoid stepping through targets that are not present
in the widget tree:

```dart
final showcaseView = ShowcaseView.get();

if (showcaseView.isTargetRendered(nextKey)) {
  showcaseView.next();
} else {
  // The next target is not rendered yet — handle it (e.g. dismiss or wait).
  showcaseView.dismiss();
}
```

> Note: `isTargetRendered` reports whether the `Showcase` for the given key is
> currently mounted in the widget tree, not whether it is visible on screen.
> If you only want missing targets to be skipped automatically while the
> showcase advances, use the `skipIfTargetNotPresent` parameter instead.

## Event Callbacks

Handle showcase events:

```dart
ShowcaseView.register(
  onStart: (index, key) {
    print('Started showcase $index');
  },
  onComplete: (index, key) {
    print('Completed showcase $index');
  },
  onFinish: () {
    print('All showcases completed');
  },
  onDismiss: (reason) {
    print('Showcase dismissed because: $reason');
  },
)
```

### Dynamic Callbacks

You can also add and remove event callbacks dynamically at runtime. This is particularly useful when you need to register callbacks from widgets deeper in the tree or when using named scopes.

#### OnStart Callback

Add or remove callbacks that trigger when each showcase step starts:

```dart
// Add a callback for when each showcase step starts
ShowcaseView.get().addOnStartCallback((index, key) {
  print('Showcase step $index started with key: $key');
  // Perform custom actions here
});

// Remove a previously added callback
ShowcaseView.get().removeOnStartCallback(callbackFunction);
```

**Example with named scope:**

```dart
ShowcaseView.getNamed('profile').addOnStartCallback((index, key) {
  print('Profile showcase started at step $index');
});
```

#### OnComplete Callback

Add or remove callbacks that trigger when each showcase step completes:

```dart
// Add a callback for when each showcase step completes
ShowcaseView.get().addOnCompleteCallback((index, key) {
  print('Showcase step $index completed with key: $key');
  // Perform custom actions here
});

// Remove a previously added callback
ShowcaseView.get().removeOnCompleteCallback(callbackFunction);
```

**Example with named scope:**

```dart
ShowcaseView.getNamed('profile').addOnCompleteCallback((index, key) {
  print('Profile showcase completed at step $index');
});
```

#### OnFinish Callback

Add or remove callbacks that trigger when the entire showcase tour is finished:

```dart
// Add a callback for when the showcase tour is finished
ShowcaseView.get().addOnFinishCallback(() {
  print('Showcase tour finished');
  // Perform custom actions here
});

// Remove a previously added callback
ShowcaseView.get().removeOnFinishCallback(callbackFunction);
```

**Example with named scope:**

```dart
ShowcaseView.getNamed('profile').addOnFinishCallback(() {
  print('Profile showcase tour finished');
});
```

#### OnDismiss Callback

Add or remove callbacks that trigger when the showcase is dismissed:

```dart
// Add a callback for when the showcase tour is dismissed
ShowcaseView.get().addOnDismissCallback((reason) {
  print('Showcase dismissed because: $reason');
  // Perform custom actions here
});

// Remove a previously added callback
ShowcaseView.get().removeOnDismissCallback(callbackFunction);
```

**Example with named scope:**

```dart
ShowcaseView.getNamed('profile').addOnDismissCallback((reason) {
  print('Profile showcase dismissed because: $reason');
});
```

## Overriding Showcase View Configuration

You can set global configurations for all showcases in your app by using ShowcaseView.register()
and when you want to override that configuration then you can register a new set of 
configurations by giving an unique scope name while registering. 

Let's say you want a specific configuration for your entire app so you register it as follow:

```dart
ShowcaseView.register(
  // appropriate configurations
)
```
Here, when you don't specify a scope name, a default scope name will be used internally. Now, if 
you would prefer an another set of configuration just for the profile module, then you can 
utilise the scope parameter of ShowcaseView.register() and register another set of configurations
when user navigates to profile screen and unregister it when you want the other configuration set to
be used. An example would be as follow:

```dart
ShowcaseView.register(
  scope: 'profile',
  // other configurations
)
```

When a scope name is provided, all the operations like startShowCase, dismiss, etc. should be 
performed using that scope name, i.e.

```dart
  ShowcaseView.getNamed('profile').startShowCase([_one, _two, _three]);
```

> If multiple scopes are registered with same name then the last registering scope would be 
> consider valid and the rest would be overrode by the last one.

## Explicit Scope Assignment with `scope`

By default, `Showcase` widgets use the currently active scope. However, you can explicitly 
assign a `Showcase` widget to a specific scope using the `scope` parameter. This is 
particularly useful when you need to ensure a widget belongs to a specific scope regardless 
of which scope is currently active.

```dart
Showcase(
  key: _profileKey,
  scope: 'profile',
  title: 'Profile',
  description: 'Your profile information',
  child: Icon(Icons.person),
),
```

This approach is helpful in scenarios with multiple active scopes in the same widget tree, 
ensuring each `Showcase` widget targets the correct scope without relying on global state 
changes.

# Migration Guides

This document provides guidance for migrating between different versions of the ShowCaseView package.

## Migration guide for release 6.0.0

The 6.0.0 release uses the standalone `material_ui` and `cupertino_ui` packages instead of the
deprecated Material and Cupertino libraries in the Flutter SDK. The showcaseview API is unchanged.

1. Upgrade to Flutter 3.47.0 (Dart 3.13.0) or later.
2. If your app depends on `intl`, allow version 0.20.3 or later.
3. Migrate your app to `material_ui` and `cupertino_ui`:

   ```bash
   dart fix --apply --code=migrate_design_widgets
   ```

### Which case are you?

In this guide, "legacy" means widgets from `package:flutter/material.dart` or
`package:flutter/cupertino.dart`.

| Your app uses | Your tooltip content | What to do |
|---|---|---|
| `material_ui` or `cupertino_ui` | Default tooltip, or widgets from these packages | Nothing else, but see the `CupertinoApp` note below |
| `material_ui` or `cupertino_ui` | A legacy widget, for example from a package that has not migrated | See [App migrated, but a package is not](#app-migrated-but-a-package-is-not) |
| Legacy widgets | Anything | Stay on showcaseview 5.x, or see [App not migrated yet](#app-not-migrated-yet) |

If your app uses `CupertinoApp` and your tooltip content includes `material_ui` widgets such as
`TextField`, also set `localizationsDelegates: GlobalMaterialLocalizations.delegates` on the
`CupertinoApp`. Otherwise they throw "No MaterialLocalizations found".

The deprecated `ShowCaseWidget` still works in 6.0.0. It will be removed in 7.0.0, so we recommend
moving to `ShowcaseView`, as described in the
[5.x.x migration guide](#migration-guide-for-release-5xx).

### App migrated, but a package is not

This is for apps that use `material_ui` but show a widget from another package that still uses
`package:flutter/material.dart`. Do both of these:

1. Add `MaterialUiCompatibilityBridge` to your app. This fixes "No MaterialLocalizations found".
2. Wrap the tooltip content in the legacy `Material` widget. This fixes "No Material widget found".

```dart
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:material_ui/material_ui.dart';

MaterialApp(
  // ignore: deprecated_member_use
  builder: (context, child) => MaterialUiCompatibilityBridge(child: child!),
  home: MyPage(),
)

Showcase.withWidget(
  key: _customKey,
  container: legacy.Material(
    type: legacy.MaterialType.transparency,
    child: WidgetFromLegacyPackage(),
  ),
  child: Icon(Icons.star),
)
```

The bridge and the legacy import are both marked as deprecated because they are meant to be temporary,
so the `ignore` comments are expected. Once that other package releases a version that uses
`material_ui`, update to it and remove the bridge, the wrapper and the legacy import.

If the content only uses legacy Cupertino widgets, use `CupertinoUiCompatibilityBridge` from
`cupertino_ui` instead. It does not need the `Material` wrapper.

### App not migrated yet

We recommend staying on showcaseview 5.x until your app is migrated. If you use 6.0.0 anyway:

- **Set tooltip styles yourself.** showcaseview cannot read your app's theme, so it uses default text
  styles and button colors. Use `titleTextStyle`, `descTextStyle` and
  `TooltipActionButton.backgroundColor` to change them.
- **Wrap custom content in `Material`.** Otherwise widgets such as `InkWell`, `ListTile` and
  `TextField` throw "No Material widget found" inside `Showcase.withWidget`,
  `FloatingActionWidget` or `TooltipActionButton.custom`.

  ```dart
  import 'package:flutter/material.dart';

  Showcase.withWidget(
    key: _customKey,
    container: Material(
      type: MaterialType.transparency,
      child: InkWell(onTap: () {}, child: Text('Custom Tooltip')),
    ),
    child: Icon(Icons.star),
  )
  ```

`MaterialUiCompatibilityBridge` does not help in this case. It only works in apps that use
`material_ui`.

### More information

See the [Flutter migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui)
for details.

## Migration guide for release 5.x.x

The 5.x.x release removes the dependency on `BuildContext` for controlling showcases and introduces an explicit registration lifecycle. Instead of calling methods via `ShowCaseWidget.of(context)`, you can now register once and control showcases through `ShowcaseView.get()`.

Find more examples at [basic](#basic-usage) and [advance](#advanced-usage) usage.

### Before (pre-5.0.0)

```dart
import 'package:flutter/material.dart';
import 'package:showcaseview/showcaseview.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ShowCaseWidget(
        // Prior to 5.x.x, you wrapped your page with ShowCaseWidget
        builder: (context) => const MyPage(),
      ),
    );
  }
}

class MyPage extends StatefulWidget {
  const MyPage({super.key});
  @override
  State<MyPage> createState() => MyPageState();
}

class MyPageState extends State<MyPage> {
  final _one = GlobalKey();
  final _two = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Context-based control
      ShowCaseWidget.of(context).startShowCase([_one, _two]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Legacy ShowCase Usage')),
      body: Center(
        child: Showcase(
          key: _one,
          title: 'Legacy',
          description: 'Context-based control via ShowCaseWidget.of(context)',
          child: const Icon(Icons.info),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onClose,
        child: const Icon(Icons.close),
      ),
    );
  }

  void onClose() {
    ShowCaseWidget.of(context).dismiss();
  }
}
```

### After (5.0.0+)

> **Note:** From 6.0.0, import `package:material_ui/material_ui.dart` instead of
> `package:flutter/material.dart`.

```dart
import 'package:flutter/material.dart';
import 'package:showcaseview/showcaseview.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const MyPage(),
    );
  }
}

class MyPage extends StatefulWidget {
  const MyPage({super.key});
  @override
  State<MyPage> createState() => MyPageState();
}

class MyPageState extends State<MyPage> {
  final _one = GlobalKey();
  final _two = GlobalKey();

  @override
  void initState() {
    super.initState();
    // Register once and (optionally) provide global configs
    ShowcaseView.register(
      autoPlayDelay: const Duration(seconds: 3),
      onStart: (index, key) => debugPrint('Started $index'),
      onComplete: (index, key) => debugPrint('Completed $index'),
    );

    // Start after the first frame to ensure layout is ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ShowcaseView.get().startShowCase([_one, _two]);
    });
  }

  @override
  void dispose() {
    // Always unregister to clean up
    ShowcaseView.get().unregister();
    super.dispose();
  }

  void onClose() {
    ShowcaseView.get().dismiss();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Showcase(
            key: _one,
            description: 'First step',
            child: const Text('One'),
          ),
          Showcase(
            key: _two,
            description: 'Second step',
            child: const Text('Two'),
          ),
        ],
      ),
    );
  }
}
```

## Migration guide for release 4.0.0

The 4.0.0 release includes changes to parameter names to better reflect their purpose and behavior.

### Parameter Renaming

The parameters `titleAlignment` and `descriptionAlignment` have been renamed to `titleTextAlign` 
and `descriptionTextAlign` to correspond more accurately with the TextAlign property. The 
original parameter names `titleAlignment` and `descriptionAlignment` are now reserved for widget 
alignment.

#### Before (Pre-4.0.0):

```dart
Showcase(
  titleAlignment: TextAlign.center,
  descriptionAlignment: TextAlign.center,
),
```

#### After (4.0.0+):

```dart
Showcase(
  titleTextAlign: TextAlign.center,
  descriptionTextAlign: TextAlign.center,
),
```

## Migration guide for release 3.0.0

The 3.0.0 release simplified the API by removing the need for a Builder widget in the ShowCaseWidget.

### Builder Widget Removal

The `ShowCaseWidget` no longer requires a `Builder` widget and instead accepts a builder 
function directly.

#### Before (Pre-3.0.0):

```dart
ShowCaseWidget(
  builder: Builder(
    builder: (context) => SomeWidget()
  ),
),
```

#### After (3.0.0+):

```dart
ShowCaseWidget(
  builder: (context) => SomeWidget(),
),
```

## Breaking Changes History

### 6.0.0
- Migrated to the `material_ui` and `cupertino_ui` packages
- Raised the minimum versions to Flutter 3.47.0 and Dart 3.13.0

### 5.0.0
- Replaced `ShowCaseWidget.of(context)` with `ShowcaseView.register()` and `ShowcaseView.get()`

### 4.0.0
- Renamed `titleAlignment` to `titleTextAlign`
- Renamed `descriptionAlignment` to `descriptionTextAlign`

### 3.0.0
- Removed Builder widget from `ShowCaseWidget`
- Changed builder property to accept a function directly

For a complete list of changes and new features in each version, please refer to the [release 
notes](https://github.com/SimformSolutionsPvtLtd/showcaseview/releases) on GitHub.

# Contributors

These are the main contributors who have helped shape the ShowCaseView package.

## Main Contributors

| ![img](https://avatars.githubusercontent.com/u/25323183?v=4&s=200) | ![img](https://avatars.githubusercontent.com/u/81063988?v=4&s=200) | ![img](https://avatars.githubusercontent.com/u/41247722?v=4&s=200) | 
|:------------------------------------------------------------------:|:------------------------------------------------------------------:|:------------------------------------------------------------------:|
|           [Vatsal Tanna](https://github.com/vatsaltanna)           |           [Sahil Totala](https://github.com/Flamingloon)           |         [Aditya Chavda](https://github.com/aditya-chavda)          |

| ![img](https://avatars.githubusercontent.com/u/20923896?v=4&s=200) | ![img](https://avatars.githubusercontent.com/u/56400956?v=4&s=200) | ![img](https://avatars.githubusercontent.com/u/97177197?v=4&s=200) |
|:------------------------------------------------------------------:|:------------------------------------------------------------------:|:------------------------------------------------------------------:|
|       [Sanket Kachchela](https://github.com/SanketKachhela)        |        [Ujas Majithiya](https://github.com/Ujas-Majithiya)         |        [Happy Makadiya](https://github.com/HappyMakadiyaS)         |


## How to Contribute

Contributions to the ShowCaseView package are welcome! Here's how you can contribute:

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## Guidelines for Contributing

- Follow the coding style and conventions used in the project
- Write clear, concise commit messages
- Add tests for new features or bug fixes
- Update documentation as needed
- Make sure all tests pass before submitting a pull request

For more information about contributing, please check the [GitHub repository](https://github.com/SimformSolutionsPvtLtd/showcaseview).

# License

```
MIT License

Copyright (c) 2021 Simform Solutions

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```
