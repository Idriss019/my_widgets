import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';

/// A widget that displays a hierarchical directory structure with navigation.
/// 
/// This widget provides a file browser-like interface with expandable/collapsible
/// directory items and navigation breadcrumbs.
class DirectoryFiles extends StatefulWidget {
  /// The root menu item to display
  final MenuItem rootItem;
  
  /// Callback when a menu item is selected
  final Function(MenuItem)? onItemSelected;
  
  /// Callback when navigating to a different directory level
  final Function(MenuItem)? onDirectoryChanged;
  
  /// Custom styling for the directory items
  final DirectoryFilesStyle? style;

  const DirectoryFiles({
    super.key,
    required this.rootItem,
    this.onItemSelected,
    this.onDirectoryChanged,
    this.style,
  });

  @override
  State<DirectoryFiles> createState() => _DirectoryFilesState();
}

class _DirectoryFilesState extends State<DirectoryFiles> {
  late MenuItem currentList;
  List<MenuItem> breadcrumbs = [];

  @override
  void initState() {
    super.initState();
    currentList = widget.rootItem ?? MenuItem('Root');
    breadcrumbs = [currentList];
  }

  @override
  void didUpdateWidget(DirectoryFiles oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.rootItem != oldWidget.rootItem) {
      currentList = widget.rootItem ?? MenuItem('Root');
      breadcrumbs = [currentList];
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.style ?? DirectoryFilesStyle();
    
    return Column(
      children: [
        // Breadcrumb navigation
        if (breadcrumbs.length > 1)
          Container(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Icon(Icons.home, size: 16),
                const SizedBox(width: 4),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: breadcrumbs.asMap().entries.map((entry) {
                        final index = entry.key;
                        final item = entry.value;
                        final isLast = index == breadcrumbs.length - 1;
                        
                        return Row(
                          children: [
                            if (index > 0) ...[
                              const SizedBox(width: 4),
                              Icon(Icons.chevron_right, size: 16),
                              const SizedBox(width: 4),
                            ],
                            GestureDetector(
                              onTap: isLast ? null : () => _navigateToBreadcrumb(index),
                              child: Text(
                                item.name,
                                style: TextStyle(
                                  color: isLast ? style.textColor : style.linkColor,
                                  fontWeight: isLast ? FontWeight.bold : FontWeight.normal,
                                ),
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        
        // Directory content
        Expanded(
          child: ListView.builder(
            itemCount: currentList.children.length,
            itemBuilder: (context, index) {
              final item = currentList.children[index];
              return _buildDirectoryItem(item, style);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildDirectoryItem(MenuItem item, DirectoryFilesStyle style) {
    final hasChildren = item.children.isNotEmpty;
    
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: ListTile(
        leading: Icon(
          hasChildren ? Icons.folder : Icons.description,
          color: hasChildren ? style.folderColor : style.fileColor,
        ),
        title: Text(
          item.name,
          style: TextStyle(
            color: style.textColor,
            fontWeight: hasChildren ? FontWeight.w500 : FontWeight.normal,
          ),
        ),
        trailing: hasChildren 
            ? Icon(Icons.chevron_right, color: style.chevronColor)
            : null,
        onTap: () {
          if (hasChildren) {
            _navigateToDirectory(item);
          } else {
            _selectItem(item);
          }
        },
      ),
    );
  }

  void _navigateToDirectory(MenuItem item) {
    setState(() {
      currentList = item;
      breadcrumbs.add(item);
    });
    widget.onDirectoryChanged?.call(item);
  }

  void _navigateToBreadcrumb(int index) {
    setState(() {
      currentList = breadcrumbs[index];
      breadcrumbs = breadcrumbs.take(index + 1).toList();
    });
    widget.onDirectoryChanged?.call(currentList);
  }

  void _selectItem(MenuItem item) {
    widget.onItemSelected?.call(item);
  }
}

/// Styling configuration for DirectoryFiles widget
class DirectoryFilesStyle {
  final Color textColor;
  final Color linkColor;
  final Color folderColor;
  final Color fileColor;
  final Color chevronColor;
  final Color backgroundColor;

  const DirectoryFilesStyle({
    this.textColor = Colors.black87,
    this.linkColor = Colors.blue,
    this.folderColor = Colors.orange,
    this.fileColor = Colors.grey,
    this.chevronColor = Colors.grey,
    this.backgroundColor = Colors.white,
  });
}

/// Represents a menu item in the directory structure
class MenuItem {
  final String name;
  final List<MenuItem> children;
  final Map<String, dynamic>? metadata;

  MenuItem(this.name, {this.children = const [], this.metadata});

  /// Create MenuItem from JSON map
  factory MenuItem.fromMap(Map<String, dynamic> map) {
    return MenuItem(
      map['name'] ?? '',
      children: (map['children'] as List<dynamic>?)
          ?.map((child) => MenuItem.fromMap(child as Map<String, dynamic>))
          .toList() ?? [],
      metadata: map['metadata'] as Map<String, dynamic>?,
    );
  }

  /// Convert MenuItem to JSON map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'children': children.map((child) => child.toMap()).toList(),
      'metadata': metadata,
    };
  }

  /// Create a sample directory structure for testing
  factory MenuItem.createSample() {
    return MenuItem(
      'Root',
      children: [
        MenuItem('Documents', children: [
          MenuItem('Work', children: [
            MenuItem('Project1.pdf'),
            MenuItem('Project2.docx'),
          ]),
          MenuItem('Personal', children: [
            MenuItem('Notes.txt'),
            MenuItem('Photos'),
          ]),
        ]),
        MenuItem('Downloads', children: [
          MenuItem('file1.zip'),
          MenuItem('file2.exe'),
        ]),
        MenuItem('Pictures', children: [
          MenuItem('Vacation', children: [
            MenuItem('beach1.jpg'),
            MenuItem('beach2.jpg'),
          ]),
          MenuItem('Family', children: [
            MenuItem('birthday.jpg'),
          ]),
        ]),
      ],
    );
  }
}

/// Utility functions for working with directory files
class DirectoryFilesUtils {
  /// Load menu structure from JSON file
  static Future<MenuItem?> loadMenuFromFile(String filename) async {
    try {
      final file = File(filename);
      if (!await file.exists()) return null;
      String json = await file.readAsString();
      Map<String, dynamic> data = jsonDecode(json);
      return MenuItem.fromMap(data);
    } catch (e) {
      print('Error loading menu: $e');
      return null;
    }
  }

  /// Save menu structure to JSON file
  static Future<bool> saveMenuToFile(MenuItem menu, String filename) async {
    try {
      final file = File(filename);
      String json = jsonEncode(menu.toMap());
      await file.writeAsString(json);
      return true;
    } catch (e) {
      print('Error saving menu: $e');
      return false;
    }
  }

  /// Load single menu item from file
  static Future<MenuItem?> loadSingleMenuFromFile(String filename) async {
    try {
      final file = File(filename);
      if (!await file.exists()) return null;
      String json = await file.readAsString();
      Map<String, dynamic> data = jsonDecode(json);
      return MenuItem.fromMap(data);
    } catch (e) {
      print('Error loading single menu: $e');
      return null;
    }
  }
}
