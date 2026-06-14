import 'package:flutter/material.dart';
import 'package:flutter_application_8/providers/Auth_Provider.dart';
import 'package:flutter_application_8/widgets/TextFormField.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final formkey = GlobalKey<FormState>();
  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();
    return Scaffold(
      body: Form(
        key: formkey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Textformfield(
              controller: emailcontroller,
              icon: Icons.email,
              name: "Email",
            ),
            SizedBox(height: 20),
            Textformfield(
              controller: passwordcontroller,
              icon: Icons.password,
              name: "Password",
            ),
            ElevatedButton(
              onPressed: () async {
                if (formkey.currentState!.validate()) {
                  await provider.login(
                    emailcontroller.text,
                    passwordcontroller.text,
                  );
                  if (provider.auth_model!.statusCode == true) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Placeholder()),
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(provider.auth_model!.message),
                        backgroundColor: Colors.green,
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(provider.auth_model!.message),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                }
              },
              child: Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
