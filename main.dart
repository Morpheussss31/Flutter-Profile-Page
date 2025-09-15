import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());

}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile App',
      theme: ThemeData(
        primarySwatch: Colors.yellow,
      ),
      home: ProfilePage(),
    );
  }
}



class ProfilePage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[100],
      appBar: AppBar(
        title: Text('Profile'),
        centerTitle: true,
        backgroundColor: Colors.deepPurpleAccent,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //profile picture
            Container(
              width: 160,
              height: 160,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.deepPurpleAccent,
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color:Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  )
                ],
              ),
              child: ClipOval(
                child: Image.network(''
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZTUX3aCD_w41yoN6OfUVRGifiVNOqKhdZbg&s',
                    width: 160,
                    height: 160,
                    fit: BoxFit.cover,
                )

              ),

            ),
            //name
            SizedBox(height: 20),
            Text(
              'Global Reciprocal Colleges',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
            ),
            //job title/ subtitle

            SizedBox(height: 8),
            Text(
              'Colleges of Computer Studies',
            style: TextStyle(
              fontSize: 18,
              color: Colors.deepPurpleAccent,
              fontWeight: FontWeight.w500,

            ),
            ),
            //about me section
            SizedBox(height: 30),
            Container(
              padding: EdgeInsets.all(20),
              decoration:BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(1, 3),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      'Program Description',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurpleAccent,
                  ),
                  ),
                  SizedBox(height: 10),
                  Text(
                      'Hello Im John Rey Sabdao, My Course is BS Information Technology,Im Beginner around in Program',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[700],
                    height: 1.5,
                  ),
                    textAlign: TextAlign.left,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );

  }
}