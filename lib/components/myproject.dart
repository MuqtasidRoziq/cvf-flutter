import 'package:flutter/material.dart';

class MyProject extends StatelessWidget {

  Widget myProject(String titleProject) {
    return Container(
      margin: EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.cyan),
        borderRadius: BorderRadius.circular(5),
        color: Colors.blueAccent,
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            offset: Offset(2, 2),
            blurRadius: 10
          )
        ]
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.app_settings_alt_rounded),
          SizedBox(height: 10,), 
          Text(titleProject, textAlign: TextAlign.center,),
          ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      children: [
        myProject("Project A"),
        myProject("Project B"),
        myProject("Project C"),
        myProject("Project D"),
      ],

    );
  }
}