import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      appBar: AppBar(backgroundColor: Colors.blue),
      bottomSheet: Padding(
        padding: const EdgeInsets.all(15),
        child: ElevatedButton(
          onPressed: () {},
          child: Text("Bottom Sheet Button"),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: Text("Logout"),
                      icon: Icon(Icons.logout),
                      content: Text("Are you sure you want to logout"),
                      actions: [
                        ElevatedButton(onPressed: () {}, child: Text("No")),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text("Yes"),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Text("Open Alert Dialog"),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  showDragHandle: true,
                  builder: (context) {
                    return ListView(
                      children: [
                        ListTile(title: Text("This is title")),
                        ListTile(title: Text("This is title")),
                        ListTile(title: Text("This is title")),
                        ListTile(title: Text("This is title")),
                      ],
                    );
                  },
                );
              },
              child: Text("Open Bottom Sheet"),
            ),
          ],
        ),
      ),
    );
  }
}
