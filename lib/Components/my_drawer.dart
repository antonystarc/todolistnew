import 'package:flutter/material.dart';
import 'package:todolist/Pages/main_list_page.dart';
import 'package:todolist/Pages/settings_page.dart';
import 'package:todolist/Pages/todo_list_page.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: Column(
        children: [
          DrawerHeader(
            child: Center(
              child: Icon(
                Icons.music_note,
                size: 40,
                color: colorScheme.inversePrimary,
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(left: 25, top: 25),
            child: ListTile(
              title: Text("H O M E"),
              leading: Icon(Icons.home),
              onTap: () => Navigator.pop(context),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 25, top: 25),
            child: ListTile(
              title: Text("T O D O L I S T"),
              leading: Icon(Icons.checklist),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TodoListPage()),
                );
              },
            ),
          ),

          Padding(
            padding: EdgeInsets.only(left: 25, top: 25),
            child: ListTile(
              title: Text("S E T T I N G S"),
              leading: Icon(Icons.settings),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SettingsPage()),
                );
              },
            ),
          ),

          Padding(
            padding: EdgeInsets.only(left: 25, top: 25),
            child: ListTile(
              title: Text("P A G E L I S T"),
              leading: Icon(Icons.list),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MainListPage()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
