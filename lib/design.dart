import 'package:flutter/material.dart';

class HomeActivity extends StatelessWidget {
  final String name;
  final String email;
  final String phone;

  const HomeActivity({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
  });

  mysnackbar(messege, context) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(messege)));
  }

  myalartdialouge(context) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Alert !'),
          content: const Text('Do You want Add a card ?'),
          actions: [
            TextButton(
              onPressed: () {
                mysnackbar("Add to card Success", context);
                Navigator.of(context).pop();
              },
              child: const Text("Yes"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("No"),
            ),
          ],
        );
      },
    );
  }

  Widget buildProduct(BuildContext context, String A) {
    return Column(
      children: [
        Container(height: 100, width: 100, child: Image.network(A)),
        const SizedBox(height: 5),
        ElevatedButton(
          onPressed: () {
            myalartdialouge(context);
          },
          child: const Text('Add to cart'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MY App"),
        titleSpacing: 10,
        toolbarHeight: 60,
        elevation: 0,
        backgroundColor: const Color(0xFF2E3B55), // Dark Blue
        actions: [
          IconButton(
            onPressed: () => mysnackbar("I am Comments", context),
            icon: const Icon(Icons.comment),
          ),
          IconButton(
            onPressed: () => mysnackbar("I am Search", context),
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () => mysnackbar("I am Setting", context),
            icon: const Icon(Icons.settings),
          ),
          IconButton(
            onPressed: () => mysnackbar("I am email", context),
            icon: const Icon(Icons.email),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        elevation: 10,
        backgroundColor: const Color(0xFF1F2A44), // Darker Blue
        child: const Icon(Icons.add),
        onPressed: () {
          mysnackbar("I am floating action button", context);
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color(0xFF4B6C9B), // Accent Blue-Gray
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
        onTap: (int index) {
          if (index == 0) mysnackbar("I am Home", context);
          if (index == 1) mysnackbar("I am Search", context);
          if (index == 2) mysnackbar("I am Settings", context);
        },
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(name),
              accountEmail: Text(email),
              decoration: const BoxDecoration(
                color: Color(0xFF2E3B55), // Dark Blue
              ),
            ),
            ListTile(
              title: Text("Phone: $phone"),
              leading: const Icon(Icons.phone),
            ),
          ],
        ),
      ),
    );
  }
}
