import 'package:flutter/material.dart';
import 'profile_page.dart';
void main (){
  runApp(MyApp());

}

class  MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    title: 'UI App',
    home: LoginPage(),

    );
  }
}

class LoginPage extends StatefulWidget{
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>{
  @override
  Widget build (BuildContext context){
    return Scaffold(
      body:Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,//الشاشه عموديه
          crossAxisAlignment: CrossAxisAlignment.center,//الوسط افقيا
          children: [
            Text(
              'UI App',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.blue,


            ),
            ),
            SizedBox(height:40),

            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.email),
                hintText: 'Enter your email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),

                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 15),

              ),
            ),
            SizedBox(height:20),
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.lock),
                hintText: 'Enter your password',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),

                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 15),

              ),
            ),
            SizedBox(height:20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: (){
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProfilePage()),
                  );
                  //كود ضعط الزر
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Login',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),

                ),
              ),
            ),
              TextButton(
                onPressed:(){
                  //كود اعادة تعيين كلمة مرور
                },
                child: Text(
                'Forgot Password?',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.blue,
                    decoration: TextDecoration.underline,
                ),
              ),
              ),
          ]
        )
      ),
    );
  }
}
