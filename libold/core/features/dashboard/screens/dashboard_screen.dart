import 'package:flutter/material.dart';
import '../widgets/dashboard_header.dart';
import '../../shared/widgets/bottom_nav_bar.dart';
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Management"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const DashboardHeader(),

            const SizedBox(height: 20),

            const Text(
              "Overview",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              children: [

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      children: [

                        Icon(
                          Icons.school,
                          color: Colors.white,
                          size: 35,
                        ),

                        SizedBox(height: 10),

                        Text(
                          "120",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(
                          "Students",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Column(
                      children: [

                        Icon(
                          Icons.apartment,
                          color: Colors.white,
                          size: 35,
                        ),

                        SizedBox(height: 10),

                        Text(
                          "4",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(
                          "Departments",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              "System Modules",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Card(
              child: Column(
                children: const [

                  ListTile(
                    leading: Icon(Icons.school),
                    title: Text("Student Management"),
                    subtitle: Text(
                      "Manage student information",
                    ),
                  ),

                  Divider(height: 1),

                  ListTile(
                    leading: Icon(Icons.apartment),
                    title: Text("Department Management"),
                    subtitle: Text(
                      "Manage departments",
                    ),
                  ),

                  Divider(height: 1),

                  ListTile(
                    leading: Icon(Icons.person),
                    title: Text("Profile"),
                    subtitle: Text(
                      "Manage user profile",
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}