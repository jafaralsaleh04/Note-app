import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/componant/custom_text_fild.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController passCon = TextEditingController();
  TextEditingController emailCon = TextEditingController();
  TextEditingController forgetemailCon = TextEditingController();

  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  GlobalKey<FormState> forgetformstate = GlobalKey<FormState>();
  bool isLoading = false;

  Future signInWithGoogle() async {
    // Trigger the authentication flow
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) {
      print("===========================");
      return;
    }
    // Obtain the auth details from the request
    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    // Create a new credential
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    // Once signed in, return the UserCredential
    await FirebaseAuth.instance.signInWithCredential(credential);
    Navigator.of(context).pushReplacementNamed("homepage");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(20),
        child:
            isLoading
                ? Center(child: Center(child: CircularProgressIndicator()))
                : ListView(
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
                            "Login",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 28,
                            ),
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
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          CustnmTextFild(
                            hint: "Enter Your Email",
                            myController: emailCon,
                            validate: (val) {
                              if (val == "") {
                                return "Can't be empty";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Password",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          CustnmTextFild(
                            hint: "Enter Your Password",
                            myController: passCon,
                            validate: (val) {
                              if (val == "") {
                                return "Can't be empty";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 10),

                          InkWell(
                            onTap: () async {
                              // if(formstate.currentState!.validate())
                              // {
                              //    await FirebaseAuth.instance
                              //               .sendPasswordResetEmail(
                              //                 email: emailCon.text,
                              //               );
                              // }
                              Alert(
                                context: context,
                                title:
                                    "Please entre your email address below . We will send you a link to reset your password securely",
                                content: Form(
                                  key: forgetformstate,
                                  child: Column(
                                    children: <Widget>[
                                      TextFormField(
                                        validator: (value) {
                                          if (value == "") {
                                            return "Cant be empty";
                                          }
                                          return null;
                                        },
                                        controller: forgetemailCon,
                                        decoration: InputDecoration(
                                          icon: Icon(Icons.account_circle),
                                          labelText: 'Email',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                buttons: [
                                  DialogButton(
                                    onPressed: () async {
                                      if (forgetformstate.currentState!
                                          .validate()) {
                                        await FirebaseAuth.instance
                                            .sendPasswordResetEmail(
                                              email: forgetemailCon.text,
                                            );
                                        Navigator.pop(context);
                                      }
                                    },
                                    child: Text(
                                      "Sent",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                ],
                              ).show();

                              // Alert(
                              //   context: context,
                              //   type: AlertType.warning,
                              //   title: "Email Not verified",
                              //   desc:
                              //       "Please go to your email and verified your Account.",
                              //   buttons: [
                              //     DialogButton(
                              //       child: Text(
                              //         "Ok",
                              //         style: TextStyle(
                              //           color: Colors.white,
                              //           fontSize: 20,
                              //         ),
                              //       ),

                              //       onPressed: () => Navigator.of(context).pop(),
                              //       width: 120,
                              //     ),
                              //   ],
                              // ).show();
                              // }
                            },
                            child: Container(
                              alignment: Alignment.centerRight,
                              margin: EdgeInsets.only(top: 10, bottom: 20),
                              child: Text(
                                "Forget Password?",

                                style: TextStyle(fontSize: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    MaterialButton(
                      onPressed: () async {
                        if (formstate.currentState!.validate()) {
                          try {
                            isLoading=true;
                            setState(() {
                              
                            });
                            final credential = await FirebaseAuth.instance
                                .signInWithEmailAndPassword(
                                  email: emailCon.text,
                                  password: passCon.text,
                                );
                            if (credential.user!.emailVerified) {
                              //  if (FirebaseAuth.instance.currentUser!.emailVerified) {
                              Navigator.of(
                                context,
                              ).pushReplacementNamed("homepage");
                            } else {
                              await FirebaseAuth.instance.signOut();
                              Alert(
                                
                                context: context,
                                type: AlertType.warning,
                                title: "Email Not verified",
                                desc:
                                    "Please go to your email and verified your Account.",
                                buttons: [
                                  DialogButton(
                                    onPressed:
                                        () => Navigator.of(
                                          context,
                                        ).pushReplacementNamed("login"),
                                    width: 120,
                                    child: Text(
                                      "Ok",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                      ),
                                    ),
                                  ),
                                ],
                              ).show();
                            }

                            isLoading=false;
                            setState(() {
                              
                            });
                          } on FirebaseAuthException catch (e) {
                            print(e.code);
                            if (e.code == 'invalid-email') {
                              Alert(
                                context: context,
                                type: AlertType.error,
                                title: "Error",
                                desc: "No user found for that email.",
                              ).show();
                              print('No user found for that email.');
                            } else if (e.code == 'invalid-credential') {
                              Alert(
                                context: context,
                                type: AlertType.error,
                                title: "Wrong Password",
                                desc: "Please try again.",
                              ).show();
                              print(
                                '====================Wrong password provided for that user.',
                              );
                            }
                          }
                               isLoading=false;
                            setState(() {
                              
                            });
                        }
                      },
                      height: 60,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(200),
                      ),
                      color: Color(0xff9AAFFF),
                      child: Text("Login"),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Or Login With",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15),
                    ),
                    MaterialButton(
                      onPressed: () async {
                        GoogleSignIn();
                      },
                      padding: EdgeInsets.all(20),
                      child: Image.asset(
                        "assets/images/googleIcon2.jpg",
                        height: 55,
                        width: 55,
                      ),
                    ),

                    // MaterialButton(
                    //   onPressed: () {},
                    //   height: 60,
                    //   shape: RoundedRectangleBorder(
                    //     borderRadius: BorderRadius.circular(200),
                    //   ),
                    //   child: Text("Login With Google"),
                    //   color: Color(0xffF8B27B),
                    // ),
                    SizedBox(height: 5),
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
