import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';

/// A widget that displays a hierarchical directory structure with navigation.
///
/// This widget provides a file browser-like interface with expandable/collapsible
/// directory items and navigation breadcrumbs.
class DirectoryFiles extends StatefulWidget {
  /// The root menu item to display
  final MenuItem menuItem;

  /// Callback when a menu item is selected
  final Function(MenuItem)? onItemSelected;

  /// Callback when navigating to a different directory level
  final Function(MenuItem)? onDirectoryChanged;

  /// Custom styling for the directory items
  final DirectoryFilesStyle? style;

  final String? pathFile;
  final double iconSize;
  final double titleSize;
  final Function pressOnFile;
  final Color invertColor;

  const DirectoryFiles({
    super.key,
    required this.menuItem,
    required this.iconSize,
    required this.titleSize,
    required this.pressOnFile,
    required this.invertColor,
    this.onItemSelected,
    this.onDirectoryChanged,
    this.style,
    this.pathFile,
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
    currentList = widget.menuItem ?? MenuItem('');
    breadcrumbs = [currentList];
  }

  @override
  void didUpdateWidget(DirectoryFiles oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.menuItem != oldWidget.menuItem) {
      currentList = widget.menuItem ?? MenuItem('');
      breadcrumbs = [currentList];
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = widget.style ?? DirectoryFilesStyle();
    final pathFile = widget.pathFile ?? 'menu_data.json';
    // final pathFile = widget.pathFile ?? 'menu_data.json';

    return Column(
      children: [
        SizedBox(
          height: 150,
          child: ListView(
              children: _buildTilesStart(currentList, pathFile, widget.iconSize,
                  widget.titleSize, widget.pressOnFile, widget.invertColor)),
        ),
        // Кнопки ручного сохранения/загрузки убраны - теперь все сохраняется автоматически
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.center,
        //   children: [
        //     ElevatedButton(
        //       onPressed: () async {
        //         await saveSingleMenuToFile(currentList, 'menu_data.json');
        //         ScaffoldMessenger.of(
        //           context,
        //         ).showSnackBar(SnackBar(content: Text('Menu saved to file')));
        //       },
        //       child: Text('Save Menu to File'),
        //     ),
        //     SizedBox(width: 20),
        //     ElevatedButton(
        //       onPressed: () async {
        //         MenuItem? loadedMenu = await loadSingleMenuFromFile(
        //           'menu_data.json',
        //         );
        //         if (loadedMenu != null) {
        //           setState(() {
        //             currentList = loadedMenu;
        //           });
        //           ScaffoldMessenger.of(context).showSnackBar(
        //             SnackBar(content: Text('Menu loaded from file')),
        //           );
        //         } else {
        //           ScaffoldMessenger.of(context).showSnackBar(
        //             SnackBar(content: Text('No menu data found in file')),
        //           );
        //         }
        //       },
        //       child: Text('Load Menu from File'),
        //     ),
        //   ],
        // ),
      ],
    );
  }

  /* _buildTilesStart */
  List<Widget> _buildTilesStart(MenuItem data, String pathFile, double iconSize,
      double titleSize, Function pressOnFile, Color invertColor) {
    return data.children.map((entry) {
      String key = entry.name;
      MenuItem value = entry;

      /// если эта папка
      if (value.isDirectory) {
        return ExpansionTile(
          key: PageStorageKey<String>(key),
          title: SizedBox(
            height: iconSize,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  key,
                  style: TextStyle(fontSize: titleSize, color: invertColor),
                ),
                Row(
                  children: [
                    /* Кнопка добавления элемента */
                    TextButton(
                      onPressed: () async {
                        bool isDirectory = true;
                        String? newName = await showDialog<String>(
                          context: context,
                          builder: (context) {
                            String tempName = '';
                            return AlertDialog(
                              title: Text('Добавить элемент'),
                              content: TextField(
                                autofocus: true,
                                decoration:
                                    InputDecoration(hintText: 'Название'),
                                onChanged: (val) => tempName = val,
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context, null),
                                  child: Text('Отмена'),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, tempName),
                                  child: Text('Папка'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    isDirectory = false;
                                    return Navigator.pop(context, tempName);
                                  },
                                  child: Text('Файл'),
                                ),
                              ],
                            );
                          },
                        );
                        if (newName != null && newName.isNotEmpty) {
                          if (isDirectory) {
                            value.children.add(
                              MenuItem(newName, parentPath: value.path),
                            );
                          } else {
                            value.children.add(
                              MenuItem(newName,
                                  parentPath: value.path, isDirectory: false),
                            );
                          }
                          setState(() {});
                          // Автоматическое сохранение после добавления
                          DirectoryFilesUtils.saveMenuToFile(
                              currentList, pathFile);
                        }
                      },
                      child: Text('+', style: TextStyle(fontSize: iconSize)),
                    ),
                    /* Кнопка переименования элемента */
                    IconButton(
                      onPressed: () async {
                        String? newName = await showDialog<String>(
                          context: context,
                          builder: (context) {
                            String tempName = value.name;
                            return AlertDialog(
                              title: Text('Переименовать'),
                              content: TextField(
                                autofocus: true,
                                decoration: InputDecoration(
                                  hintText: 'Новое имя',
                                ),
                                controller:
                                    TextEditingController(text: tempName),
                                onChanged: (val) => tempName = val,
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context, null),
                                  child: Text('Отмена'),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, tempName),
                                  child: Text('ОК'),
                                ),
                              ],
                            );
                          },
                        );
                        if (newName != null && newName.isNotEmpty) {
                          setState(() {
                            value.rename(newName);
                          });
                          // Автоматическое сохранение после переименования
                          DirectoryFilesUtils.saveMenuToFile(
                              currentList, pathFile);
                        }
                      },
                      icon: Icon(Icons.create, size: iconSize),
                    ),
                    /* Кнопка удаления элемента */
                    IconButton(
                      onPressed: () async {
                        bool deleteFile = await showDialog<bool>(
                              context: context,
                              builder: (context) {
                                // String tempName = value.title;
                                return AlertDialog(
                                  title: Text('Удалить $key ?'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, false),
                                      child: Text('Отмена'),
                                    ),
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, true),
                                      child: Text('ОК'),
                                    ),
                                  ],
                                );
                              },
                            ) ??
                            false;
                        if (deleteFile) {
                          if (value.children.isEmpty) {
                            setState(() {
                              data.children.remove(entry);
                            });
                            // Автоматическое сохранение после удаления
                            DirectoryFilesUtils.saveMenuToFile(
                                currentList, pathFile);
                          } else {
                            await showDialog(
                              context: context,
                              builder: (context) {
                                print(value.children[0].name);
                                return AlertDialog(
                                  title:
                                      Text('Очистите папку перед удалением!'),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: Text('ОК'),
                                    ),
                                  ],
                                );
                              },
                            );
                          }
                        }
                      },
                      icon: Icon(Icons.delete, size: iconSize),
                    ),
                  ],
                ),
              ],
            ),
          ),
          leading: Icon(
            Icons.folder,
            color: Colors.amber,
            size: iconSize,
          ),
          children: _buildTiles(
            value,
            pathFile,
            iconSize,
            titleSize,
            invertColor,
            pressOnFile,
          ),
        );

        /// если эта файл
      } else if (value.isDirectory == false) {
        return ExpansionTile(
          key: PageStorageKey<String>(key),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {
                  pressOnFile(value);
                },
                child: Text(
                  key,
                  style: TextStyle(fontSize: titleSize, color: invertColor),
                ),
              ),
              // Row(
              //   children: [
              //     /* Кнопка добавления элемента */
              //     TextButton(
              //       onPressed: () async {
              //         String? newName = await showDialog<String>(
              //           context: context,
              //           builder: (context) {
              //             String tempName = '';
              //             return AlertDialog(
              //               title: Text('Добавить элемент'),
              //               content: TextField(
              //                 autofocus: true,
              //                 decoration: InputDecoration(hintText: 'Название'),
              //                 onChanged: (val) => tempName = val,
              //               ),
              //               actions: [
              //                 TextButton(
              //                   onPressed: () => Navigator.pop(context, null),
              //                   child: Text('Отмена'),
              //                 ),
              //                 TextButton(
              //                   onPressed: () =>
              //                       Navigator.pop(context, tempName),
              //                   child: Text('ОК'),
              //                 ),
              //               ],
              //             );
              //           },
              //         );
              //         if (newName != null && newName.isNotEmpty) {
              //           setState(() {
              //             value.children.add(
              //               MenuItem(newName, parentPath: value.path),
              //             );
              //           });
              //           // Автоматическое сохранение после добавления
              //           DirectoryFilesUtils.saveMenuToFile(
              //               currentList, pathFile);
              //         }
              //       },
              //       child: Text('+', style: TextStyle(fontSize: iconSize - 5)),
              //     ),
              //     /* Кнопка переименования элемента */
              //     IconButton(
              //       onPressed: () async {
              //         String? newName = await showDialog<String>(
              //           context: context,
              //           builder: (context) {
              //             String tempName = value.name;
              //             return AlertDialog(
              //               title: Text('Переименовать'),
              //               content: TextField(
              //                 autofocus: true,
              //                 decoration: InputDecoration(
              //                   hintText: 'Новое имя',
              //                 ),
              //                 controller: TextEditingController(text: tempName),
              //                 onChanged: (val) => tempName = val,
              //               ),
              //               actions: [
              //                 TextButton(
              //                   onPressed: () => Navigator.pop(context, null),
              //                   child: Text('Отмена'),
              //                 ),
              //                 TextButton(
              //                   onPressed: () =>
              //                       Navigator.pop(context, tempName),
              //                   child: Text('ОК'),
              //                 ),
              //               ],
              //             );
              //           },
              //         );
              //         if (newName != null && newName.isNotEmpty) {
              //           setState(() {
              //             value.rename(newName);
              //           });
              //           // Автоматическое сохранение после переименования
              //           DirectoryFilesUtils.saveMenuToFile(
              //               currentList, pathFile);
              //         }
              //       },
              //       icon: Icon(Icons.create, size: iconSize),
              //     ),
              //     /* Кнопка удаления элемента */
              //     IconButton(
              //       onPressed: () async {
              //         bool? deleteFile = await showDialog<bool>(
              //           context: context,
              //           builder: (context) {
              //             // String tempName = value.title;
              //             return AlertDialog(
              //               title: Text('Удалить $key ?'),
              //               actions: [
              //                 TextButton(
              //                   onPressed: () => Navigator.pop(context, false),
              //                   child: Text('Отмена'),
              //                 ),
              //                 TextButton(
              //                   onPressed: () => Navigator.pop(context, true),
              //                   child: Text('ОК'),
              //                 ),
              //               ],
              //             );
              //           },
              //         );
              //         if (deleteFile == true || deleteFile == null) {
              //           setState(() {
              //             data.children.remove(entry);
              //           });
              //           // Автоматическое сохранение после удаления
              //           DirectoryFilesUtils.saveMenuToFile(
              //               currentList, pathFile);
              //         }
              //       },
              //       icon: Icon(Icons.delete, size: iconSize),
              //     ),
              //   ],
              // ),
            ],
          ),
          leading: Icon(
            Icons.insert_drive_file,
            color: Colors.grey,
            size: iconSize,
          ),
          children: [],
        );
      } else {
        // Если значение не Map и не Set — просто показываем элемент
        return ListTile(title: Text(key));
      }
    }).toList();
  }

  /* _buildTiles */
  List<Widget> _buildTiles(
    MenuItem data,
    String pathFile,
    double iconSize,
    double titleSize,
    Color invertColor,
    Function pressOnFile,
  ) {
    return data.children.map((entry) {
      String key = entry.name;
      MenuItem valueItem = entry;

      /// если эта папка
      if (valueItem.isDirectory) {
        return ExpansionTile(
          key: PageStorageKey<String>(key),
          controlAffinity: ListTileControlAffinity.leading,
          title: SizedBox(
            height: iconSize,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.folder,
                      color: Colors.amber,
                      size: iconSize,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Text(
                        key,
                        style:
                            TextStyle(fontSize: titleSize, color: invertColor),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    /* Кнопка добавления элемента */
                    TextButton(
                      onPressed: () async {
                        bool isDirectory = true;
                        String? newName = await showDialog<String>(
                          context: context,
                          builder: (context) {
                            String tempName = '';
                            return AlertDialog(
                              title: Text('Добавить элемент'),
                              content: TextField(
                                autofocus: true,
                                decoration:
                                    InputDecoration(hintText: 'Название'),
                                onChanged: (val) => tempName = val,
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context, null),
                                  child: Text('Отмена'),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, tempName),
                                  child: Text('Папка'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    isDirectory = false;
                                    return Navigator.pop(context, tempName);
                                  },
                                  child: Text('Файл'),
                                ),
                              ],
                            );
                          },
                        );
                        if (newName != null && newName.isNotEmpty) {
                          if (isDirectory) {
                            valueItem.children.add(
                              MenuItem(newName,
                                  parentPath: valueItem.path,
                                  isDirectory: true),
                            );
                          } else {
                            valueItem.children.add(
                              MenuItem(newName,
                                  parentPath: valueItem.path,
                                  isDirectory: false),
                            );
                          }
                          setState(() {});
                          // Автоматическое сохранение после добавления
                          DirectoryFilesUtils.saveMenuToFile(
                              currentList, pathFile);
                        }
                      },
                      child: Text('+', style: TextStyle(fontSize: iconSize)),
                    ),
                    /* Кнопка переименования элемента */
                    IconButton(
                      onPressed: () async {
                        String? newName = await showDialog<String>(
                          context: context,
                          builder: (context) {
                            String tempName = valueItem.name;
                            return AlertDialog(
                              title: Text('Переименовать'),
                              content: TextField(
                                autofocus: true,
                                decoration: InputDecoration(
                                  hintText: 'Новое имя',
                                ),
                                controller:
                                    TextEditingController(text: tempName),
                                onChanged: (val) => tempName = val,
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context, null),
                                  child: Text('Отмена'),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(context, tempName),
                                  child: Text('ОК'),
                                ),
                              ],
                            );
                          },
                        );
                        if (newName != null && newName.isNotEmpty) {
                          setState(() {
                            valueItem.rename(newName);
                          });
                          // Автоматическое сохранение после переименования
                          DirectoryFilesUtils.saveMenuToFile(
                              currentList, pathFile);
                        }
                      },
                      icon: Icon(Icons.create, size: iconSize),
                    ),
                    /* Кнопка удаления элемента */
                    IconButton(
                      onPressed: () async {
                        bool deleteFile = await showDialog<bool>(
                              context: context,
                              builder: (context) {
                                // String tempName = value.title;
                                return AlertDialog(
                                  title: Text('Удалить $key ?'),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, false),
                                      child: Text('Отмена'),
                                    ),
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, true),
                                      child: Text('ОК'),
                                    ),
                                  ],
                                );
                              },
                            ) ??
                            false;
                        if (deleteFile) {
                          if (valueItem.children.isEmpty) {
                            setState(() {
                              data.children.remove(entry);
                            });
                            // Автоматическое сохранение после удаления
                            DirectoryFilesUtils.saveMenuToFile(
                                currentList, pathFile);
                          } else {
                            await showDialog(
                              context: context,
                              builder: (context) {
                                print(valueItem.children[0].name);
                                return AlertDialog(
                                  title:
                                      Text('Очистите папку перед удалением!'),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: Text('ОК'),
                                    ),
                                  ],
                                );
                              },
                            );
                          }
                        }
                      },
                      icon: Icon(Icons.delete, size: iconSize),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // leading: Icon(Icons.chevron_right),
          children: _buildTiles(
            valueItem,
            pathFile,
            iconSize,
            titleSize,
            invertColor,
            pressOnFile,
          ),
        );

        /// если эта файл
      } else if (valueItem.isDirectory == false) {
        return ExpansionTile(
          // onExpansionChanged: (expanded) {
          //   if (expanded) {
          //     WidgetsBinding.instance.addPostFrameCallback((_) {
          //       setState(() {
          //         showDialog(
          //           context: context,
          //           builder: (context) => AlertDialog(
          //             title: Text('Вы выбрали'),
          //             content: Text(valueItem.title),
          //             actions: [
          //               TextButton(
          //                 onPressed: () => Navigator.pop(context),
          //                 child: Text('OK'),
          //               ),
          //             ],
          //           ),
          //         );
          //         // Ваш код
          //       });
          //     });
          //   }
          // },
          key: PageStorageKey<String>(key),
          // controlAffinity: ListTileControlAffinity.leading,
          title: SizedBox(
            height: iconSize,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.insert_drive_file,
                      color: Colors.grey,
                      size: iconSize,
                    ),
                    // Padding(
                    // padding: const EdgeInsets.only(left: 8.0),
                    // child:
                    TextButton(
                      onPressed: () {
                        pressOnFile(valueItem);
                        // _showItemInfo(valueItem);
                      },
                      child: Text(
                        key,
                        style:
                            TextStyle(fontSize: titleSize, color: invertColor),
                      ),
                    ),
                    // ),
                  ],
                ),
                // Row(
                //   children: [
                //     /* Кнопка добавления элемента */
                //     TextButton(
                //       onPressed: () async {
                //         String? newName = await showDialog<String>(
                //           context: context,
                //           builder: (context) {
                //             String tempName = '';
                //             return AlertDialog(
                //               title: Text('Добавить элемент'),
                //               content: TextField(
                //                 autofocus: true,
                //                 decoration:
                //                     InputDecoration(hintText: 'Название'),
                //                 onChanged: (val) => tempName = val,
                //               ),
                //               actions: [
                //                 TextButton(
                //                   onPressed: () => Navigator.pop(context, null),
                //                   child: Text('Отмена'),
                //                 ),
                //                 TextButton(
                //                   onPressed: () =>
                //                       Navigator.pop(context, tempName),
                //                   child: Text('ОК'),
                //                 ),
                //               ],
                //             );
                //           },
                //         );
                //         if (newName != null && newName.isNotEmpty) {
                //           setState(() {
                //             // print(valueItem.children.runtimeType);
                //             valueItem.children.add(
                //               MenuItem(newName, parentPath: valueItem.path),
                //             );
                //           });
                //         }
                //       },
                //       child: Text('+', style: TextStyle(fontSize: 30)),
                //     ),
                //     /* Кнопка переименования элемента */
                //     IconButton(
                //       onPressed: () async {
                //         String? newName = await showDialog<String>(
                //           context: context,
                //           builder: (context) {
                //             String tempName = valueItem.name;
                //             return AlertDialog(
                //               title: Text('Переименовать'),
                //               content: TextField(
                //                 autofocus: true,
                //                 decoration: InputDecoration(
                //                   hintText: 'Новое имя',
                //                 ),
                //                 controller:
                //                     TextEditingController(text: tempName),
                //                 onChanged: (val) => tempName = val,
                //               ),
                //               actions: [
                //                 TextButton(
                //                   onPressed: () => Navigator.pop(context, null),
                //                   child: Text('Отмена'),
                //                 ),
                //                 TextButton(
                //                   onPressed: () =>
                //                       Navigator.pop(context, tempName),
                //                   child: Text('ОК'),
                //                 ),
                //               ],
                //             );
                //           },
                //         );
                //         if (newName != null && newName.isNotEmpty) {
                //           setState(() {
                //             valueItem.rename(newName);
                //           });
                //           // Автоматическое сохранение после переименования
                //           DirectoryFilesUtils.saveMenuToFile(
                //               currentList, pathFile);
                //         }
                //       },
                //       icon: Icon(Icons.create, size: iconSize),
                //     ),
                //     IconButton(
                //       onPressed: () async {
                //         bool? deleteFile = await showDialog<bool>(
                //           context: context,
                //           builder: (context) {
                //             // String tempName = value.title;
                //             return AlertDialog(
                //               title: Text('Удалить $key ?'),
                //               actions: [
                //                 TextButton(
                //                   onPressed: () =>
                //                       Navigator.pop(context, false),
                //                   child: Text('Отмена'),
                //                 ),
                //                 TextButton(
                //                   onPressed: () => Navigator.pop(context, true),
                //                   child: Text('ОК'),
                //                 ),
                //               ],
                //             );
                //           },
                //         );
                //         if (deleteFile == true || deleteFile == null) {
                //           setState(() {
                //             data.children.remove(entry);
                //           });
                //           // Автоматическое сохранение после удаления
                //           DirectoryFilesUtils.saveMenuToFile(
                //               currentList, pathFile);
                //         }
                //       },
                //       icon: Icon(Icons.delete, size: iconSize),
                //     ),
                //   ],
                // ),
              ],
            ),
          ),

          // leading: Icon(Icons.chevron_right),
          children: [],
        );
      } else {
        // Если значение не Map и не Set — просто показываем элемент
        return ListTile(
            title: Text(
          key,
          style: TextStyle(fontSize: titleSize),
        ));
      }
    }).toList();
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
  String name;
  final List<MenuItem> children;
  List<String> path;
  bool isDirectory;
  final Map<String, dynamic>? metadata;

  // MenuItem(this.name, {this.children = const [], this.metadata});
  MenuItem(this.name,
      {List<MenuItem>? children,
      List<String>? parentPath,
      this.isDirectory = true,
      this.metadata})
      : children = children ?? [],
        path = [...?parentPath, name] {
    for (var child in this.children) {
      child._setParentPath(path);
    }
  }
  void _setParentPath(List<String> parentPath) {
    path
      ..clear()
      ..addAll([...parentPath, name]);
    for (var child in children) {
      child._setParentPath(path);
    }
  }

  void rename(String newTitle, {bool inputDirectory = true}) {
    name = newTitle;
    isDirectory = inputDirectory;
    path[path.length - 1] = newTitle;
    for (var child in children) {
      child._setParentPath(path);
    }
  }

