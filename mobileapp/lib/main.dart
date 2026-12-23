// // import 'package:flutter/material.dart';
// import 'package:material_ui/material_ui.dart';
// import 'package:mobileapp/second.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(
//           backgroundColor: Colors.blue,
//           // leading: Icon(Icons.search),
//           leading: Row(children: [Icon(Icons.menu), Icon(Icons.search)]),
//           title: Text('my flutter App'),
//         ), //Appbar
//         body: Container(
//           width: 300,
//           height: 200,
//           color: Colors.lightGreen,
//           child: Column(
//             children: [
//               Text('saba is my bestie'),
//               Text('saba is my bestie'),
//               Builder(
//                 builder: (context) => ElevatedButton(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (context) => SecondScreen()),
//                     );
//                   },
//                   child: Text("submit"),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         //  Center(
//         //   child: Row(
//         //     // mainAxisAlignment: MainAxisAlignment.center,
//         //     // mainAxisSize: MainAxisSize.min,
//         //      crossAxisAlignment:CrossAxisAlignment.center ,
//         //     children: [
//         //       Column(
//         //         crossAxisAlignment:CrossAxisAlignment.center ,
//         //         children: [
//         //           Text('saba is my bestie'),
//         //            Text('saba is my bestie'),
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('SecondScreen'),

// //       ),
// //       body: Center(
// //         child: Text("Second screen"),
// //       ),
// //     ) ;
// //   }

// // }

// class SecondScreen extends StatelessWidget {
//   const SecondScreen({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('SecondScreen')),
//       body: Center(
//         child: IconButton(
//           icon: Icon(Icons.arrow_forward),
//           onPressed: () {
//             // Navigator.push(
//             // context,
//             // MaterialPageRoute(builder: (context) => Dig()),
//             // );
//           },
//         ),
//       ),
//     );
//   }
// }

// // // Ye wali class missing thi, is liye error tha
//               children: [
//                 TextFormField(
//                   decoration: InputDecoration(
//                     filled: true,
//                     fillColor: Colors.grey,
//                     prefixIcon: Icon(Icons.person),
//                     labelText: 'Name',
//                     hintText: 'Enter your name',
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                 ),

//                 SizedBox(height: 10),
//                 TextFormField(
//                   decoration: InputDecoration(
//                     filled: true,
//                     fillColor: Colors.grey,
//                     prefixIcon: Icon(Icons.person),
//                     labelText: 'phone number',
//                     hintText: 'Enter your phone number',
//                     border: OutlineInputBorder(
//                 ElevatedButton(onPressed: () {}, child: Text('submit')),
//                 SizedBox(height: 10),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//second daart
// import'package:flutter/material.dart
// void main(){
// runApp(
// MaterialApp(
// debugShowCheckedModeBanner:false,
// String emailv=email.text;
// String passwordv=password.text;
// if(emailv=='shazia.com'&& password=='1234'){
// Navigator.push(context,MaterialPagesRoute(Builder(builder: (context)=>SecondScreen()}

// ElevatedButton(
// onPressed:(){
// String email=emailController.text;
// String password=passwordController.text;
// print(email);
// print(password);
// },
// child:Text("login"),
// ),
// ],
// ),
// ),
// );
// }
// }
// import 'package:flutter/material.dart';
// import 'package:mobileapp/log.dart';

// void main() {
//   runApp(MaterialApp(debugShowCheckedModeBanner: false, home: LoginS()));
// }

// import 'package:flutter/material.dart';

// import 'HomeScreen.dart';

// void main() {
//   runApp(const ClothSkarduApp());
// }

// class ClothSkarduApp extends StatelessWidget {
//   const ClothSkarduApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Cloth Skardu',
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7B3F61)),
//         useMaterial3: true,
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Color(0xFF7B3F61),
//           foregroundColor: Colors.white,
//         ),
//       ),
//       home: const HomeScreen(),
//     );
//   }
// }

// import 'package:flutter/material.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Local State Example',
//       home: const CounterScreen(),
//     );
//   }
// }

// class CounterScreen extends StatefulWidget {
//   const CounterScreen({super.key});

//   @override
//   State<CounterScreen> createState() {
//     return _CounterScreenState();
//   }
// }

// class _CounterScreenState extends State<CounterScreen> {
//   int counter = 0;

//   void increaseCounter() {
//     setState(() {
//       counter++;
//     });
//   }

//   void decreaseCounter() {
//     setState(() {
//       if (counter > 0) {
//         counter--;
//       }
//     });
//   }

//   void resetCounter() {
//     setState(() {
//       counter = 0;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Local State Counter'),
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//       ),

//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             // FIX 1: Added your name above Counter Value
//             const Text(
//               'Shazia Batool',
//               style: TextStyle(
//                 fontSize: 28,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.purple,
//               ),
//             ),

//             const SizedBox(height: 20),

//             const Text('Current Counter Value', style: TextStyle(fontSize: 22)),

//             const SizedBox(height: 20),

//             Text(
//               '$counter',
//               style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold),
//             ),

//             const SizedBox(height: 30),

//             // FIX 2: Buttons arranged horizontally using Row
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                     foregroundColor: Colors.white,
//                   ),
//                   onPressed: increaseCounter,
//                   child: const Text('Increase'),
//                 ),

//                 const SizedBox(width: 8),

//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.red,
//                     foregroundColor: Colors.white,
//                   ),
//                   onPressed: decreaseCounter,
//                   child: const Text('Decrease'),
//                 ),

//                 const SizedBox(width: 8),

//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.blue,
//                     foregroundColor: Colors.white,
//                   ),
//                   onPressed: resetCounter,
//                   child: const Text('Reset'),
//                 ),
//               ],
//             ),

//             // FIX 3: Added developer name at the bottom
//             const SizedBox(height: 40),

//             const Text(
//               'Developed by Shazia',
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.grey,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:firstapp/provider.dart';
import 'package:firstapp/g2.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ProviderState(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Provider Counter App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const Screen(),
    );
  }
}
