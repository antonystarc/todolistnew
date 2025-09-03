import 'package:flutter/material.dart';
import 'package:todolist/Pages/about.dart';
import 'package:todolist/Pages/settings_page.dart';
import 'package:todolist/Pages/simple_calc.dart';

class MainListPage extends StatefulWidget {
  const MainListPage({super.key});

  @override
  State<MainListPage> createState() => _MainListPageState();
}

class _MainListPageState extends State<MainListPage> {
  // List of page names (labels)
  static const List<String> pageNames = [
    'Settings',
    'Simple Calc',
    'About',
    'Page 4',
  ];

  bool isGrid = false; // toggle between list and grid

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Applications'),
        actions: [
          IconButton(
            icon: Icon(isGrid ? Icons.list : Icons.grid_view),
            onPressed: () {
              setState(() {
                isGrid = !isGrid;
              });
            },
          ),
        ],
      ),
      body: isGrid ? buildGridView() : buildListView(),
    );
  }

  Widget buildListView() {
    return ListView.builder(
      itemCount: pageNames.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            title: Text(pageNames[index]),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => navigateToPage(pageNames[index]),
          ),
        );
      },
    );
  }

  Widget buildGridView() {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: pageNames.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3,
      ),
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.all(8),
          child: InkWell(
            onTap: () => navigateToPage(pageNames[index]),
            child: Center(
              child: Text(
                pageNames[index],
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void navigateToPage(String name) {
    Widget page;
    switch (name) {
      case 'Settings':
        page = const SettingsPage();
        break;
      case 'Simple Calc':
        page = const SimpleCalcPage();
        break;
      case 'About':
        page = const AboutPage();
      default:
        page = Scaffold(
          appBar: AppBar(title: Text(name)),
          body: Center(child: Text('This is $name')),
        );
    }

    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }
}
