import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import './userdetail.dart';

class Profile extends StatelessWidget {

  showDetailsSosmed(BuildContext context, String title, String nameSosmed){
    return showDialog(context: context, builder: (context) => AlertDialog(
      icon: Icon(Icons.flutter_dash, color: Colors.blueAccent,),
      title: Text(title, textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),), 
      content: Text(nameSosmed, textAlign: TextAlign.center,),
      actions: [
        TextButton(onPressed: (){ Navigator.pop(context); }, child: Text("close"),)
      ],
    ),);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
        backgroundColor: Colors.lightBlue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(5)),
        ),
      ),
      body: Center(
        child: ListView(
          children: [
            SizedBox(height: 20),
            // header
            Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center, // atur gambar dan text agar menengah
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
                          backgroundImage: AssetImage("assets/images/saya.jpg"),
                          radius: 45,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 20), // atur jarak
                  Text(
                    "Muhammad Muqtasid Roziq",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Container(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 20),
              margin: EdgeInsets.fromLTRB(50, 0, 50, 0),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.lightBlueAccent),
                borderRadius: BorderRadius.all(Radius.circular(10)),
                color: Colors.lightBlueAccent,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey,
                    blurRadius: 5,
                    offset: Offset(2, 2),
                  ),
                ],
              ),
              child: Table(
                // border: TableBorder.all(color: Colors.white),
                columnWidths: {
                  0: FlexColumnWidth(1.5),
                  1: FlexColumnWidth(0.5),
                  2: FlexColumnWidth(3),
                },
                children: [
                  TableRow(
                    children: [
                      Text("Nama", style: TextStyle(height: 1.5)),
                      Text(":", style: TextStyle(height: 1.5)),
                      Text("Muhammad Muqtasid Roziq", style: TextStyle(height: 1.5)),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text("Tempat lahir", style: TextStyle(height: 1.5)),
                      Text(":", style: TextStyle(height: 1.5)),
                      Text("Tegal", style: TextStyle(height: 1.5)),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text("Tanggal Lahir", style: TextStyle(height: 1.5)),
                      Text(":", style: TextStyle(height: 1.5)),
                      Text("26 September 2005", style: TextStyle(height: 1.5)),
                    ],
                  ),
                  TableRow(
                    children: [
                      Text("Alamat", style: TextStyle(height: 1.5)),
                      Text(":", style: TextStyle(height: 1.5)),
                      Text(
                        "Desa Kramat RT 002 RW 001 Kec. Kramat Kab. Tegal", style: TextStyle(height: 1.5)
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Text(
                "Tentang saya",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(30, 10, 30, 0),
              child: Center(
                child: Text(
                  "Haloo!! Nama saya Muqtasid Roziq, saya seorang mahasiswa semester 5 "
                  "di Universitas Harkat Negeri Tegal. Saya mengambil jurusan Sarjana Terapan Teknik Informatika "
                  "karena saya sangat tertarik dengan dunia teknologi dan pengembangan perangkat lunak, terutama di bidang "
                  "web development dan mobile development. Namun saya baru memulai belajar tentang pengembangan aplikasi mobile "
                  "menggunakan framework Flutter. Saya berharap dengan mempelajari Flutter, saya dapat mengembangkan aplikasi ",
                  textAlign: TextAlign.justify,
                  style: TextStyle(height: 1.5),
                ),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Text("Sosial Media",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    TextButton.icon(
                      onPressed: () { showDetailsSosmed(context, "Instagram", "mqtsidrziq"); },
                      icon: Icon(Icons.linked_camera),
                      label: Text("Instagram"),
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.pinkAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    SizedBox(height: 10,),
                    TextButton.icon(
                      onPressed: () { showDetailsSosmed(context, "Facebook", "muqtasid roziq"); },
                      icon: Icon(Icons.facebook),
                      label: Text("Facebook"),
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 22, vertical: 20),
                        foregroundColor: Colors.white,
                        backgroundColor: const Color.fromARGB(255, 17, 81, 134),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 50),
                Column(
                  children: [
                    TextButton.icon(
                      onPressed: () { showDetailsSosmed(context, "Github", "MuqtasidRoziq"); },
                      icon: Icon(Icons.code),
                      label: Text("Github"),
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextButton.icon(onPressed: (){ showDetailsSosmed(context, "TikTok", "mqtsidrziq"); },
                    icon: Icon(Icons.tiktok),
                    label: Text("TikTok"),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.black,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(onPressed: (){ Navigator.pop(context); }, child: Text("kembali")),
                SizedBox(width: 20,),
                ElevatedButton(onPressed: (){ Navigator.push(context, MaterialPageRoute(builder: (context) => DetailUser())); }, child: Text("project")),
              ],
            ),
            SizedBox(height: 20,),
            Container(
              padding: EdgeInsets.all(25),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blueAccent),
                borderRadius: BorderRadius.circular(5),
                color: Colors.blueAccent
              ),
            )
          ],
        ),
      ),
    );
  }
}