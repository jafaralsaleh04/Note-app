import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/categoris/edit.dart';
import 'package:flutter_application_1/note/view.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  GlobalKey<ScaffoldState> scafoldkey = GlobalKey();
  bool isLoading = true;
  List data = [];

  getData() async {
    // isLoading = true;
    // setState(() {});
    QuerySnapshot querySnapshot =
        await FirebaseFirestore.instance
            .collection("categories")
            .where('id', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
            .get();
    data.addAll(querySnapshot.docs);
    isLoading = false;
    setState(() {});
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scafoldkey,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed("addcategory");
        },
        backgroundColor: Color(0xff9AAFFF),
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Text("homePage", style: TextStyle()),
        actions: [
          IconButton(
            onPressed: () async {
              GoogleSignIn googleSignIn = GoogleSignIn();
              googleSignIn.disconnect();
              await FirebaseAuth.instance.signOut();
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil("login", (Route) => false);
            },
            icon: Icon(Icons.exit_to_app),
          ),
        ],
      ),
      body:
          isLoading
              ? Center(child: CircularProgressIndicator())
              : GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 175,
                ),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder:
                              (context) => NoteView(categoryId: data[index].id),
                        ),
                      );
                    },
                    onLongPress: () {
                      showModalBottomSheet(
                        context: context,
                        isDismissible: true,
                        builder: (context) {
                          return SizedBox(
                            height: 135,
                            width: 1000,
                            child: Column(
                              children: [
                                SizedBox(height: 10),
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey,
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  height: 10,
                                  width: 80,
                                ),
                                ListTile(
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder:
                                            (context) => EditCategory(
                                              docId: data[index].id,
                                              oldname: data[index]['name'],
                                            ),
                                      ),
                                    );
                                  },
                                  leading: Icon(Icons.edit),
                                  title: Text("Edit"),
                                ),
                                ListTile(
                                  onTap: () {
                                    Alert(
                                      context: context,
                                      type: AlertType.warning,
                                      title: "Warning",
                                      desc:
                                          "This item will be deleted , Are you sure ?.",
                                      buttons: [
                                        DialogButton(
                                          onPressed: () async {
                                            try {
                                              await FirebaseFirestore.instance
                                                  .collection("categories")
                                                  .doc(data[index].id)
                                                  .delete();
                                              print("======succes");
                                              // Navigator.of(context).pop();
                                            } on Exception catch (e) {
                                              print(
                                                "=========================$e",
                                              );
                                              // TODO[]
                                            }
                                            Navigator.of(
                                              context,
                                            ).pushReplacementNamed("homepage");
                                          },
                                          color: Color.fromRGBO(
                                            0,
                                            179,
                                            134,
                                            1.0,
                                          ),
                                          child: Text(
                                            "Yes",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 20,
                                            ),
                                          ),
                                        ),
                                        DialogButton(
                                          onPressed:
                                              () => Navigator.pop(context),
                                          color: Color.fromRGBO(179, 0, 0, 1),
                                          child: Text(
                                            "No",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 20,
                                            ),
                                          ),
                                          //    gradient: LinearGradient(
                                          // colors: [
                                          //   Color.fromRGBO(116, 116, 191, 1.0),
                                          //   Color.fromRGBO(52, 138, 199, 1.0),
                                          // ],
                                          //    ),
                                        ),
                                      ],
                                    ).show();
                                  },
                                  leading: Icon(Icons.delete),
                                  iconColor: Colors.red,
                                  title: Text(
                                    "Delete",
                                    style: TextStyle(color: Colors.red),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );

                      // scafoldkey.currentState!.showBottomSheet(
                      //   (context) => Container(
                      //     height: 135,
                      //     width: 1000,
                      //     child: Column(
                      //       children: [
                      //         SizedBox(height: 10),
                      //         Container(
                      //           decoration: BoxDecoration(
                      //             color: Colors.grey,
                      //             borderRadius: BorderRadius.circular(50),
                      //           ),
                      //           height: 10,
                      //           width: 80,
                      //         ),
                      //         ListTile(
                      //           leading: Icon(Icons.edit),
                      //           title: Text("Edit"),
                      //         ),
                      //         ListTile(
                      //           leading: Icon(Icons.delete),
                      //           title: Text("Delete"),
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // );
                      // Alert(
                      //   context: context,
                      //   type: AlertType.warning,
                      //   title: "Warning",
                      //   desc: "This item will be deleted , Are you sure ?.",
                      //   buttons: [
                      //     DialogButton(
                      //       onPressed: () async {
                      //         try {
                      //           await FirebaseFirestore.instance
                      //               .collection("categories")
                      //               .doc(data[index].id)
                      //               .delete();
                      //               print("======succes");
                      //              // Navigator.of(context).pop();
                      //         } on Exception catch (e) {
                      //           print("=========================$e");
                      //           // TODO
                      //         }
                      //         Navigator.of(
                      //           context,
                      //         ).pushReplacementNamed("homepage");
                      //       },
                      //       color: Color.fromRGBO(0, 179, 134, 1.0),
                      //       child: Text(
                      //         "Yes",
                      //         style: TextStyle(
                      //           color: Colors.white,
                      //           fontSize: 20,
                      //         ),
                      //       ),
                      //     ),
                      //     DialogButton(
                      //       onPressed: () => Navigator.pop(context),
                      //       color: Color.fromRGBO(179, 0, 0, 1),
                      //       child: Text(
                      //         "No",
                      //         style: TextStyle(
                      //           color: Colors.white,
                      //           fontSize: 20,
                      //         ),
                      //       ),
                      //       //    gradient: LinearGradient(
                      //       // colors: [
                      //       //   Color.fromRGBO(116, 116, 191, 1.0),
                      //       //   Color.fromRGBO(52, 138, 199, 1.0),
                      //       // ],
                      //       //    ),
                      //     ),
                      //   ],
                      // ).show();
                    },
                    child: Card(
                      child: Container(
                        padding: EdgeInsets.all(10),
                        height: 100,
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/folderLogo22.png",
                              height: 100,
                            ),
                            SizedBox(height: 8),
                            Text(
                              data[index]['name'],
                              // data[index].id,
                              style: TextStyle(fontSize: 16),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
    );
  }
}
