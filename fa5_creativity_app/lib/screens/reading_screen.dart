import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../models/fortune.dart';
import '../models/meme.dart';
import '../widgets/meme_card.dart';

class ReadingScreen extends StatefulWidget {
  final String question;
  final Fortune fortune;
  final Meme? meme;

  const ReadingScreen({
    super.key,
    required this.question,
    required this.fortune,
    required this.meme,
  });

  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen> {
  String get _verdict {
    switch (widget.fortune.answer.toLowerCase()) {
      case 'yes':
        return 'IT IS A YES!';
      case 'no':
        return 'IT IS A NO!';
      default:
        return 'MAYBE... CHAROT!';
    }
  }

  String get _funnyMessage {
    switch (widget.fortune.answer.toLowerCase()) {
      case 'yes':
        return 'The universe said YES. YES I.';
      case 'no':
        return 'The universe said NO. ENGK!';
      default:
        return 'Depende kung three yan?';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final verdictColor = switch (widget.fortune.answer.toLowerCase()) {
      'yes' => AppColors.success,
      'no' => AppColors.danger,
      _ => colors.primary,
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Your Reading',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Icon(
                    Icons.auto_awesome,
                    size: 42,
                    color: AppColors.gold,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'THE UNIVERSE HAS SPOKEN',
                    style: textTheme.bodySmall?.copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    _verdict,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: verdictColor,
                      fontSize: 27,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.fortune.word,
                    textAlign: TextAlign.center,
                    style: textTheme.titleLarge?.copyWith(
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colors.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'YOUR QUESTION',
                    style: textTheme.bodySmall?.copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.question.isEmpty
                        ? 'What does the universe have planned?'
                        : widget.question,
                    style: textTheme.titleMedium?.copyWith(
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'THE ORACLE SAYS',
                    style: textTheme.bodySmall?.copyWith(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.fortune.phrase,
                    style: textTheme.bodyMedium?.copyWith(
                      fontSize: 13,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 18),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                ),
              ),
              child: Text(
                ' $_funnyMessage',
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.onSurface,
                  fontSize: 13,
                  height: 1.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            const SizedBox(height: 20),

            MemeCard(meme: widget.meme),

            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Ask Another Question'),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                'This is for entertainment only, because your life choices still depends on what you think.',
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(fontSize: 10),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