//   MenuItem? findByPathRename(String path, String newName, {String split = '/'}) {
//   final parts = path.split(split);

//   // Проверка корня
//   if (parts.isEmpty || parts[0] != this.name) {
//     return null;
//   }

//   MenuItem? current = this;

//   // Ищем целевой элемент по части пути
//   for (int i = 1; i < parts.length; i++) {
//     final part = parts[i];
//     current = current.children.firstWhere(
//       (child) => child.name == part,
//       orElse: () => null,
//     );
//     if (current == null) {
//       // Не нашли промежуточный пункт, возвращаем null
//       return null;
//     }
//   }

//   // После поиска, переименовываем найденный элемент
//   current?.rename(newName);
//   return current;
// }
  // void renameByPath(String path, String newName, {String split = '/'}) {
  //   final parts = path.split(split);

  //   // Проверка, что путь начинается с текущего элемента
  //   if (parts.isEmpty || parts[0] != this.name) {
  //     return; // путь не соответствует текущему элементу
  //   }

  //   MenuItem? current = this;

  //   // Ищем целевой элемент по частям пути
  //   for (int i = 1; i < parts.length; i++) {
  //     current = current.children.firstWhere(
  //       (child) => child.name == parts[i],
  //       orElse: () => null,
  //     );
  //     if (current == null) {
  //       return; // элемент не найден, выходим
  //     }
  //   }

  //   // Переименование найденного элемента
  //   current?.rename(newName);
  // }
  // void renameByPath(String path, String newName, {String split = '/'}) {
  //   final parts = path.split(split);

  //   if (parts.isEmpty || parts[0] != this.name) {
  //     return;
  //   }

  //   MenuItem? current = this;

  //   for (int i = 1; i < parts.length; i++) {
  //     current = findChildByName(current!.children, parts[i]);
  //     if (current == null) {
  //       return;
  //     }
  //   }

  //   current?.rename(newName);
  // }

