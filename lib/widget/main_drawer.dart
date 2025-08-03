import 'package:flutter/material.dart';

class MainDrawer extends StatelessWidget {
  const MainDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(accountName: const Text('accountName'), accountEmail: const Text("accountEmail"),
          currentAccountPicture: CircleAvatar(
            child: ClipOval(
              child: Image.asset('assets/images/чай черный.jpg', height: 90, width: 90, fit: BoxFit.cover,),
            ),
          ),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/чай зеленый.jpg',),
               fit: BoxFit.cover,
            )
          ),
          ),
           ListTile(
            leading: const Icon(Icons.access_alarm),
            title: const Text('Избранное'),
            onTap: (){},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.dashboard_customize_sharp),
            title: const Text('cjjkha.h'),
            onTap: (){},
            trailing: ClipOval(
              child: Container(
                width: 20, height: 20,
                color: Colors.red,
                child: const Center(
                  child: Text('3', style: TextStyle(color: Colors.white),),
                ),
              ),
            ),
            ),
        ],
      ),
    );
  }
}