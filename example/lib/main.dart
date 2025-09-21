import 'package:flutter/material.dart';
import 'package:my_widgets/my_widgets.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Widgets Example',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool _isLoading = false;
  bool _showOverlay = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Widgets Example'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: LoadingOverlay(
        isLoading: _showOverlay,
        loadingText: 'Loading...',
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Animated Button Example
              const Text(
                'Animated Button',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              AnimatedButton(
                text: 'Tap Me!',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Button pressed!')),
                  );
                },
                backgroundColor: Colors.blue,
                textColor: Colors.white,
              ),
              const SizedBox(height: 32),

              // Custom Card Example
              const Text(
                'Custom Card',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              CustomCard(
                backgroundColor: Colors.white,
                elevation: 4,
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Card Title',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text('This is a custom card with beautiful styling.'),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Expandable Text Example
              const Text(
                'Expandable Text',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              CustomCard(
                child: ExpandableText(
                  'This is a long text that can be expanded and collapsed. '
                  'It will show only a few lines initially and allow the user to expand it to see the full content. '
                  'This is very useful for displaying long descriptions or content that might take up too much space.',
                  maxLines: 2,
                  expandText: 'Read more',
                  collapseText: 'Read less',
                ),
              ),
              const SizedBox(height: 32),

              // Loading Button Example
              const Text(
                'Loading Button',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              LoadingButton(
                text: 'Load Data',
                loadingText: 'Loading...',
                onPressed: () async {
                  await Future.delayed(const Duration(seconds: 2));
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Data loaded!')),
                    );
                  }
                },
              ),
              const SizedBox(height: 32),

              // Slide In Animation Example
              const Text(
                'Slide In Animation',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              StaggeredSlideInAnimation(
                direction: SlideDirection.fromLeft,
                staggerDelay: const Duration(milliseconds: 200),
                children: [
                  CustomCard(
                    child: const Text('First item'),
                  ),
                  const SizedBox(height: 8),
                  CustomCard(
                    child: const Text('Second item'),
                  ),
                  const SizedBox(height: 8),
                  CustomCard(
                    child: const Text('Third item'),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Loading Overlay Controls
              const Text(
                'Loading Overlay',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _showOverlay = !_showOverlay;
                      });
                    },
                    child: Text(_showOverlay ? 'Hide Overlay' : 'Show Overlay'),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Directory Files Example
              const Text(
                'Directory Files',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DirectoryFilesDemo(),
                    ),
                  );
                },
                child: const Text('Open Directory Files Demo'),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}

/// Demo page for DirectoryFiles widget
class DirectoryFilesDemo extends StatelessWidget {
  const DirectoryFilesDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Directory Files Demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: DirectoryFiles(
        rootItem: MenuItem.createSample(),
        onItemSelected: (item) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Selected: ${item.name}')),
          );
        },
        onDirectoryChanged: (item) {
          print('Navigated to: ${item.name}');
        },
        style: const DirectoryFilesStyle(
          textColor: Colors.black87,
          linkColor: Colors.blue,
          folderColor: Colors.orange,
          fileColor: Colors.grey,
        ),
      ),
    );
  }
}
