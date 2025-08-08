import 'package:chat_app/auth/auth_service.dart';
import 'package:chat_app/pages/settings_page.dart';
import 'package:flutter/material.dart';
class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  void logout () {
    final _auth = AuthService();
    _auth.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.background,
      child: Column(
        children: [
          DrawerHeader(
              child: Icon(Icons.message, size: 50,),
          ),
          Padding(
              padding: EdgeInsets.only(left: 20),
              child: ListTile(
                title: Text("HOME"),
                leading: Icon(Icons.home),
                  onTap: () {
                    Navigator.pop(context);
                  }
              ),
          ), Padding(
            padding: EdgeInsets.only(left: 20),
            child: ListTile(
              title: Text("SETTINGS"),
              leading: Icon(Icons.settings),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                    context, MaterialPageRoute
                  (
                    builder: (context) => SettingsPage()
                )
                );
              },
            ),
          ), Padding(
            padding: EdgeInsets.only(left: 20,),
            child: ListTile(
              title: Text("LOGOUT"),
              leading: Icon(Icons.logout),
              onTap: logout,
            ),
          ),
        ],
      ),
    );
  }
}
