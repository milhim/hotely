import 'package:flutter/material.dart';

class LogoMark extends StatelessWidget {
  final Color color;

  const LogoMark({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: color.withOpacity(0.4), width: 2),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned(
                bottom: 5,
                right: 5,
                child: Transform.rotate(
                  angle: -0.2,
                  child: Icon(Icons.location_city_outlined, color: color, size: 48),
                ),
              ),
              Positioned(
                top: 5,
                left: 5,
                child: Transform.rotate(
                  angle: -0.2,
                  child: Icon(Icons.hotel, color: color, size: 48),
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Hotely',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
        ),
      ],
    );
  }
}
