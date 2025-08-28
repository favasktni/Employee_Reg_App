import 'dart:ui';

import 'package:final_project/employee_reg/employee_list.dart';
import 'package:final_project/employee_reg/employee_reg.dart';
import 'package:final_project/employee_reg/employee_sallary.dart';
import 'package:final_project/pendingwork/pending_work.dart';
import 'package:final_project/pendingwork/wages_adding.dart';
import 'package:final_project/pendingwork/work_data_table.dart';
import 'package:final_project/user_auth/login_page.dart';
import 'package:final_project/utils/constant/custom_container.dart';
import 'package:flutter/material.dart';
import 'package:final_project/utils/constant/fonts.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> buttonLabels = const [
    'Add Employee',
    'Add Works',
    'Add Wages',
    'Employee List',
    'Work Sistory',
    'Employee Salary'
  ];

  final List<IconData> buttonIcons = const [
    Icons.app_registration,
    Icons.pending_actions,
    Icons.wallet,
    Icons.people_outline,
    Icons.history,
    Icons.attach_money_outlined
  ];

  void _handleButtonTap(int index) {
    switch (index) {
      case 0:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const UserRegistrationPage()),
        );
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PendingWorkPage()),
        );
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const WagesEntryPage()),
        );
        break;
      case 3:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const EmployeeListPage()),
        );
        break;
      case 4:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PendingWorkTablePage()),
        );
        break;
      case 5:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const EmployeeSalaryPage()),
        );
        break;
      default:
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No page linked for this item')),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              duration: Duration(seconds: 1),
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    'assets/img/BG1.jpg',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Text(
                'FAVAS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontFamily: AppFonts.appfonts,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.account_box),
              title: const Text('Profile'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Logged out")),
                );
              },
            ),
          ],
        ),
      ),
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.teal[100],
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15),
            // child: CircleAvatar(
            //   child: CircleAvatar(
            //     radius: 24,
            //     backgroundImage: AssetImage('assets/img/BG1.jpg'),
            //   ),
            //   backgroundColor: Colors.white,
            //   radius: 25,
            // ),
          ),
        ],
      ),
      body: Stack(children: [
        Positioned.fill(
          child: Image.asset(
            'assets/img/BG1.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
            child: Container(color: Colors.black.withOpacity(0)),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  "Favas Mohammed",
                  style: TextStyle(
                    fontSize: 20,
                    fontFamily: AppFonts.appfonts,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 25),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(10),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 16,
                    childAspectRatio: 1.0,
                  ),
                  itemCount: buttonLabels.length,
                  itemBuilder: (context, index) {
                    return FrostedGlassIconButton(
                      icon: buttonIcons[index],
                      label: buttonLabels[index],
                      onTap: () => _handleButtonTap(index),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ]),
    );
  }
}
