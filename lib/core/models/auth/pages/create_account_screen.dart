
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/core/models/auth/manger/auth_provider.dart';
import 'package:todo/core/models/auth/pages/login_screen.dart';

class CreateAccountScreen extends StatelessWidget {
  static const String routeName = 'create';

   CreateAccountScreen({super.key});

  GlobalKey<FormState>formkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    var theme = Theme.of(context);
    return ChangeNotifierProvider(
      create:  (context) => AuthProvider(),
      child: Container(
        decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            image: const DecorationImage(
                image: AssetImage('assets/images/auth_background.png'),
                fit: BoxFit.cover)),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Consumer<AuthProvider>(
              builder: (context, provider, child) {
                return Form(
                  key:formkey ,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Spacer(
                        flex: 2,
                      ),
                      const Text(
                        'Creae Account',
                        style: TextStyle(fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue

                        ),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      TextFormField(
                        controller: provider.nameController,
                        validator: (value) {
                          if(value==null||value.trim().isEmpty){
                            return 'invalid Name';
                          }else{
                            return null;
                          }
                        },
                        decoration: InputDecoration(

                            hintText: "Name",
                            labelText: 'Name',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: const BorderSide(color: Colors.blue))),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      TextFormField(
                        controller: provider.emailController,
                        validator: (value) {
                          if(value==null||value.trim().isEmpty){
                            return 'invalid Email';
                          }
                          else if( !RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                              .hasMatch(value)){
                            return 'Email is not correct';
                          }

                          else{
                            return null;
                          }
                        },

                        decoration: InputDecoration(
                            hintText: "email",
                            labelText: 'email',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: const BorderSide(color: Colors.blue))),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      TextFormField(
                        controller: provider.phoneController,
                        validator: (value) {
                          if(value==null||value.trim().isEmpty){
                            return 'invalid phone number';
                          }else{
                            return null;
                          }
                        },

                        decoration: InputDecoration(
                            hintText: "phone",
                            labelText: 'phone',
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: const BorderSide(color: Colors.blue))),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      TextFormField(
                        controller: provider.passwordController,
                        validator: (value) {
                          if(value==null||value.trim().isEmpty){
                            return 'invalid password';
                          }else if(value.length<6){
                            return 'password must be more than 6 number';
                          }
                          else{
                            return null;
                          }
                        },

                        obscureText:provider.isSecure,
                        obscuringCharacter: '*',
                        decoration: InputDecoration(
                            hintText: "password",
                            labelText: 'password',
                            suffixIcon: IconButton(onPressed: (){
                              provider.changeSecure();

                            },
                              icon: Icon(provider.isSecure?Icons.visibility_off:Icons.visibility),

                            ),


                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: const BorderSide(color: Colors.blue))
                        ),

                      ),
                      SizedBox(
                        height: height * 0.03,
                      ),
                      InkWell(
                        onTap: (){
                          if(formkey.currentState!.validate()) {
                            provider.createAccount(context);
                          }},

                        child: Container(

                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: Colors.blue,
                              borderRadius: BorderRadius.circular(15)

                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Create Account',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: Colors.white),),
                              Icon(Icons.logout,color: Colors.white,)
                            ],
                          ),
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, LoginScreen.routeName);
                          }, child: const Text("You have Account.?  Login"))
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
