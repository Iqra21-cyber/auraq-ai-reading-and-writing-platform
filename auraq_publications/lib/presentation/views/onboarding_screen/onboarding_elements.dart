import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../model/model_class.dart';

// class ModelElements extends StatelessWidget {
//   final ModelClass modelClass;
//
//   const ModelElements({super.key, required this.modelClass});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 15),
//           child: Image.asset(
//             modelClass.image.toString(),
//             height: 200,
//             width: double.infinity,
//           ),
//         ),
//         SizedBox(
//           height: 20,
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 35),
//           child: Center(
//             child: Text(
//               modelClass.name.toString(),
//               style: TextStyle(
//                 fontFamily: 'Roboto',
//                   fontSize: 24,
//                   fontWeight: FontWeight.w700,
//                   color: Colors.black),
//               textAlign: TextAlign.center,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
class ModelElements extends StatelessWidget {
  final ModelClass modelClass;

  const ModelElements({super.key, required this.modelClass});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child:Container(
            width: MediaQuery.of(context).size.width * 1, height: 210,
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    colors: [
                      Color(0xffb3d6fe),
                      Color(0xffd8defe),
                      Color(0xffffefe7),
                      Color(0xff8ddde3),
                      Color(0xffa5e3e7),
                      Color(0xff20a6c8),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight),
                color: Colors.teal.shade50,
                image: DecorationImage(
                    image: AssetImage(modelClass.image.toString()), fit: BoxFit.contain),
                borderRadius: BorderRadius.circular(14)
            ),
          ),
        ),
        SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 35),
          child: Center(
            child: Text(
              modelClass.name.toString(),
              style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.black),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        SizedBox(
          height: 8,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Center(
            child: Text(
              modelClass.description.toString(),
              style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 15,
                  color: Color(0xff22172A)),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}
