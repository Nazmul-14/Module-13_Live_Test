import 'package:flutter/material.dart';

class ContactList extends StatelessWidget {
  const ContactList({super.key});

  @override
  Widget build(BuildContext context) {

    final contacts = [
      {"name": "Jawad", "number": "01877-777777"},
      {"name": "Ferdous", "number": "01677-777777"},
      {"name": "Hasan", "number": "01745-000000"},
      {"name": "Nazmul", "number": "01745-000000"},
      {"name": "Ratul", "number": "01745-1111111"},
      {"name": "Jisan", "number": "01745-000000"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Contact List",
        style: TextStyle(
          fontSize: 27,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        ),
        backgroundColor: Colors.grey.shade700,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              decoration: InputDecoration(
                hintText: "Hasan",
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(3),
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
              ),
            ),
            SizedBox(height: 12),
            TextFormField(
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                hintText: "01745-000000",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(3),
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
              ),
            ),
            SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 45),
                backgroundColor: Colors.blueGrey,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              onPressed: () {},
              child: Text(
                "Add",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
            SizedBox(height: 40),
            Expanded(
              child: ListView.builder(
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  final contact = contacts[index];
                  return Card(
                    color: Colors.grey.shade300,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: ListTile(
                      leading: Icon(Icons.person, color: Colors.brown,size: 35,),
                      title: Text(
                        contact["name"]!,
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                        ),
                      ),
                      subtitle: Text(contact["number"]!),
                      trailing: Icon(Icons.call, color: Colors.blue),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
