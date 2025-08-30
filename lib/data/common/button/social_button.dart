// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:ykzini_user/common/images/custom_image.dart';
// import 'package:ykzini_user/common/style/common_text.dart';

// class SocialLoginButton extends StatelessWidget {
//   final String image;
//   final String text;
//   final VoidCallback ?onTap;
//   const SocialLoginButton({super.key, required this.image, required this.text, this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Container(
//                   height: 45,
//                   width: Get.width * 0.44,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey),
//                     borderRadius: BorderRadius.circular(5),
//                   ),
//                   child: Row(
//                     children: [
//                       SizedBox(
//                         width: 40,
//                         child: CustomImage(
//                           height: 35,
//                           width: 35,
//                           imageUrl: image,
//                           fit: BoxFit.contain,
//                         ),
//                       ),
//                       const VerticalDivider(
//                         color: Colors.grey,
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(right: 10.0, left: 10),
//                         child: CustomText(
//                           textKey: text,
//                           fontSize: 14,
//                         ),
//                       )
//                     ],
//                   )),
//               // IconButton(icon: Image.asset('assets/images/google.webp'), onPressed: () {}),
//               // IconButton(icon: Image.asset('assets/images/google.webp'), onPressed: () {}),
//               // IconButton(icon: Image.asset('assets/images/google.webp'), onPressed: () {}),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
