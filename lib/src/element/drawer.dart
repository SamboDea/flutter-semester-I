import 'package:flutter/material.dart';

class MyDrawer extends StatefulWidget {
  const MyDrawer({super.key});

  @override
  State<MyDrawer> createState() => __MyDrawerState();
}

class __MyDrawerState extends State<MyDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color.fromARGB(255, 2, 47, 74),
      child: Column(
        children: [
          SizedBox(
            height: 120,
            width: double.infinity,
            child: Center(
              child: SizedBox(
                width: 250,
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.white24,
                    child: Icon(
                      Icons.person_sharp,
                      size: 30,
                      color: Colors.grey,
                    ),
                  ),
                  title: const Text(
                    'Hello, Dea Sambo',
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text(
                        'View Profile',
                        style: TextStyle(color: Colors.grey),
                      ),
                      Icon(Icons.chevron_right_rounded, color: Colors.grey),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Divider(height: 0),
          Expanded(
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: ListView(
                children: [
                  ListTile(
                    onTap: () {},
                    leading: Icon(
                      Icons.settings,
                      color: Colors.white,
                      size: 20,
                    ),
                    title: Text(
                      'Settings',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                    trailing: Icon(Icons.chevron_right, color: Colors.white),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Icon(
                      Icons.analytics,
                      color: Colors.white,
                      size: 20,
                    ),
                    title: Text(
                      'Analytics',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                    trailing: Icon(Icons.chevron_right, color: Colors.white),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Icon(Icons.gif_box, color: Colors.white, size: 20),
                    title: Text(
                      'Gift Zone',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                    trailing: Icon(Icons.chevron_right, color: Colors.white),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Icon(Icons.house, color: Colors.white, size: 20),
                    title: Text(
                      'Goverment Services',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                    trailing: Icon(Icons.chevron_right, color: Colors.white),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Icon(
                      Icons.currency_exchange,
                      color: Colors.white,
                      size: 20,
                    ),
                    title: Text(
                      'ABA Cashback',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                    trailing: Icon(Icons.chevron_right, color: Colors.white),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Icon(
                      Icons.date_range,
                      color: Colors.white,
                      size: 20,
                    ),
                    title: Text(
                      'Auto Payments',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                    trailing: Icon(Icons.chevron_right, color: Colors.white),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Icon(
                      Icons.currency_exchange,
                      color: Colors.white,
                      size: 20,
                    ),
                    title: Text(
                      'Exchange Rate',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                    trailing: Icon(Icons.chevron_right, color: Colors.white),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Icon(
                      Icons.location_city,
                      color: Colors.white,
                      size: 20,
                    ),
                    title: Text(
                      'Locator',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                    trailing: Icon(Icons.chevron_right, color: Colors.white),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Icon(
                      Icons.verified_user_outlined,
                      color: Colors.white,
                      size: 20,
                    ),
                    title: Text(
                      'Invite Friend',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                    trailing: Icon(Icons.chevron_right, color: Colors.white),
                  ),
                  ListTile(
                    onTap: () {},
                    leading: Icon(Icons.note, color: Colors.white, size: 20),
                    title: Text(
                      'Checkbook',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                    trailing: Icon(Icons.chevron_right, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 95),
          ElevatedButton(
            onPressed: () {},
            child: Text(
              'Edit Home',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 35),
          Divider(height: 0),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'App Version: V 5.0.73',
                      style: const TextStyle(fontSize: 11, color: Colors.white),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Last Login: 11:47 | 28 OCT 2025',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color.fromARGB(98, 206, 205, 205),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: const [
                        Icon(Icons.flag, color: Colors.white, size: 14),
                        SizedBox(width: 4),
                        Text(
                          'Proudly built in Cambodia',
                          style: TextStyle(fontSize: 11, color: Colors.white),
                        ),
                      ],
                    ),
                  ],
                ),
                const Icon(Icons.picture_as_pdf, color: Colors.white, size: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
