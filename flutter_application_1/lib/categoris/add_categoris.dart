import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/componant/add_custom_fild.dart';

class AddCategory extends StatefulWidget {
  const AddCategory({super.key});

  @override
  State<AddCategory> createState() => _AddCategoryState();
}

class _AddCategoryState extends State<AddCategory> {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  TextEditingController myCon = TextEditingController();
  bool isLoading = false;

  CollectionReference categories = FirebaseFirestore.instance.collection(
    'categories',
  );

  addCategory() async {
    if (formstate.currentState!.validate()) {
      try {
        isLoading = true;
        setState(() {});

        DocumentReference response = await categories.add({
          'name': myCon.text,
          'id': FirebaseAuth.instance.currentUser!.uid,
        });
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Category")),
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
                addCategory();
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
                      : Text("Add"),
            ),
    
          ],
        ),
      ),
    );
  }
}
