import 'package:flutter/material.dart';

// class WatchlistActions extends StatelessWidget {
//   const WatchlistActions({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Color(0xffE3E4F1),
//         borderRadius: BorderRadius.circular(8),
//
//       ),
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           _buildActionItem("assets/images/add-circle2.png", 'Watchlist'),
//           _buildActionItem("assets/images/like.png", 'Like'),
//           _buildActionItem("assets/images/dislike.png", 'Dislike'),
//           _buildActionItem("assets/images/Frame_share.png", 'Share'),
//           _buildActionItem("assets/images/donate_frame.png", 'Donate'),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildActionItem(String icon, String label) {
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Image.asset(
//           icon,
//           width: 24,
//           height: 24,
//
//         ),
//         const SizedBox(height: 4),
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 14,
//             color: Color(0xff7379BA),
//             fontWeight: FontWeight.w400,
//           ),
//         ),
//       ],
//     );
//   }
// }

class WatchlistActions extends StatelessWidget {
  const WatchlistActions({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(8),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(

        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: _buildActionItem("assets/images/add-circle2.png", 'Watchlist')),
          Expanded(child: _buildActionItem("assets/images/like.png", 'Like')),
          Expanded(child: _buildActionItem("assets/images/dislike.png", 'Dislike')),
          Expanded(child: _buildActionItem("assets/images/Frame_share.png", 'Share')),
          Expanded(child: _buildActionItem("assets/images/donate_frame.png", 'Donate')),
        ],
      ),
    );
  }

  Widget _buildActionItem(String icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          icon,
          width: 24,
          height: 24,
          color: Colors.teal,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.teal,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}