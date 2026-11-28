import 'package:fa6_mercado/screens/movies_screen.dart';
import 'package:flutter/material.dart';
import '../models/app_user.dart';
import '../themes/app_theme.dart';
import '../widgets/brand_mark.dart';

class WelcomeScreen extends StatelessWidget {
  final AppUser user;
  const WelcomeScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: BrandMark(size: 48),
              ),
              const Spacer(),
              Container(
                height: 260,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFE8EEFF), Color(0xFFDCE7FF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(
                      top: 28,
                      right: 34,
                      child: _bubble(62, const Color(0xFFB9C9FF)),
                    ),
                    Positioned(
                      bottom: 30,
                      left: 32,
                      child: _bubble(42, const Color(0xFFC9D6FF)),
                    ),
                    Container(
                      width: 142,
                      height: 142,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(38),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x223157D5),
                            blurRadius: 28,
                            offset: Offset(0, 12),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.rocket_launch_rounded,
                        size: 76,
                       
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 34),
              Text(
                'Hello, ${user.name}!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Movies',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 28),
              ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ListScreen(user: user),
                  ),
                ),
                child: const Text('Get started'),
              ),
            
              
            ],
          ),
        ),
      ),
    );
  }

  static Widget _bubble(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
