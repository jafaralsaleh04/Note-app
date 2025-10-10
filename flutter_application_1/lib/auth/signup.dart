import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/componant/custom_text_fild.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}
class _SignupState extends State<Signup> {
  TextEditingController passCon = TextEditingController();
  TextEditingController emailCon = TextEditingController();
  TextEditingController nameCon = TextEditingController();
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  bool isLoading =false;
  @override
   bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isLoading ?
      Center(child: CircularProgressIndicator(),)
      : Container(
        
        padding: EdgeInsets.all(20),
        child: ListView(
          children: [
            Form(
              key: formstate,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 30),
                  Center(
                    child: Container(
                      height: 100,
                      width: 100,
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Color(0xff9AAFFF),
                        borderRadius: BorderRadius.circular(500),
                      ),
                      child: Image.asset(
                        "assets/images/logo.jpg",
                        width: 70,
                        height: 70,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  Text(
                    "Signup",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Signup To Continue Using App",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Username",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  CustnmTextFild(
                    hint: "Enter Your Username",
                    myController: nameCon,
                    validate: (val) {
                      if (val == "") {
                        return "Can't be empty";
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 10),
                  Text(
                    "Email",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  CustnmTextFild(
                    hint: "Enter Your Email",
                    myController: emailCon,
                    validate: (val) {
                      if (val == "") {
                        return "Can't be empty";
                      }
                      if(!isValidEmail(val!))
                      {
                        return "please enter a valid email";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Password",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  CustnmTextFild(
                    hint: "Enter Your Password",
                    myController: passCon,
                    validate: (val) {
                      if (val == "") {
                        return "Can't be empty";
                      }
                    if(val!.length<8)
                    {
                      return "Please enter 8 or higher character";
                    }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),

                ],
              ),
            ),
                              SizedBox(height: 10),
            MaterialButton(
              onPressed: () async {
                if (formstate.currentState!.validate()) {
                  try {
                     isLoading=true ;
                     setState(() {
                       
                     });
                    final credential = await FirebaseAuth.instance
                        .createUserWithEmailAndPassword(
                          email: emailCon.text,
                          password: passCon.text,
                        );

                    FirebaseAuth.instance.currentUser!.sendEmailVerification();
                    Alert(
                      context: context,
                      type: AlertType.success,
                      title: "Done",
                      desc:
                          "We have sent a mail checking to your email, please go to your mail and activate the verification.",
                      buttons: [
                        DialogButton(
                          onPressed: () => Navigator.of(context).pushReplacementNamed("login"),
                          width: 120,
                          child: Text(
                            "Ok",
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ),
                      ],
                    ).show();
                                 
             
              await FirebaseAuth.instance.signOut();

                  } on FirebaseAuthException catch (e) {
                    if (e.code == 'weak-password') {
                      print('The password provided is too weak.');
                    } else if (e.code == 'email-already-in-use') {
                      Alert(
                        context: context,
                        type: AlertType.error,
                        title: "The account already exists for that email.",
                        desc: "Please enter your email.",
                      ).show();
                      print('The account already exists for that email.');
                    }
                  } catch (e) {
                    print(e);
                  }
                  isLoading=false ;
                     setState(() {
                       
                     });
                }
              },
              height: 60,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(200),
              ),
              color: Color(0xff9AAFFF),
              child: Text("Signup"),
            ),
            SizedBox(height: 20),
            // MaterialButton(onPressed: (){},
            // height: 100,
            // //color: Colors.amber,
            // //  child: Icon(Icons.abc),
            //  child: Image.asset("googleIcon2.png",height: 5,),
            // ),
            SizedBox(height: 5),
            InkWell(
              onTap: () {
                Navigator.of(context).pushReplacementNamed("login");
              },
              child: Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: "Do you Have An Account ? "),
                      TextSpan(
                        text: "Login Now",
                        style: TextStyle(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}
