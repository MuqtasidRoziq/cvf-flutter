import 'package:apps1/calculator/calculator.dart';
import 'package:flutter/material.dart';
import './profilepage.dart';

class HomePage extends StatefulWidget {

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int nilai = 0;

  undoDelete(String notifUndoDelete){
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(notifUndoDelete),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20))
        ),
      ));
  }

  notification(String notifDeleteSuccess) {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(notifDeleteSuccess),
        backgroundColor: Colors.green,
        action: SnackBarAction(label: "batal",textColor: Colors.black, onPressed: () { undoDelete("Akun batal dihapus");}),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Counter App"))),
      body: Center(
        child: Column(
          children: [
            Text(nilai.toString(), style: TextStyle(fontSize: 50)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      nilai++;
                    });
                  },
                  child: Icon(Icons.add),
                ),
                ElevatedButton(
                  onPressed: () {
                    // print(nilai);
                    setState(() {
                      nilai--;
                    });
                  },
                  child: Icon(Icons.remove),
                ),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                showDialog(context: context, builder: (context) => AlertDialog(
                  title: Icon(Icons.warning),
                  content: Text("Apakah kamu yakin akan menghapus akun ini"),
                  actions: [
                    TextButton(onPressed: (){
                      Navigator.pop(context);
                    }, child: Text("Batal")),
                    ElevatedButton(onPressed: (){ 
                      notification("Akun ini berhasil di hapus");
                      Navigator.pop(context);
                      }, child: Text("hapus", style: TextStyle(color: Colors.black),), style: ElevatedButton.styleFrom(backgroundColor: Colors.red,
                    ),
                    ),
                  ],
                )
                );
              },
              child: Text("Dialog"),
            ),
            // ElevatedButton(onPressed: (){ notification("Akun ini berhasil di hapus"); }, child: Text("Snackbar")),
            SizedBox(height: 20),
            ElevatedButton(onPressed: (){ Navigator.push(context, MaterialPageRoute(builder: (context)=> Profile())); }, child: Text("Profile")),
            SizedBox(height: 20),
            ElevatedButton(onPressed: (){ Navigator.push(context, MaterialPageRoute(builder :(context) => Calculator(),)); }, child: Text("calculator"))
          ],
        ),
      ),
    );
  }
}