import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_3/componant/custom_text_fild.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController passCon = TextEditingController();
  TextEditingController emailCon = TextEditingController();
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
                  "Login",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
                ),
                SizedBox(height: 10),
                Text(
                  "Login To Continue Using App",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 20),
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
                      .signInWithEmailAndPassword(
                        email: emailCon.text,
                        password: passCon.text,
                      );
                  Navigator.of(context).pushReplacementNamed("homepage");
                } on FirebaseAuthException catch (e) {
                  if (e.code == 'user-not-found') {
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.error,
                      animType: AnimType.rightSlide,
                      title: 'Dialog Title',
                      desc: 'Dialog description here.............',
                    ).show();
                    print('No user found for that email.');
                  } else if (e.code == 'wrong-password') {
                    AwesomeDialog(
                      context: context,
                      dialogType: DialogType.warning,
                      animType: AnimType.rightSlide,
                      title: 'Error',
                      desc: 'wrong-password',
                      btnCancelOnPress: () {},
                      btnOkOnPress: () {},
                    )..show();
                    print('Wrong password provided for that user.');
                  }
                }
              },
              height: 60,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(200),
              ),
              child: Text("Login"),
              color: Color(0xff9AAFFF),
            ),
            SizedBox(height: 20),
            Text(
              "Or Login With",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15),
            ),
            // MaterialButton(onPressed: (){},
            // height: 100,
            // //color: Colors.amber,
            // //  child: Icon(Icons.abc),
            //  child: Image.asset("googleIcon2.png",height: 5,),
            // ),
            SizedBox(height: 10),
            MaterialButton(
              onPressed: () {},
              height: 60,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(200),
              ),
              child: Text("Login With Google"),
              color: Color(0xffF8B27B),
            ),
            SizedBox(height: 20),
            InkWell(
              onTap: () {
                Navigator.of(context).pushReplacementNamed("signup");
              },
              child: Center(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: "Dont Have An Account?"),
                      TextSpan(
                        text: "Register Now",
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
