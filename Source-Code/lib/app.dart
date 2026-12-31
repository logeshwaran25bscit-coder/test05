import 'package:material_ui/material_ui.dart';

import 'screens/collections_screen.dart';
import 'screens/create_screen.dart';
import 'screens/encyclopedia_screen.dart';
import 'screens/learning_screen.dart';
import 'screens/scanner_screen.dart';
import 'services/collection_store.dart';
import 'theme/app_theme.dart';

class ColoraApp extends StatelessWidget {
  const ColoraApp({super.key, required this.store});

  final CollectionStore store;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Colora',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: _ColoraShell(store: store),
    );
  }
}

class _ColoraShell extends StatefulWidget {
  const _ColoraShell({required this.store});

  final CollectionStore store;

  @override
  State<_ColoraShell> createState() => _ColoraShellState();
}

class _ColoraShellState extends State<_ColoraShell> {
  static const _destinations = <_Destination>[
    _Destination('Discover', Icons.palette_outlined, Icons.palette),
    _Destination('Learn', Icons.menu_book_outlined, Icons.menu_book),
    _Destination('Scan', Icons.camera_alt_outlined, Icons.camera_alt),
    _Destination('Create', Icons.auto_awesome_outlined, Icons.auto_awesome),
    _Destination('Saved', Icons.bookmark_border, Icons.bookmark),
  ];

  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 760;
        final extendedRail = constraints.maxWidth >= 1100;
        final pages = <Widget>[
          EncyclopediaScreen(store: widget.store),
          LearningScreen(store: widget.store),
          ScannerScreen(store: widget.store, isActive: _selectedIndex == 2),
          CreateScreen(store: widget.store),
          CollectionsScreen(store: widget.store),
        ];

        return Scaffold(
          body: Row(
            children: [
              if (isWide)
                NavigationRail(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) =>
                      setState(() => _selectedIndex = index),
                  extended: extendedRail,
                  labelType: extendedRail ? null : NavigationRailLabelType.all,
                  leading: Padding(
                    padding: const EdgeInsets.only(top: 20, bottom: 32),
                    child: CircleAvatar(
                      radius: 26,
                      backgroundColor: Theme.of(context)
                          .colorScheme
                          .primaryContainer,
                      child: Icon(
                        Icons.color_lens_outlined,
                        color: Theme.of(context).colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                  destinations: [
                    for (final destination in _destinations)
                      NavigationRailDestination(
                        icon: Icon(destination.icon),
                        selectedIcon: Icon(destination.selectedIcon),
                        label: Text(destination.label),
                      ),
                  ],
                ),
              Expanded(
                child: IndexedStack(index: _selectedIndex, children: pages),
              ),
            ],
          ),
          bottomNavigationBar: isWide
              ? null
              : NavigationBar(
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) =>
                      setState(() => _selectedIndex = index),
                  destinations: [
                    for (final destination in _destinations)
                      NavigationDestination(
                        icon: Icon(destination.icon),
                        selectedIcon: Icon(destination.selectedIcon),
                        label: destination.label,
                      ),
                  ],
                ),
        );
      },
    );
  }
}

class _Destination {
  const _Destination(this.label, this.icon, this.selectedIcon);

  final String label;
  final IconData icon;
  final IconData selectedIcon;
}
