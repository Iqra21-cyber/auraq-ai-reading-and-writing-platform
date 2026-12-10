import 'package:flutter/material.dart';

// class CustomToggleTabBar extends StatelessWidget {
//   final int selectedIndex;
//   final List<String> labels;
//   final List<String> icons;
//   final ValueChanged<int> onTap;
//
//   const CustomToggleTabBar({
//     Key? key,
//     required this.selectedIndex,
//     required this.labels,
//     required this.icons,
//     required this.onTap,
//   }) : assert(labels.length == icons.length),
//         super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final itemWidth = screenWidth / labels.length;
//
//     return SingleChildScrollView(
//       scrollDirection: Axis.horizontal,
//       child: IntrinsicWidth(
//         child: ToggleButtons(
//           isSelected: List.generate(labels.length, (index) => index == selectedIndex),
//           onPressed: onTap,
//           renderBorder: false,
//           fillColor: Colors.transparent,
//           selectedColor: Colors.blue,
//           color: Colors.black,
//           children: List.generate(labels.length, (i) {
//             return Container(
//
//               width: itemWidth,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Image.asset(
//                     icons[i],
//                     width: 24,
//                     height: 24,
//                   ),
//                   const SizedBox(height: 5),
//                   Text(labels[i]),
//                 ],
//               ),
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class CustomToggleTabBar extends StatelessWidget {
  final int selectedIndex;
  final List<String> labels;
  final List<String> icons;
  final ValueChanged<int> onTap;

  const CustomToggleTabBar({
    Key? key,
    required this.selectedIndex,
    required this.labels,
    required this.icons,
    required this.onTap,
  }) : assert(labels.length == icons.length),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width * 0.96;
    final itemWidth = screenWidth / labels.length;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.teal.shade50,

      ),
      // padding: const EdgeInsets.all(4),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: IntrinsicWidth(
          child: ToggleButtons(
            borderRadius: BorderRadius.circular(8),
            isSelected: List.generate(labels.length, (index) => index == selectedIndex),
            onPressed: onTap,
            renderBorder: false,
            selectedColor: Colors.black,
            color: Colors.black,
            fillColor: Colors.teal.shade50,
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            children: List.generate(labels.length, (i) {
              final isSelected = selectedIndex == i;
              return Container(
                width: itemWidth,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.teal.shade100 : Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      color: Colors.black,
                      icons[i],
                      width: 24,
                      height: 24,
                    ),
                    const SizedBox(height: 5),
                    Text(labels[i] , style: TextStyle(color: Colors.black),),

                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

