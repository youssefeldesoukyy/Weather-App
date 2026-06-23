// import 'package:flutter/material.dart';
//
// class GlassPanel extends StatelessWidget {
//   final Widget child;
//   final double blur;
//   final double opacity;
//   final EdgeInsets padding;
//   final double borderRadius;
//
//   const GlassPanel({
//     super.key,
//     required this.child,
//     this.blur = 15,
//     this.opacity = 0.15,
//     this.padding = const EdgeInsets.all(16),
//     this.borderRadius = 20,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(borderRadius),
//       child: Container(
//         padding: padding,
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(opacity),
//           borderRadius: BorderRadius.circular(borderRadius),
//           border: Border.all(
//             color: Colors.white.withOpacity(0.2),
//           ),
//         ),
//         child: child,
//       ),
//     );
//   }
// }