import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'package:my_app/widgets/custom_input_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _pass = TextEditingController();

  final TextEditingController _confirmPass = TextEditingController();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _userNameController = TextEditingController();

  final TextEditingController _firstNameController = TextEditingController();

  final TextEditingController _lastNameController = TextEditingController();

  final TextEditingController _phoneController = TextEditingController();

  @override
  void dispose() {
    _pass.dispose();
    _confirmPass.dispose();
    _emailController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Sign Up",
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Segoe UI',
            fontSize: 20,
            // shadows: [
            //   Shadow(
            //     color: Color(0xba000000),
            //     offset: Offset(0, 3),
            //     blurRadius: 6,
            //   ),
            // ],
          ),
        ),
        leading: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => LoginScreen()),
            );
          },
          child: Icon(Icons.arrow_back, color: Colors.white),
        ),
        backgroundColor: Colors.black,
        elevation: 0.0,
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 15.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 5,
                blurRadius: 7,
                offset: Offset(0, 3),
              ),
            ],
          ),
          width: screenWidth,
          height: screenHeight,
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  SizedBox(height: 20.0),
                  Text(
                    'Welcome to SkillMate',
                    style: TextStyle(
                      fontFamily: 'Segoe UI',
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff000000),
                    ),
                    textAlign: TextAlign.left,
                  ),
                  SizedBox(height: 20.0),

                  // First Name
                  CustomInputField(
                    controller: _firstNameController,
                    placeholderText: "First Name",
                    prefixIcon: Icons.person_outline,
                    obscureText: false,
                    keyboardType: TextInputType.text,
                  ),
                  SizedBox(height: 14.0),

                  // Last Name
                  CustomInputField(
                    controller: _lastNameController,
                    placeholderText: "Last Name",
                    prefixIcon: Icons.person_outlined,
                    obscureText: false,
                    keyboardType: TextInputType.text,
                  ),
                  SizedBox(height: 14.0),

                  // Username
                  CustomInputField(
                    controller: _userNameController,
                    placeholderText: "User Name",
                    prefixIcon: Icons.person_outlined,
                    obscureText: false,
                    keyboardType: TextInputType.text,
                  ),
                  SizedBox(height: 14.0),

                  // Email
                  CustomInputField(
                    controller: _emailController,
                    placeholderText: "Email Address",
                    prefixIcon: Icons.email_outlined,
                    obscureText: false,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: 14.0),

                  // Phone
                  CustomInputField(
                    controller: _phoneController,
                    placeholderText: "Phone Number",
                    prefixIcon: Icons.phone_outlined,
                    obscureText: false,
                    keyboardType: TextInputType.number,
                  ),
                  SizedBox(height: 14.0),

                  // Password
                  CustomInputField(
                    controller: _pass,
                    placeholderText: "Password",
                    prefixIcon: Icons.lock_outline,
                    obscureText: true,
                    keyboardType: TextInputType.text,
                  ),
                  SizedBox(height: 14.0),

                  // Confirm Password
                  CustomInputField(
                    controller: _confirmPass,
                    placeholderText: "Confirm Password",
                    prefixIcon: Icons.lock_outline,
                    obscureText: true,
                    keyboardType: TextInputType.text,
                  ),
                  SizedBox(height: 20.0),

                  // Submit Button
                  SizedBox(
                    height: 55.0,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          if (_pass.text != _confirmPass.text) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Passwords do not match!"),
                                backgroundColor: Colors.redAccent,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                            return;
                          }

                          // Proceed with submission
                          print("Form submitted successfully");
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        elevation: 0.0,
                        minimumSize: Size(screenWidth, 150),
                        padding: EdgeInsets.symmetric(horizontal: 30),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(0)),
                        ),
                      ),
                      child: Ink(
                        decoration: BoxDecoration(
                          boxShadow: <BoxShadow>[
                            BoxShadow(
                              color: Colors.black,
                              offset: Offset(1.1, 1.1),
                              blurRadius: 10.0,
                            ),
                          ],
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        child: Container(
                          alignment: Alignment.center,
                          child: Text(
                            "Continue",
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontSize: 25),
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 8.0),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
