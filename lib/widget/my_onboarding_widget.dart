// import 'package:findback/widget/my_button_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';

// class MyOnboardingWidget extends StatelessWidget {
//   const MyOnboardingWidget({
//     super.key,
//     required this.imagePath,
//     required this.title,
//     required this.description,
//     required this.buttonText,
//     required this.onPressed,
//   });

//   final String imagePath;
//   final String title;
//   final String description;
//   final String buttonText;
//   final VoidCallback? onPressed;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.amber[100],
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               ClipOval(
//                 child: Image.asset(
//                   imagePath,
//                   width: 200,
//                   height: 200,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               const SizedBox(height: 24),
//               Text(
//                 title,
//                 style: const TextStyle(
//                   fontSize: 22,
//                   fontWeight: FontWeight.bold,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 8),
//               Text(description, textAlign: TextAlign.center),
//               const SizedBox(height: 24),
//               MyButtonWidget(text: buttonText, onPressed: onPressed),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
