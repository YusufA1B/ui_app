import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            CircleAvatar(
                radius: 50,
               child: Icon(Icons.person,size:50),

            ),
            SizedBox(height: 30),
            Text("name"),
            SizedBox(height: 10),
            Text("email"),

            Row(


              children: [
                Icon(Icons.info),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "information",
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

              ],
            ),

          ],

        ),

      ),
    );
  }
}


