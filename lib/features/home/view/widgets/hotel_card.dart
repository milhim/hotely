import 'package:flutter/material.dart';
import 'package:hotely/core/theme/app_theme.dart';
import 'package:hotely/features/home/models/hotel_model.dart';
import 'package:hotely/features/home/view/widgets/home_header_image.dart';

class HotelCard extends StatelessWidget {
  final HotelModel hotel;
  const HotelCard({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {},
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeHeaderImage(imageUrl: hotel.imageUrl),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hotel.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppThemes.lightOnSurface,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 18, color: Colors.grey),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          _locationString(hotel),
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[700]),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        hotel.priceMinAmount > 0
                            ? '${hotel.currencySymbol.isNotEmpty ? hotel.currencySymbol : ''}${hotel.priceMinAmount.toStringAsFixed(0)}+'
                            : 'Price on request',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppThemes.lightPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      FilledButton(
                        onPressed: () {},
                        child: const Text('View'),
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  String _locationString(HotelModel h) {
    final parts = [h.city, h.state, h.country].where((e) => e.trim().isNotEmpty).toList();
    return parts.join(', ');
  }
}
