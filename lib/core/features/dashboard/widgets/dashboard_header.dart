import 'package:flutter/material.dart';
import '../../../constants/app_colors.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 172,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFEAF3FF), Color(0xFFDCEBFF)],
        ),
        border: Border.all(color: const Color(0xFFD5E6FF)),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -35,
            bottom: -65,
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.30),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            right: 12,
            top: 15,
            child: SizedBox(
              width: 145,
              height: 145,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    bottom: 17,
                    child: Container(
                      width: 115,
                      height: 18,
                      decoration: BoxDecoration(
                        color: const Color(0xFF8ABCF7),
                        borderRadius: BorderRadius.circular(7),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 34,
                    child: Container(
                      width: 105,
                      height: 22,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(color: const Color(0xFFB9D6FB), width: 2),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 57,
                    child: Container(
                      width: 95,
                      height: 17,
                      decoration: BoxDecoration(
                        color: const Color(0xFF3D8CEB),
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                  const Positioned(
                    top: 5,
                    child: Icon(
                      Icons.school_rounded,
                      size: 94,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  Positioned(
                    top: 30,
                    right: 18,
                    child: Transform.rotate(
                      angle: -0.45,
                      child: Container(
                        width: 3,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFC857),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const Positioned(
                    right: 12,
                    top: 69,
                    child: Icon(Icons.circle, size: 10, color: Color(0xFFFFC857)),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 145, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  '👋  Welcome Back',
                  style: TextStyle(
                    color: Color(0xFF405A83),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Student Management System',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 20,
                    height: 1.2,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 9),
                Text(
                  'Manage students and departments easily',
                  style: TextStyle(
                    color: Color(0xFF536987),
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
