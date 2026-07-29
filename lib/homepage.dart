import 'package:flutter/material.dart';
import 'package:untitled30/start.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});
  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final _formKey = GlobalKey<FormState>();
  String name = "";
  bool change = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: const Text("Homepage"))),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              Image.asset("assets/login.png", fit: BoxFit.contain),
              SizedBox(height: 70.0),
              Center(
                child: Text(
                  "Welcome here $name",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        hintText: "Username",
                        labelText: "Enter your name",
                      ),

                      onChanged: (value) {
                        name = value;
                        setState(() {});
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Username must not be empty ";
                        }
                        return null;
                      },
                    ),

                    TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Password",
                        labelText: "Enter your password",
                      ),
                      validator: (value) {
                        final v = value?.trim() ?? "";
                        if (v.isEmpty) {
                          return "Password must not be empty";
                        }
                        if (v.length < 6) {
                          return "Password must be at least 6 characters";
                        }
                        return null;
                      },
                    ),

                    SizedBox(height: 40),
                    Material(
                      color: Theme.of(context).colorScheme.primary,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        splashColor: Colors.white.withOpacity(0.25),
                        highlightColor: Colors.white.withOpacity(0.08),
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            setState(() {
                              change = true;
                            });

                            Future.delayed(const Duration(seconds: 1), () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const StartPage(),
                                ),
                              );
                            });
                          }
                        },

                        child: AnimatedContainer(
                          duration: Duration(seconds: 2),
                          height: 40,
                          width: 120,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child:
                                change
                                    ? Icon(
                                      Icons.check,
                                  color: Theme.of(context).colorScheme.primary,                                      size: 20,
                                    )
                                    : Text(
                                      "Login",
                                      style: TextStyle(
                                        color: Theme.of(context).colorScheme.primary,
                                        fontSize: 20,
                                      ),
                                    ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
