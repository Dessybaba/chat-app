import 'package:chat_app/auth/auth_service.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.background,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(children: [
            // logo
          DrawerHeader(child: 
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).colorScheme.primary,
              ),
              child: const Icon(
                Icons.message,
                size: 60,
                color: Colors.white,
              ),
            ),
          ),

          // home list tile
          Padding(
            padding: const EdgeInsets.only(left: 25.0),
            child: ListTile(
              leading: const Icon(Icons.home),
              title: const Text('H O M E'),
              onTap: () {
                Navigator.pop(context); // close the drawer
                // navigate to home page
                Navigator.pushReplacementNamed(context, '/home');
              },
            ),
          ),
          // settings list tile
          Padding(
            padding: const EdgeInsets.only(left: 25.0),
            child: ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('S E T T I N G S'),
              onTap: () {
                Navigator.pop(context); // close the drawer
                // navigate to settings page
                Navigator.pushReplacementNamed(context, '/settings');
              },
            ),
          ),
          ],
          ),

          // logout list tile
          Padding(
            padding: const EdgeInsets.only( left: 25.0),
            child: ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('L O G O U T'),
              onTap: () {
                Navigator.pop(context); // close the drawer
                // logout method
                final _auth = AuthService();
                _auth.signOut();
              },
            ),
          ),
        ],
      ),
    );
  }
}
