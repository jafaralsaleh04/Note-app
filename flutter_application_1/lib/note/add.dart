import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/note/view.dart';

class AddNote extends StatefulWidget {
  final String docid;
  const AddNote({super.key, required this.docid});

  @override
  State<AddNote> createState() => _AddNoteState();
}

class _AddNoteState extends State<AddNote> {
  final TextEditingController noteCon = TextEditingController();
  bool isLoading = false;

  addnote() async {
    CollectionReference collectionnote = FirebaseFirestore.instance
        .collection('categories')
        .doc(widget.docid)
        .collection("note");
    try {
      isLoading = true;
      setState(() {});

      DocumentReference response = await collectionnote.add({
        'note': noteCon.text,
      });
      //Navigator.of(context).push((route)=>);
      print("HEEErreeee=========");
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => NoteView(categoryId: widget.docid),
        ),
      );
    } on Exception catch (e) {
      isLoading = false;
      setState(() {});
      print("Error : $e");
      // TODO
    }
  }
  @override
  void dispose() {
    // TODO: implement dispose
    noteCon.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (noteCon.text.isEmpty) {
            Navigator.of(context).pop();
          } else {
            addnote();
          }
        },
        backgroundColor: Color(0xff9AAFFF),
        child: Icon(Icons.check),
      ),
      appBar: AppBar(title: Text("Add New Note")),
      body:isLoading?
      Center(child: CircularProgressIndicator())
      : Padding(
        padding: EdgeInsets.all(10),
        child: TextFormField(
          maxLines: null,
          
          controller: noteCon,
          style: TextStyle(-
            height: 2,
            fontSize: 18),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: "Your note",
          ),
        ),
      ),
    );
  }
}
