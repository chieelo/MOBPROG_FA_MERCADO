
import 'dart:math';
import 'package:flutter/material.dart';
import '../models/fortune.dart';
import '../models/meme.dart';
import '../services/oracle_service.dart';
import '../services/meme_service.dart';
import '../widgets/oracle_card.dart';
import '../widgets/primary_button.dart';
import 'reading_screen.dart';
import 'tarot_screen.dart';
import 'opening_screen.dart';
import '../theme/theme_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final OracleService _oracleService = OracleService();
  final MemeService _memeService = MemeService();

  final TextEditingController _questionController =
      TextEditingController();

  bool _isLoading = false;
  String? _errorMessage;

  Future<void> _revealFate() async {
    FocusScope.of(context).unfocus();

    final question = _questionController.text.trim();

    if (question.isEmpty) {
      setState(() {
        _errorMessage =
            'Please enter a question before revealing your fate!';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final Fortune fortune = await _oracleService.getFortune();

      Meme? selectedMeme;

      try {
        final memes = await _memeService.getMemes();

        if (memes.isNotEmpty) {
          selectedMeme = memes[Random().nextInt(memes.length)];
        }
      } catch (_) {}

      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ReadingScreen(
            question: question,
            fortune: fortune,
            meme: selectedMeme,
          ),
        ),
      );

      if (!mounted) return;

      _questionController.clear();

      setState(() {
        _errorMessage = null;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage =
            'The universe is in a spiral right now. Please try again!';
      });
    }
  }

  void _openTarot() {
    FocusScope.of(context).unfocus();

    _questionController.clear();

    setState(() {
      _errorMessage = null;
    });

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const TarotScreen(),
      ),
    );
  }

  void _exitToOpening() {
    FocusScope.of(context).unfocus();

    _questionController.clear();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const OpeningScreen(),
      ),
      (route) => false,
    );
  }

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _buildHomeContent(),
      ),
    );
  }

  Widget _buildHomeContent() {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        _buildHeader(),

        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 15, 20, 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const OracleCard(),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _openTarot,
                    icon: const Icon(Icons.auto_awesome_rounded),
                    label: const Text(
                      'Explore Charot Tarot',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      side: BorderSide(
                        color: colors.primary,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                Text(
                  'Ask the Universe',
                  style: textTheme.titleLarge?.copyWith(fontSize: 19),
                ),

                const SizedBox(height: 5),

                Text(
                  'Got a question? Let fate decide!',
                  style: textTheme.bodySmall?.copyWith(fontSize: 12),
                ),

                const SizedBox(height: 16),

                TextField(
                  controller: _questionController,
                  maxLines: 3,
                  maxLength: 100,
                  onChanged: (value) {
                    if (_errorMessage != null &&
                        value.trim().isNotEmpty) {
                      setState(() {
                        _errorMessage = null;
                      });
                    }
                  },
                  decoration: const InputDecoration(
                    hintText: 'e.g. Will I pass my exams?',
                    alignLabelWithHint: true,
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(bottom: 45),
                      child: Icon(Icons.edit_rounded),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                PrimaryButton(
                  label: 'Reveal My Fate',
                  icon: Icons.auto_awesome,
                  isLoading: _isLoading,
                  onPressed: _isLoading ? null : _revealFate,
                ),

                if (_errorMessage != null) ...[
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: colors.errorContainer,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _errorMessage!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: colors.onErrorContainer,
                            fontSize: 12,
                          ),
                        ),
                        TextButton(
                          onPressed: _isLoading ? null : _revealFate,
                          child: const Text('Try Again'),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    final colors = Theme.of(context).colorScheme;
    final isDark = ThemeController.isDark;

    return Container(
      width: double.infinity,
      height: 100,
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF25243A)
            : const Color(0xFFF0EEFF),
      ),
      alignment: Alignment.center,
      child: Row(
        children: [
          Image.asset(
            isDark
                ? 'assets/charot_logoDark.png'
                : 'assets/charot_logoLight.png',
            width: 55,
            height: 55,
            fit: BoxFit.contain,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CHAROT',
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                Text(
                  'Look into your fate a little brighter.',
                  style: TextStyle(
                    color: Theme.of(context).hintColor,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          Container(
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: ThemeController.toggleTheme,
              icon: Icon(
                isDark
                    ? Icons.light_mode_rounded
                    : Icons.dark_mode_rounded,
                color: colors.primary,
              ),
              tooltip: isDark
                  ? 'Switch to light mode'
                  : 'Switch to dark mode',
            ),
          ),

          const SizedBox(width: 5),

          Container(
            decoration: BoxDecoration(
              color: colors.error.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: _exitToOpening,
              icon: Icon(
                Icons.exit_to_app_rounded,
                color: colors.error,
              ),
              tooltip: 'Back to opening screen',
            ),
          ),

          const SizedBox(width: 10),
        ],
      ),
    );
  }
}
