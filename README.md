# My Widgets

A collection of useful Flutter widgets for common UI patterns and interactions.

## Features

- **AnimatedButton** - A customizable animated button with scale and color animations
- **CustomCard** - A flexible card widget with various styling options
- **LoadingOverlay** - A loading overlay that can be shown over any content
- **LoadingButton** - A button that shows loading state during async operations
- **ExpandableText** - A text widget that can be expanded and collapsed
- **SlideInAnimation** - Widgets for slide-in animations from different directions
- **StaggeredSlideInAnimation** - Sequential slide-in animations for lists
- **DirectoryFiles** - A hierarchical directory browser widget with navigation

## Installation

Add this to your package's `pubspec.yaml` file:

```yaml
dependencies:
  my_widgets:
    path: ../path/to/my_widgets
```

Or if you want to use it from pub.dev (when published):

```yaml
dependencies:
  my_widgets: ^1.0.0
```

## Usage

### AnimatedButton

A button with smooth scale and color animations:

```dart
import 'package:my_widgets/my_widgets.dart';

AnimatedButton(
  text: 'Tap Me!',
  onPressed: () {
    print('Button pressed!');
  },
  backgroundColor: Colors.blue,
  textColor: Colors.white,
  borderRadius: 8.0,
)
```

### CustomCard

A flexible card widget with various styling options:

```dart
CustomCard(
  backgroundColor: Colors.white,
  elevation: 4,
  borderRadius: 12.0,
  child: Column(
    children: [
      Text('Card Title'),
      Text('Card content'),
    ],
  ),
)
```

### LoadingOverlay

Show a loading overlay over any content:

```dart
LoadingOverlay(
  isLoading: true,
  loadingText: 'Loading...',
  child: YourContent(),
)
```

### LoadingButton

A button that shows loading state during async operations:

```dart
LoadingButton(
  text: 'Load Data',
  loadingText: 'Loading...',
  onPressed: () async {
    await Future.delayed(Duration(seconds: 2));
    // Your async operation
  },
)
```

### ExpandableText

A text widget that can be expanded and collapsed:

```dart
ExpandableText(
  'This is a long text that can be expanded and collapsed...',
  maxLines: 3,
  expandText: 'Show more',
  collapseText: 'Show less',
)
```

### SlideInAnimation

Animate widgets sliding in from different directions:

```dart
SlideInAnimation(
  direction: SlideDirection.fromLeft,
  duration: Duration(milliseconds: 500),
  child: YourWidget(),
)
```

### StaggeredSlideInAnimation

Animate a list of widgets sliding in sequentially:

```dart
StaggeredSlideInAnimation(
  direction: SlideDirection.fromLeft,
  staggerDelay: Duration(milliseconds: 200),
  children: [
    Widget1(),
    Widget2(),
    Widget3(),
  ],
)
```

### DirectoryFiles

A hierarchical directory browser widget with navigation:

```dart
DirectoryFiles(
  rootItem: MenuItem.createSample(),
  onItemSelected: (item) {
    print('Selected: ${item.name}');
  },
  onDirectoryChanged: (item) {
    print('Navigated to: ${item.name}');
  },
  style: DirectoryFilesStyle(
    textColor: Colors.black87,
    folderColor: Colors.orange,
    fileColor: Colors.grey,
  ),
)
```

## Example

Check out the `example/` directory for a complete example app demonstrating all widgets.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the LICENSE file for details.
