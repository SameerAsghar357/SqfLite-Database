
import 'package:database/SqLite/local_database/dbProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class AddorUpdateScreen extends StatelessWidget {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  bool isUpdate;
  int myid;
  String? title;
  String? desc;

  AddorUpdateScreen({
    super.key,
    required this.isUpdate,
    required this.myid,
    this.title,
    this.desc,
  });

  @override
  Widget build(BuildContext context) {
    if (isUpdate) {
      titleController.text = title ?? '';
      descController.text = desc ?? '';
    }
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
        width: double.infinity,
        child: Column(
          children: [
            Text(
              isUpdate ? 'Edit Notes' : 'Add Notes',
              style: TextStyle(fontSize: 25),
            ),
            SizedBox(height: 15),
            TextFormField(
              keyboardType: TextInputType.text,
              controller: titleController,
              decoration: InputDecoration(
                hintText: 'Title',
                border: OutlineInputBorder(
                  borderSide: BorderSide(width: 2, color: Colors.black),
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
            ),
            SizedBox(height: 15),
            TextFormField(
              keyboardType: TextInputType.text,
              controller: descController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'Description',
                border: OutlineInputBorder(
                  borderSide: BorderSide(width: 2, color: Colors.black),
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: ButtonStyle(
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(11),
                        ),
                      ),
                    ),
                    onPressed: () async {
                      var title = titleController.text;
                      var desc = descController.text;
                      if (title.isEmpty && desc.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Note cannot be empty filling one feild at least is required',
                            ),
                            duration: Duration(seconds: 1),
                          ),
                        );
                      } else {
                        if (isUpdate) {
                          var check = await context
                              .read<Dbprovider>()
                              .updatedbprovider(
                                mtitle: title,
                                mdesc: desc,
                                mid: myid,
                              );

                          if (check) {
                            Navigator.pop(context);
                            titleController.clear();
                            descController.clear();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Changes Saved'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          } else {}
                        } else {
                          var check = await context
                              .read<Dbprovider>()
                              .addNotedbProvider(mtitle: title, mdesc: desc);
                          if (check) {
                            Navigator.pop(context);
                            titleController.clear();
                            descController.clear();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Note Added'),
                                duration: Duration(seconds: 1),
                              ),
                            );
                          } else {}
                        }
                      }
                    },
                    child: Text(isUpdate ? 'Save Changes' : 'Add Note'),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton(
                    style: ButtonStyle(
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(11),
                        ),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('Cancel'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
