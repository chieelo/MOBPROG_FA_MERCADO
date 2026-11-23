import 'package:flutter/material.dart';
import '../models/entertainment.dart';
import '../services/entertainment_service.dart';
import '../widgets/category_selector.dart';
import '../widgets/entertainment_card.dart';
import '../widgets/error_message.dart';

class TarotScreen extends StatefulWidget {
  const TarotScreen({super.key});

  @override
  State<TarotScreen> createState() => _TarotScreenState();
}

class _TarotScreenState extends State<TarotScreen> {
  final EntertainmentService _entertainmentService =
      EntertainmentService();

  final List<String> _categories = [
    'Love',
    'Life',
    'Career',
    'Study',
  ];

  final Map<String, IconData> _categoryIcons = {
    'Love': Icons.favorite_rounded,
    'Life': Icons.people_rounded,
    'Career': Icons.work_rounded,
    'Study': Icons.menu_book_rounded,
  };

  String _selectedCategory = 'Love';

  Entertainment? _recommendation;

  bool _isLoading = false;

  String? _error;

  Future<void> _drawRecommendation() async {
    FocusScope.of(context).unfocus();

    setState(() {
      _recommendation = null;
      _error = null;
      _isLoading = true;
    });

    try {
      final recommendation =
          await _entertainmentService.getRecommendation(
        _selectedCategory,
      );

      if (!mounted) return;

      setState(() {
        _recommendation = recommendation;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _selectCategory(String category) {
    if (_isLoading) return;

    setState(() {
      _selectedCategory = category;
      _recommendation = null;
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Charot Tarot'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 12),
              Text(
                'Let the universe speak.',
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Pick a category and let the universe give you what you want to know.',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 28),

              CategorySelector(
                categories: _categories,
                categoryIcons: _categoryIcons,
                selectedCategory: _selectedCategory,
                isLoading: _isLoading,
                onCategorySelected: _selectCategory,
              ),

              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _drawRecommendation,
                  child: _isLoading
                      ? SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                            color: colors.onPrimary,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          _recommendation == null
                              ? 'Reveal My Fate'
                              : 'Draw Again',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),

              if (_isLoading) ...[
                const SizedBox(height: 30),
                Text(
                  'The universe is searching for your next favorite...',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],

              if (_error != null) ...[
                const SizedBox(height: 24),
                ErrorMessage(
                  message: _error!,
                  onRetry: _drawRecommendation,
                  isLoading: _isLoading,
                ),
              ],

              if (_recommendation != null) ...[
                const SizedBox(height: 30),
                Icon(
                  _categoryIcons[_selectedCategory]!,
                  color: colors.primary,
                  size: 26,
                ),
                const SizedBox(height: 8),
                Text(
                  'Your $_selectedCategory is like this',
                  textAlign: TextAlign.center,
                  style: textTheme.labelLarge?.copyWith(
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.bold,
                    color: colors.primary,
                  ),
                ),
                const SizedBox(height: 18),
                EntertainmentCard(
                  entertainment: _recommendation!,
                ),
                const SizedBox(height: 18),
                Text(
                  'You are the main character. Watch this to know your fate.',
                  textAlign: TextAlign.center,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
