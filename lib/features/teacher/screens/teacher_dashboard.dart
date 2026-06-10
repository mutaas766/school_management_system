import 'package:flutter/material.dart';

class TeacherDashboard extends StatelessWidget {
  const TeacherDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: const Color(0xFFE65100),
        title: const Text(
          "Teacher Dashboard",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,

          children: [

            dashboardCard(Icons.person,"Profile"),

            dashboardCard(Icons.check_circle,"Attendance"),

            dashboardCard(Icons.grade,"Grades"),

            dashboardCard(Icons.menu_book,"Subjects"),

            dashboardCard(Icons.schedule,"Timetable"),

            dashboardCard(Icons.campaign,"Announcements"),

          ],
        ),
      ),
    );
  }

  Widget dashboardCard(IconData icon,String title){
    return Card(
      elevation: 5,

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [

          Icon(
            icon,
            size: 50,
            color: const Color(0xFFE65100),
          ),

          const SizedBox(height:10),

          Text(
            title,
            style: const TextStyle(
              fontSize:18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}