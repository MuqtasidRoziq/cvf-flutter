import 'package:flutter/material.dart';
import './homepage.dart';

void main(){
  runApp(MyApp());
}

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text("Daftar Riwayat Hidup"),
//           backgroundColor: Colors.blue,
//           ),

//         body: GridView.count(
//           crossAxisCount: 2,
//           // scrollDirection: Axis.horizontal,
//           children: [
//             cardCustom("https://wallpapers.com/images/hd/upin-ipin-900-x-900-background-xid2xskv3q1omi98.jpg", "Upin Ipin", "Kartun Anak"),
//             // Text("Hallo Dek"),
//             // FlutterLogo(size: 100,),
//             // ElevatedButton(onPressed: (){}, child: Text("Button")),
//             // Icon(Icons.home, size: 100),
//             // // Image.asset('images/asn_logo.jpeg', width: 100, height: 100,),
//             // Image.network("https://wallpapers.com/images/hd/upin-ipin-900-x-900-background-xid2xskv3q1omi98.jpg", width: 100, height: 100,),
//             // TextButton(onPressed: (){print("bwaaaa");}, child: Text("lupa password")),
//             // Image.network("https://wallpapers.com/images/hd/upin-ipin-900-x-900-background-xid2xskv3q1omi98.jpg", width: 100, height: 100,),
//             // Image.network("https://wallpapers.com/images/hd/upin-ipin-900-x-900-background-xid2xskv3q1omi98.jpg", width: 100, height: 100,),
//             // Image.network("https://wallpapers.com/images/hd/upin-ipin-900-x-900-background-xid2xskv3q1omi98.jpg", width: 100, height: 100,),
//             // Image.network("https://wallpapers.com/images/hd/upin-ipin-900-x-900-background-xid2xskv3q1omi98.jpg", width: 100, height: 100,),
//             // Image.network("https://wallpapers.com/images/hd/upin-ipin-900-x-900-background-xid2xskv3q1omi98.jpg", width: 100, height: 100,),
//             // Image.network("https://wallpapers.com/images/hd/upin-ipin-900-x-900-background-xid2xskv3q1omi98.jpg", width: 100, height: 100,),
//             // Image.network("https://wallpapers.com/images/hd/upin-ipin-900-x-900-background-xid2xskv3q1omi98.jpg", width: 100, height: 100,),
//             // Image.network("https://wallpapers.com/images/hd/upin-ipin-900-x-900-background-xid2xskv3q1omi98.jpg", width: 100, height: 100,),
//             // Image.network("https://wallpapers.com/images/hd/upin-ipin-900-x-900-background-xid2xskv3q1omi98.jpg", width: 100, height: 100,),
//           ],
//         ),
//       ),
//     );

//   }
  
//   Widget cardCustom(String image, String judul, String deskripsi){
//   return Container(
//     padding: EdgeInsets.all(20),
//     margin: EdgeInsets.all(20),
//     decoration: BoxDecoration(
//       border: Border.all(color: Colors.blue),
//       borderRadius: BorderRadius.all(Radius.circular(20)),
//       color: Colors.amberAccent,
//     ),
//     child: Column(
//       children: [
//         Image.network(image, width: 100, height: 100,),
//         Text(judul),
//         Text(deskripsi)
//       ],
//     ),
//   );
//   }
// }



// PERTEMUAN 5

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}