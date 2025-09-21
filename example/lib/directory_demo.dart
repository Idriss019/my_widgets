import 'package:flutter/material.dart';
import 'package:my_widgets/my_widgets.dart';

/// Demo page showcasing the DirectoryFiles widget
class DirectoryDemoPage extends StatelessWidget {
  const DirectoryDemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Directory Files Demo'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: const MenuDirectoryPage(),
    );
  }
}

/// Demo app specifically for DirectoryFiles
class DirectoryDemoApp extends StatelessWidget {
  const DirectoryDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Directory Files Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const DirectoryDemoPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