// Весь код вместе:
  MenuItem? findChildByName(List<MenuItem> children, String name) {
    for (var child in children) {
      if (child.name == name) {
        return child;
      }
    }
    return null;
  }

  void renameByPath(
    String path,
    String newName, {
    String split = '/',
    bool directory = true,
  }) {
    final parts = path.split(split);
    if (parts.isEmpty || parts[0] != this.name) {
      return;
    }
    MenuItem? current = this;
    for (int i = 1; i < parts.length; i++) {
      current = findChildByName(current!.children, parts[i]);
      if (current == null) {
        return;
      }
    }
    current?.rename(newName, inputDirectory: directory);
  }

  void deleteByPath(String path, {String split = '/'}) {
    final parts = path.split(split);
    if (parts.isEmpty || parts[0] != this.name) {
      return;
    }

    MenuItem? current = this;
    MenuItem? parent;

    // Обход для поиска элемента и его родителя
    for (int i = 1; i < parts.length; i++) {
      parent = current;
      current = findChildByName(parent!.children, parts[i]);
      if (current == null) {
        return; // Не найден элемент
      }
    }

    // Удаление текущего из детей родителя
    parent?.children.remove(current);
  }

  /// Create MenuItem from JSON map
  factory MenuItem.fromMap(Map<String, dynamic> map) {
    return MenuItem(
      map['name'] ?? '',
      children: (map['children'] as List<dynamic>?)
              ?.map((child) => MenuItem.fromMap(child as Map<String, dynamic>))
              .toList() ??
          [],
      metadata: map['metadata'] as Map<String, dynamic>?,
      isDirectory: map['isDirectory'] ?? true,
    );
  }

  /// Convert MenuItem to JSON map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'children': children.map((child) => child.toMap()).toList(),
      'metadata': metadata,
      'isDirectory': isDirectory,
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

  // /// Load single menu item from file
  // static Future<MenuItem?> loadSingleMenuFromFile(String filename) async {
  //   try {
  //     final file = File(filename);
  //     if (!await file.exists()) return null;
  //     String json = await file.readAsString();
  //     Map<String, dynamic> data = jsonDecode(json);
  //     return MenuItem.fromMap(data);
  //   } catch (e) {
  //     print('Error loading single menu: $e');
  //     return null;
  //   }
  // }
}
