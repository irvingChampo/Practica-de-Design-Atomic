import 'package:flutter/material.dart';
import '../atoms/title_text.dart';
import '../atoms/subtitle_text.dart';

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onPressed;

  const InfoRow({
    Key? key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
        child: Row(
          children: [
            Icon(icon, color: Colors.blueGrey[700], size: 28),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ACA: uso mi átomo
                  TitleText(text: title),

                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    // ACA: uso mi átomo
                    SubtitleText(text: subtitle!),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}