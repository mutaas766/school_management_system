import 'package:flutter/material.dart';
import '../../../features/student/services/student_services.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() =>
      _StudentListScreenState();
}

class _StudentListScreenState
    extends State<StudentListScreen> {

  final StudentService service = StudentService();

  List students = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadStudents();
  }

  Future<void> loadStudents() async {
    students = await service.getStudents();

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Students"),
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          // Add Student Screen
        },
      ),

      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : ListView.builder(
              itemCount: students.length,

              itemBuilder: (context, index) {

                final student = students[index];

                return Card(

                  margin: const EdgeInsets.all(10),

                  elevation: 4,

                  child: ListTile(

                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),

                    title: Text(

                      student["profiles"] == null
                          ? ""
                          : student["profiles"]["full_name"],

                    ),

                    subtitle: Column(

                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Text(
                          "Admission: ${student["admission_number"]}",
                        ),

                        Text(
                          "Gender: ${student["gender"]}",
                        ),

                        Text(

                          student["classes"] == null
                              ? "No Class"
                              : "Class: ${student["classes"]["class_name"]}",

                        ),

                      ],

                    ),

                    trailing: Row(

                      mainAxisSize:
                          MainAxisSize.min,

                      children: [

                        IconButton(
                          icon: const Icon(
                            Icons.visibility,
                            color: Colors.blue,
                          ),
                          onPressed: () {},
                        ),

                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                            color: Colors.orange,
                          ),
                          onPressed: () {},
                        ),

                        IconButton(
                          icon: const Icon(
                            Icons.block,
                            color: Colors.red,
                          ),
                          onPressed: () {},
                        ),

                      ],


                    ),

                  ),

                );

              },

            ),

    );
  }
}