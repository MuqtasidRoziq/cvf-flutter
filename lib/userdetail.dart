import 'package:flutter/material.dart';
import 'components/myproject.dart';

class DetailUser extends StatelessWidget {
  const DetailUser({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail"),
        backgroundColor: Colors.lightBlue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(5)),
        ),
      ),
      body: Center(
        child: ListView(
          children: [
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.fromLTRB(0, 20, 0, 20),
              margin: EdgeInsets.fromLTRB(40, 0, 40, 0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.lightBlue),
                borderRadius: BorderRadius.circular(10),
                color: Colors.lightBlue,
                boxShadow: [BoxShadow(
                  color: Colors.grey,
                  offset: Offset(3, 3),
                  blurRadius: 10
                )]
              ),
              child: Column(
                children: [
                  Center(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.cyanAccent,
                          radius: 50,
                        ),
                        CircleAvatar(
                          backgroundImage: AssetImage("assets/images/muqtasid.jpg"),
                          radius: 45,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 15,),
                  Text("Muhammad Muqtasid Roziq", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  // SizedBox(height: 1,),
                  Text("software engginer")
                ],
              ),
            ),
            SizedBox(height: 25,),
            Center(
              child: Text("My Project", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold ),),
            ),
            MyProject(),
            SizedBox(height: 20,),
            Container(
              padding: EdgeInsets.all(25),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blueAccent),
                borderRadius: BorderRadius.circular(5),
                color: Colors.lightBlue
              ),
            )
          ],
        ),
      ),
    );
  }
}