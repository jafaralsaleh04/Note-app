import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/note/view.dart';

class EditNote extends StatefulWidget {
  final String categorydocid;
  final String notedocid;
  final String val;
  const EditNote({super.key, required this.categorydocid, required this.notedocid, required this.val});

  @override
  State<EditNote> createState() => _EditNoteState();
}

class _EditNoteState extends State<EditNote> {
  final TextEditingController noteCon = TextEditingController();
  bool isLoading = false;

  editnote() async {
    CollectionReference collectionnote = FirebaseFirestore.instance
        .collection('categories')
        .doc(widget.categorydocid)
        .collection("note");
    try {
      isLoading = true;
      setState(() {});

      await collectionnote.doc(widget.notedocid).update({
        'note': noteCon.text,
      });
      //Navigator.of(context).push((route)=>);
      print("HEEErreeee=========");
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => NoteView(categoryId: widget.categorydocid),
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
  void initState() {
    // TODO: implement initState
    noteCon.text=widget.val;
    super.initState();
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
            editnote();
          }
        },
        backgroundColor: Color(0xff9AAFFF),
        child: Icon(Icons.check),
      ),
      appBar: AppBar(title: Text("Note")),
      body: isLoading?
      Center(
        child: CircularProgressIndicator(),
      )
      : Padding(
        padding: EdgeInsets.all(10),
        child: TextFormField(
          maxLines: null,
          
          controller: noteCon,
          style: TextStyle(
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
