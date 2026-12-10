import 'package:flutter/material.dart';



class CustomActionButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final String? iconAssetPath;
  final Color backgroundColor;
  final double? width;
  final double? height;
  final Color textColor;
  final double? imageWidth;
  final double? imageHeight;
  final Color? imageColor;
  final double? fontSize;



  const CustomActionButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.iconAssetPath,
    this.backgroundColor = const Color(0xff7379BA),
    this.width,
    this.height,
    this.textColor = Colors.white,
    this.imageWidth,
    this.imageHeight,
    this.imageColor,
    this.fontSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final defaultWidth = MediaQuery.of(context).size.width * 0.9;
    final defaultHeight = 61.0;

    return Container(
      width: width ?? defaultWidth,
      height: height ?? defaultHeight,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (iconAssetPath != null) ...[
              Image.asset(
                iconAssetPath!,
                width: imageWidth ?? 24,
                height: imageHeight ?? 24,
                color: imageColor,
              ),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                maxLines: 1,
                overflow:
                TextOverflow.ellipsis,
                text,
                style: TextStyle(
                  color: textColor,
                  fontSize: fontSize ?? 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
