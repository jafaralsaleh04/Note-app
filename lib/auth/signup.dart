import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_3/componant/custom_text_fild.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController passCon = TextEditingController();
  TextEditingController emailCon = TextEditingController();
  TextEditingController nameCon = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(20),
        child: ListView(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 40),
                Center(
                  child: Container(
                    height: 100,
                    width: 100,
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Color(0xff9AAFFF),
                      borderRadius: BorderRadius.circular(500),
                    ),
                    // child: Image.asset(
                    //   "images/logo.jpg",
                    //   width: 70,
                    //   height: 70,
                    //   fit: BoxFit.cover,
                    // ),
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
                ),
                SizedBox(height: 10),

                Container(
                  alignment: Alignment.centerRight,
                  margin: EdgeInsets.only(top: 10, bottom: 20),
                  child: Text(
                    "Forget Password?",

                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            MaterialButton(
              onPressed: () async {
                try {
                  final credential = await FirebaseAuth.instance
                      .createUserWithEmailAndPassword(
                        email: emailCon.text,
                        password: passCon.text,
                      );
                    Navigator.of(context).pushReplacementNamed("homepage");
                } on FirebaseAuthException catch (e) {
                  if (e.code == 'weak-password') {
                    print('The password provided is too weak.');
                  } else if (e.code == 'email-already-in-use') {
                    print('The account already exists for that email.');
                  }
                } catch (e) {
                  print(e);
                }
              },
              height: 60,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(200),
              ),
              child: Text("Signup"),
              color: Color(0xff9AAFFF),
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
