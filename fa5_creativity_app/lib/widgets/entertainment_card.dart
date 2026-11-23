import 'package:flutter/material.dart';
import '../models/entertainment.dart';
import 'info_chip.dart';

class EntertainmentCard extends StatelessWidget {
  final Entertainment entertainment;

  const EntertainmentCard({
    super.key,
    required this.entertainment,
  });

  String _getEntertainmentType(String type) {
    switch (type) {
      case 'movie':
        return 'MOVIE';
      case 'tv':
        return 'TV SERIES';
      default:
        return type.toUpperCase();
    }
  }

  String _getReleaseYear(String date) {
    if (date.isEmpty || date.length < 4) {
      return 'Release date unavailable';
    }

    return date.substring(0, 4);
  }

  Widget _buildPosterPlaceholder(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      height: 260,
      width: 180,
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(
        Icons.movie_creation_outlined,
        color: colors.primary,
        size: 65,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: colors.outlineVariant,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.shadow.withValues(alpha: 0.08),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            Icons.auto_awesome,
            color: colors.primary,
            size: 30,
          ),
          const SizedBox(height: 14),
          Text(
            'THE UNIVERSE HAS CHOSEN...',
            textAlign: TextAlign.center,
            style: textTheme.labelMedium?.copyWith(
              color: colors.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 18),
          if (entertainment.posterUrl.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                entertainment.posterUrl,
                height: 300,
                width: 205,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;

                  return SizedBox(
                    height: 300,
                    width: 205,
                    child: Center(
                      child: CircularProgressIndicator(
                        color: colors.primary,
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return _buildPosterPlaceholder(context);
                },
              ),
            )
          else
            _buildPosterPlaceholder(context),
          const SizedBox(height: 20),
          Text(
            entertainment.title,
            textAlign: TextAlign.center,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.onSurface,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              InfoChip(
                label: _getEntertainmentType(entertainment.type),
                icon: Icons.movie_outlined,
              ),
              InfoChip(
                label: _getReleaseYear(entertainment.releaseDate),
                icon: Icons.calendar_today_rounded,
              ),
              InfoChip(
                label: entertainment.rating > 0
                    ? '★ ${entertainment.rating.toStringAsFixed(1)}'
                    : 'Not rated',
                icon: Icons.star_rounded,
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            width: 55,
            height: 3,
            decoration: BoxDecoration(
              color: colors.tertiary,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            entertainment.overview,
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(
              height: 1.6,
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
