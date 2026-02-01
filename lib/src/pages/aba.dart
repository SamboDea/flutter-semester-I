import 'package:flutter/material.dart';
import 'package:flutter_app/src/element/drawer.dart';

class Aba extends StatelessWidget {
  const Aba({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 2, 47, 74),

        // leading: Icon(Icons.menu, color: Colors.white),
        title: Row(
          children: [
            Text(
              "ABA",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "'",
              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          Icon(Icons.message_outlined, color: Colors.white),
          SizedBox(width: 10),
          Icon(Icons.notifications_none_outlined, color: Colors.white),
          SizedBox(width: 10),
          Icon(Icons.qr_code, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [Colors.white, Color(0xFF024466)],
                ),
              ),
              child: GridView(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 1.0,
                  mainAxisSpacing: 1.0,
                  childAspectRatio: 1,
                ),
                children: [
                  Container(
                    color: Color(0xFF024466),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.wallet,
                          size: 50,
                          color: const Color.fromARGB(255, 220, 220, 220),
                        ),
                        Text(
                          'គណនី',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 220, 220, 220),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    color: Color(0xFF024466),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.credit_card,
                          size: 50,
                          color: const Color.fromARGB(255, 220, 220, 220),
                        ),
                        Text(
                          'កាត',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 220, 220, 220),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    color: Color(0xFF024466),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.currency_exchange,
                          size: 50,
                          color: const Color.fromARGB(255, 220, 220, 220),
                        ),
                        Text(
                          'ទូទាត់ប្រាក់',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 220, 220, 220),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    color: Color(0xFF024466),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.event_note_outlined,
                          size: 50,
                          color: const Color.fromARGB(255, 220, 220, 220),
                        ),
                        Text(
                          'បើកគណនីថ្មី',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 220, 220, 220),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    color: Color(0xFF024466),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.money,
                          size: 50,
                          color: const Color.fromARGB(255, 220, 220, 220),
                        ),
                        Text(
                          'ផ្ទេរប្រាក់',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 220, 220, 220),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    color: Color(0xFF024466),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.cases,
                          size: 50,
                          color: const Color.fromARGB(255, 220, 220, 220),
                        ),
                        Text(
                          'សេវា E-Cash',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 220, 220, 220),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    color: Color(0xFF024466),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.qr_code_2_sharp,
                          size: 50,
                          color: const Color.fromARGB(255, 220, 220, 220),
                        ),
                        Text(
                          'ABA ស្កេន',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 220, 220, 220),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    color: Color(0xFF024466),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.atm_sharp,
                          size: 50,
                          color: const Color.fromARGB(255, 220, 220, 220),
                        ),
                        Text(
                          'ប្រាក់កម្ចី',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 220, 220, 220),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    color: Color(0xFF024466),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.transfer_within_a_station,
                          size: 50,
                          color: const Color.fromARGB(255, 220, 220, 220),
                        ),
                        Text(
                          'សេវាកម្ម',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 220, 220, 220),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Stack(
              children: [
                Container(
                  padding: EdgeInsets.only(left: 20),
                  color: const Color(0xFF00798a),
                  height: 150,
                  width: double.infinity,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'គំរូផ្ទេប្រាក់ប្រចាំ',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'ចូលប្រើគំរូរបស់អ្នកត្រង់នេះ ដើម្បីផ្ទេរប្រាក់បានលឿន',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: -60,
                  bottom: -60,
                  child: Icon(
                    Icons.circle,
                    size: 180,
                    color: const Color.fromARGB(65, 212, 211, 211),
                  ),
                ),
                Positioned(
                  right: -40,
                  bottom: -40,
                  child: Icon(
                    Icons.circle_outlined,
                    size: 140,
                    color: const Color.fromARGB(65, 212, 211, 211),
                  ),
                ),
                Positioned(
                  right: -7,
                  bottom: -5,
                  child: Icon(
                    Icons.swap_horiz,
                    size: 90,
                    color: const Color.fromARGB(65, 212, 211, 211),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Stack(
              children: [
                Container(
                  padding: EdgeInsets.only(left: 20),
                  color: const Color(0xFFea5656),
                  height: 150,
                  width: double.infinity,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'គំរូផ្ទេប្រាក់ប្រចាំ',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'ចូលប្រើគំរូរបស់អ្នកត្រង់នេះ ដើម្បីផ្ទេរប្រាក់បានលឿន',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: -60,
                  bottom: -60,
                  child: Icon(
                    Icons.circle,
                    size: 180,
                    color: const Color.fromARGB(65, 212, 211, 211),
                  ),
                ),
                Positioned(
                  right: -40,
                  bottom: -40,
                  child: Icon(
                    Icons.circle_outlined,
                    size: 140,
                    color: const Color.fromARGB(65, 212, 211, 211),
                  ),
                ),
                Positioned(
                  right: -1,
                  bottom: -5,
                  child: Icon(
                    Icons.attach_money,
                    size: 70,
                    color: const Color.fromARGB(65, 212, 211, 211),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
