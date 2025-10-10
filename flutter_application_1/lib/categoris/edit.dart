import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/componant/add_custom_fild.dart';

class EditCategory extends StatefulWidget {
  final String docId;
  final String oldname;
  const EditCategory({super.key, required this.docId, required this.oldname});

  @override
  State<EditCategory> createState() => _EditCategoryState();
}

class _EditCategoryState extends State<EditCategory> {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  TextEditingController myCon = TextEditingController();
  bool isLoading = false;
  

  CollectionReference categories = FirebaseFirestore.instance.collection(
    'categories',
  );

  editCategory() async {
    
    if (formstate.currentState!.validate()) {
      try {
        isLoading = true;
        setState(() {});

          await categories.doc(widget.docId).update(
          {'name' : myCon.text}
        );
        //Navigator.of(context).push((route)=>);
        print("HEEErreeee=========");
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil("homepage", (route) => false);
      } on Exception catch (e) {
        isLoading = false;
        setState(() {});
        print("Error : $e");
        // TODO
      }
    }
            print("HEEErreeee=========");
  }
  // Future<void> addUser() {
  //   // Call the user's CollectionReference to add a new user
  //  // print("$myCon");
  //   return categories
  //       .add({'name': myCon.text})
  //       .then((value) => print("====User Added"))
  //       .catchError((error) => print("====Failed to add user: $error"));
  // }
@override
  void initState() {
    
    super.initState();

    myCon.text=widget.oldname;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Category")),
      body: Form(
        key: formstate,
        child: Column(
          children: [
            //SizedBox(
            //    height: 10,
            // ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 25),
              child: AddCustomFild(
                hint: "enter your note",
                myController: myCon,
                validate: (val) {
                  if (val == "") {
                    return "Can't be empty";
                  }
                  return null;
                },
              ),
            ),
            MaterialButton(
              onPressed: () {
                editCategory();
                //     Navigator.of(context).pop();
              },
              height: 40,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              color: Color(0xff9AAFFF),
              textColor: Colors.white,
              child:
                  isLoading
                      ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          //  padding: EdgeInsets.all(1),
                          strokeWidth: 2,
                          color: Colors.white,
                          // trackGap: 2,
                        ),
                      )
                      : Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
