import 'package:flutter/material.dart';
import 'package:simple_chat_app/pages/login_page.dart';
import 'package:simple_chat_app/pages/settings_page.dart';
import 'package:simple_chat_app/services/auth_service.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                DrawerHeader(
                  child: Center(
                    child: Icon(
                      Icons.message,
                      size: 40,
                    ),
                  )
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: ListTile(
                    title: Text("HOME"),
                    leading: Icon(Icons.home),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: ListTile(
                    title: Text("SETTINGS"),
                    leading: Icon(Icons.settings),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context){
                          return SettingsPage();
                      }));
                    },
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(left: 25),
              child: ListTile(
                title: Text("LOGOUT"),
                leading: Icon(Icons.logout),
                onTap: () {
                  final auth = AuthService();
                  auth.signOut();
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context){
                      return LoginPage();
                  }));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}