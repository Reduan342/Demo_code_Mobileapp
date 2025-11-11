import 'package:flutter/material.dart';
import 'design.dart'; // your home or next screen

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _CgpaLoginPageState();
}

class _CgpaLoginPageState extends State<LoginPage> {
  final TextEditingController nameController = TextEditingController();
  String? selectedUniversity;

  final List<String> universities = [
    "North South University (NSU)",
    "BRAC University",
    "Independent University, Bangladesh (IUB)",
    "East West University (EWU)",
    "United International University (UIU)",
    "Ahsanullah University of Science & Technology (AUST)",
    "American International University-Bangladesh (AIUB)",
    "University of Asia Pacific (UAP)",
    "Daffodil International University (DIU)",
    "Green University of Bangladesh (GUB)",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4), // Light Gray
      appBar: AppBar(
        title: const Text("CGPA Calculator Login"),
        backgroundColor: const Color(0xFF2E3B55), // Dark Blue
        elevation: 3,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(Icons.school, size: 100, color: Color(0xFF2E3B55)),
                  const SizedBox(height: 20),
                  const Text(
                    "Welcome to CGPA Calculator",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E3B55),
                    ),
                  ),
                  const SizedBox(height: 30),

                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: "Your Name",
                      prefixIcon: const Icon(Icons.person, color: Color(0xFF2E3B55)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Color(0xFF2E3B55)),
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  DropdownButtonFormField<String>(
                    value: selectedUniversity,
                    items: universities
                        .map((u) => DropdownMenuItem(
                              value: u,
                              child: Text(u),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() => selectedUniversity = value);
                    },
                    decoration: InputDecoration(
                      labelText: "Select Your University",
                      prefixIcon: const Icon(Icons.school_outlined, color: Color(0xFF2E3B55)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Color(0xFF2E3B55)),
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                  const SizedBox(height: 35),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E3B55), // Dark Blue
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () {
                        if (nameController.text.isEmpty ||
                            selectedUniversity == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Please enter all fields!",
                                style: TextStyle(color: Colors.white),
                              ),
                              backgroundColor: Color(0xFFD32F2F), // Error Red
                            ),
                          );
                          return;
                        }

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HomeActivity(
                              name: nameController.text,
                              email: selectedUniversity ?? '',
                              phone: '',
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        "Continue",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
