import 'package:database/SqLite/local_database/dbHelper.dart';
import 'package:flutter/material.dart';

class Dbprovider extends ChangeNotifier {
  Dbhelper dbRef = Dbhelper.getInstance;

  List<Map<String, dynamic>> notesListProvider = [];

  Future<List<Map<String, dynamic>>> getAlldbNotesProvider() async {
    notesListProvider = await dbRef.getAllNotes();
    return notesListProvider;
  }

  void getInitialNotes() async{
    notesListProvider = await dbRef.getAllNotes();
    notifyListeners();
  }

  List<Map<String, dynamic>> getNotes() => notesListProvider;

  Future<bool> addNotedbProvider({
    required String mtitle,
    required String mdesc,
  }) async {
    // var db = await getDB();
    var check = await dbRef.addNote(title: mtitle, desc: mdesc);
    notesListProvider = await dbRef.getAllNotes();
    notifyListeners();
    return check;
  }

  Future<bool> updatedbprovider({
    required String mtitle,
    required String mdesc,
    required int mid,
  }) async {
    var check = await dbRef.updateDB(title: mtitle, desc: mdesc, id: mid);
    notesListProvider = await dbRef.getAllNotes();
    notifyListeners();
    return check;
  }

  Future<bool> deletedbProvider({required int mid}) async {
    var check = await dbRef.deleteDB(id: mid);
    notesListProvider = await dbRef.getAllNotes();
    notifyListeners();
    return check;
  }
}
