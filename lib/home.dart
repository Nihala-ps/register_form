import 'package:flutter/material.dart';

class Hompage extends StatefulWidget {
  const Hompage({super.key});

  @override
  State<Hompage> createState() => _HompageState();
}

class _HompageState extends State<Hompage> {
  bool flutterSelected = false;
  String selectedGender = "Male";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("homepage"),
        backgroundColor: Colors.amberAccent,
        // leading: Icon(Icons.menu),
        actions: [Icon(Icons.favorite), Icon(Icons.shopping_bag)],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage("asset/images/imagesss.jpg"),
                // child: Text(
                //   "nihala ",
                //   style: TextStyle(color: Colors.amber, fontSize: 50),
                // ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              subtitle: Text("open the tab"),
              trailing: Icon(Icons.notification_add),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Card(
              child: Text(
                "FLOWERS",
                style: TextStyle(
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            SizedBox(height: 12),

            Image.asset("asset/images/imagesss.jpg"),

            // SizedBox(height: 15),
            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: TextField(
            //     decoration: InputDecoration(
            //       prefixIcon: Icon(Icons.person),
            //       border: OutlineInputBorder(),
            //       labelText: 'Enter Name',
            //       hintText: 'Enter Your Name',
            //     ),
            //   ),
            // ),

            // Container(
            //   decoration: BoxDecoration(
            //     color: const Color.fromARGB(255, 219, 217, 213),
            //     borderRadius: BorderRadius.circular(12),
            //   ),
            //   child: TextField(
            //     decoration: InputDecoration(
            //       border: InputBorder.none,
            //       labelText: 'Enter Name',
            //       hintText: 'Enter Your Name',
            //     ),
            //   ),
            // ),

            // Padding(
            //   padding: const EdgeInsets.all(8.0),
            //   child: Image.asset(name)
            // ),
            Row(
              children: [
                Checkbox(
                  value: flutterSelected,
                  onChanged: (value) {
                    setState(() {
                      flutterSelected = value!;
                    });
                  },
                ),
                const Text("I know Flutter"),
              ],
            ),

            RadioListTile<String>(
              title: const Text("anu"),
              value: "Male",
              groupValue: selectedGender,
              onChanged: (value) {
                setState(() {
                  selectedGender = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text("sinu"),
              value: "Female",
              groupValue: selectedGender,
              onChanged: (value) {
                setState(() {
                  selectedGender = value!;
                });
              },
            ),
            RadioListTile<String>(
              title: const Text("ram"),
              value: "Other",
              groupValue: selectedGender,
              onChanged: (value) {
                setState(() {
                  selectedGender = value!;
                });
              },
            ),
          ],
        ),
      ),
      floatingActionButton: IconButton(
        onPressed: () {
          //navigtr push
        },
        icon: Icon(Icons.message, size: 31),
      ),
    );
  }
}
