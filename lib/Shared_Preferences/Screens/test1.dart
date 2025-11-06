import 'package:database/Shared_Preferences/test1_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class Test1 extends StatelessWidget {
  Test1({super.key});

  TextEditingController textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Test1Provider>(context);
    print('build');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple.shade300,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Shared Preferences', style: TextStyle(color: Colors.white)),
            IconButton(
              onPressed: () {
              },
              icon: Icon(Icons.logout),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
        child: Column(
          children: [
            TextFormField(
              controller: textController,
              decoration: InputDecoration(
                hintText: 'Enter Something',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 50),
            Center(
              child: Consumer<Test1Provider>(
                builder: (context, value, child) {
                  print('consumer');
                  return Text(value.getTitle, style: TextStyle(fontSize: 50));
                },
              ),
            ),
            SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MaterialButton(
                  color: Colors.deepPurpleAccent.shade100,
                  shape: Border.all(),
                  onPressed: () {
                    provider.addValue();
                  },
                  child: Center(child: Text('Add')),
                ),
                MaterialButton(
                  color: Colors.deepPurpleAccent.shade100,
                  shape: Border.all(),
                  onPressed: () {
                    provider.retreiveOrDelete(true);
                  },
                  child: Center(child: Text('Retreive')),
                ),
                MaterialButton(
                  color: Colors.deepPurpleAccent.shade100,
                  shape: Border.all(),
                  onPressed: () {
                    provider.retreiveOrDelete(false);
                  },
                  child: Center(child: Text('Delete')),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
