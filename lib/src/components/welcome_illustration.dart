import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class SentoraLogoMark extends StatelessWidget {
  final double size;
  const SentoraLogoMark({super.key, this.size = 56});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: AppColors.heroGradient,
        borderRadius: BorderRadius.circular(size * 0.3),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.32),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Center(
        child: Icon(
          Icons.auto_fix_high_rounded,
          color: Colors.white,
          size: size * 0.52,
        ),
      ),
    );
  }
}

/// Custom educational illustration depicting sentence blocks, speech bubbles,
/// and confidence stars for the Welcome screen.
class WelcomeIllustration extends StatelessWidget {
  const WelcomeIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.25,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Soft circular backdrop
          Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primary.withValues(alpha: 0.14),
                  AppColors.secondary.withValues(alpha: 0.14),
                ],
              ),
            ),
          ),
          // Background tilted notebook card
          Transform.rotate(
            angle: -0.07,
            child: Container(
              width: 220,
              height: 165,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.14),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      _PillBlock(label: 'Subject', color: AppColors.blue),
                      const SizedBox(width: 6),
                      _PillBlock(label: 'Verb', color: AppColors.secondary),
                      const SizedBox(width: 6),
                      _PillBlock(label: 'Object', color: AppColors.purple),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const _LineBar(widthFactor: 0.92, color: Color(0xFFCBD5E1)),
                  const _LineBar(widthFactor: 0.72, color: Color(0xFFE2E8F0)),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: AppColors.successLight,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.check_circle_rounded, color: AppColors.success, size: 14),
                            SizedBox(width: 4),
                            Text(
                              'Great sentence!',
                              style: TextStyle(
                                color: AppColors.success,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          // Top-right speech bubble badge
          Positioned(
            right: 18,
            top: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                gradient: AppColors.heroGradient,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.35),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.record_voice_over_rounded, color: Colors.white, size: 16),
                  SizedBox(width: 6),
                  Text(
                    'Speak Clearly',
                    style: TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
          ),
          // Bottom-left book badge
          Positioned(
            left: 16,
            bottom: 18,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.accent.withValues(alpha: 0.45)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.menu_book_rounded, color: AppColors.accent, size: 16),
                  SizedBox(width: 6),
                  Text(
                    'Daily Practice',
                    style: TextStyle(
                      color: AppColors.lightText,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Floating sparkles
          const Positioned(
            left: 34,
            top: 36,
            child: Icon(Icons.auto_awesome_rounded, color: AppColors.accent, size: 22),
          ),
          const Positioned(
            right: 28,
            bottom: 34,
            child: Icon(Icons.stars_rounded, color: AppColors.secondary, size: 24),
          ),
        ],
      ),
    );
  }
}

class _PillBlock extends StatelessWidget {
  final String label;
  final Color color;
  const _PillBlock({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 10.5, fontWeight: FontWeight.w800),
      ),
    );
  }
}

class _LineBar extends StatelessWidget {
  final double widthFactor;
  final Color color;
  const _LineBar({required this.widthFactor, required this.color});

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: widthFactor,
      child: Container(
        height: 10,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }
}
