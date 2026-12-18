import 'package:flutter/material.dart';

class Listvieww extends StatefulWidget {
  const Listvieww({super.key});

  @override
  State<Listvieww> createState() => _ListviewwState();
}

class _ListviewwState extends State<Listvieww> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView.builder(
      //  scrollDirection: Axis.horizontal,
        itemCount: studentdetails.length,
        itemBuilder: (context, index) {
          var std = studentdetails[index];

          return Card(
            color: const Color.fromARGB(255, 243, 232, 199),
            child: ListTile(
              leading: Image.network(std.image.toString()),
              title: Text(std.name.toString()),
              subtitle: Text("mark is : ${std.mark}"),
            ),
          );
        },
      ),
    );
  }
}

class Students {
  String? name;
  String? image;
  int? mark;

  Students({required this.name, required this.image, required this.mark});
}

List<Students> studentdetails = [


  Students(
    name: "nihala",
    image:
        "https://png.pngtree.com/png-clipart/20250123/original/pngtree-a-cheerful-young-student-with-long-png-image_20325474.png",
    mark: 99,
  ),
  Students(
    name: "anu",
    image:
        "https://png.pngtree.com/png-clipart/20250123/original/pngtree-a-cheerful-young-student-with-long-png-image_20325474.png",
    mark: 55,
  ),
  Students(
    name: "sinu",
    image:
        "https://png.pngtree.com/png-clipart/20250123/original/pngtree-a-cheerful-young-student-with-long-png-image_20325474.png",
    mark: 99,
  ),
];
