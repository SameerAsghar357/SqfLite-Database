import 'package:database/SqLite/local_database/dbHelper.dart';
import 'package:database/SqLite/local_database/dbProvider.dart';
import 'package:database/SqLite/local_database/Screens/noteApp_2ndScreen.dart';
import 'package:database/SqLite/local_database/Screens/settings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Noteapp extends StatefulWidget {
  const Noteapp({super.key});

  @override
  State<Noteapp> createState() => _NoteappState();
}

class _NoteappState extends State<Noteapp> {

  
  // Dbhelper? dbRef;

  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  //   // dbRef = Dbhelper.getInstance;
  //   // getNotes();
  //   context.read<Dbprovider>().getInitialNotes();
  // }

  // void getNotes() async {
  //   notesList = await context.read<Dbprovider>().getAlldbNotesProvider();
  // }

  // void getNotes() async {
  //   notesList = await dbRef!.getAllNotes();
  //   setState(() {});
  // }

  @override
  Widget build(BuildContext context) {
    debugPrint('bulid function');
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('NoteApp'),

        actions: [
          PopupMenuButton(
            icon: Icon(Icons.more_vert, color: Colors.grey),

            // color: Colors.black,
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SettingsPage()),
                    );
                  },
                  child: Row(
                    children: [
                      Icon(Icons.settings, color: Colors.grey.shade600),
                      SizedBox(width: 5),
                      Text('Settings'),
                    ],
                  ),
                ),
              ];
            },
          ),
        ],
      ),
      body: Consumer<Dbprovider>(
        builder: (ctx, value, _) {
          List<Map<String, dynamic>> notesList = value.getNotes();
          debugPrint('consumer function');
          return notesList.isNotEmpty
              ? ListView.builder(
                  itemCount: notesList.length,
                  itemBuilder: (_, index) {
                    return ListTile(
                      // leading: Text(
                      //   (notesList[index][Dbhelper.COLUMN_ID]).toString(),
                      // ),
                      leading: Text('${index + 1}'),
                      title: Text(notesList[index][Dbhelper.COLUMN_NAME]),
                      subtitle: Text(
                        (notesList[index][Dbhelper.COLUMN_AGE]).toString(),
                      ),
                      trailing: SizedBox(
                        // color: Colors.amber,
                        width: 80,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: () async {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AddorUpdateScreen(
                                      isUpdate: true,
                                      myid:
                                          notesList[index][Dbhelper.COLUMN_ID],
                                      title:
                                          notesList[index][Dbhelper
                                              .COLUMN_NAME],
                                      desc:
                                          notesList[index][Dbhelper.COLUMN_AGE],
                                    ),
                                  ),
                                );
                                // showModalBottomSheet(
                                //   context: context,
                                //   builder: (context) {
                                //     return bottomSheet(true, id: index);
                                //   },
                                // );
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  // color: Colors.orangeAccent,
                                ),
                                height: 40,
                                width: 40,
                                child: Icon(Icons.edit, size: 25),
                              ),
                            ),
                            InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: () async {
                                // 1st Way
                                // ctx.read<Dbprovider>().deletedbProvider(
                                //   mid: notesList[index][Dbhelper.COLUMN_ID],
                                // );
                                // 2nd Way
                                value.deletedbProvider(
                                  mid: notesList[index][Dbhelper.COLUMN_ID],
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Note Deleted'),
                                    duration: Duration(seconds: 1),
                                  ),
                                );
                                // var check = await dbRef!.deleteDB(
                                //   id: notesList[index][Dbhelper.COLUMN_ID],
                                // );
                                // getNotes();
                                // if (check) {
                                //   ScaffoldMessenger.of(context).showSnackBar(
                                //     SnackBar(
                                //       duration: Duration(seconds: 1),
                                //       content: Text('Note Deleted'),
                                //     ),
                                //   );
                                // } else {
                                //   ScaffoldMessenger.of(context).showSnackBar(
                                //     SnackBar(
                                //       content: Text('Please select right note'),
                                //     ),
                                //   );
                                // }
                              },
                              child: Container(
                                height: 40,
                                width: 40,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  // color: Colors.orangeAccent,
                                ),
                                child: Icon(
                                  Icons.delete,
                                  size: 25,
                                  color: Colors.red.shade600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                )
              : Center(child: Text('No Notes Yet'));
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddorUpdateScreen(isUpdate: false, myid: 0),
            ),
          );
          // showModalBottomSheet(
          //   context: context,
          //   builder: (context) {
          //     return bottomSheet(false);
          //   },
          // );
          // dbRef!.addNote(mName: 'SAMEER', mAge: '21');
          // getNotes();
        },
        child: Icon(Icons.add),
      ),
    );
  }

  // Widget bottomSheet(bool isUpdate, {int id = 0}) {
  //   return Container(
  //     padding: EdgeInsets.all(10),
  //     width: double.infinity,
  //     child: Column(
  //       children: [
  //         Text(
  //           isUpdate ? 'Edit Notes' : 'Add Notes',
  //           style: TextStyle(fontSize: 25),
  //         ),
  //         SizedBox(height: 15),
  //         TextFormField(
  //           keyboardType: TextInputType.text,
  //           controller: titleController,
  //           decoration: InputDecoration(
  //             hintText: 'Title',
  //             border: OutlineInputBorder(
  //               borderSide: BorderSide(width: 2, color: Colors.black),
  //               borderRadius: BorderRadius.circular(11),
  //             ),
  //           ),
  //         ),
  //         SizedBox(height: 15),
  //         TextFormField(
  //           keyboardType: TextInputType.text,
  //           controller: descController,
  //           maxLines: 4,
  //           decoration: InputDecoration(
  //             hintText: 'Description',
  //             border: OutlineInputBorder(
  //               borderSide: BorderSide(width: 2, color: Colors.black),
  //               borderRadius: BorderRadius.circular(11),
  //             ),
  //           ),
  //         ),
  //         SizedBox(height: 10),
  //         Row(
  //           children: [
  //             Expanded(
  //               child: OutlinedButton(
  //                 style: ButtonStyle(
  //                   shape: WidgetStatePropertyAll(
  //                     RoundedRectangleBorder(
  //                       borderRadius: BorderRadiusGeometry.circular(11),
  //                     ),
  //                   ),
  //                 ),
  //                 onPressed: () async {
  //                   var check = context.read<Dbprovider>().updatedbprovider(
  //                     mtitle: titleController.text,
  //                     mdesc: descController.text,
  //                     mid: notesList[id][Dbhelper.COLUMN_ID],
  //                   );
  //                   // if (isUpdate) {
  //                   //   var check = await dbRef!.updateDB(
  //                   //     title: titleController.text,
  //                   //     desc: descController.text,
  //                   //     id: notesList[id][Dbhelper.COLUMN_ID],
  //                   //   );
  //                   //   if (check) {
  //                   //     getNotes();
  //                   //     Navigator.pop(context);
  //                   //     titleController.clear();
  //                   //     descController.clear();
  //                   //   } else {
  //                   //     ScaffoldMessenger.of(context).showSnackBar(
  //                   //       SnackBar(
  //                   //         content: Text('Please fill all required fields'),
  //                   //       ),
  //                   //     );
  //                   //   }
  //                   // } else {
  //                   //   var check = await dbRef!.addNote(
  //                   //     title: titleController.text,
  //                   //     desc: descController.text,
  //                   //   );
  //                   //   getNotes();
  //                   //   Navigator.pop(context);
  //                   //   titleController.clear();
  //                   //   descController.clear();
  //                   // }
  //                 },
  //                 child: Text(isUpdate ? 'Save' : 'Add Note'),
  //               ),
  //             ),
  //             SizedBox(width: 10),
  //             Expanded(
  //               child: OutlinedButton(
  //                 style: ButtonStyle(
  //                   shape: WidgetStatePropertyAll(
  //                     RoundedRectangleBorder(
  //                       borderRadius: BorderRadiusGeometry.circular(11),
  //                     ),
  //                   ),
  //                 ),
  //                 onPressed: () {
  //                   Navigator.pop(context);
  //                 },
  //                 child: Text('Cancel'),
  //               ),
  //             ),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
