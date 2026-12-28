import 'package:material_ui/material_ui.dart';
import '../components/common_widgets.dart';
import '../theme/app_theme.dart';
import '../utils/learning_data.dart';

class SentenceBuilderScreen extends StatelessWidget {
  final bool embedded;
  const SentenceBuilderScreen({super.key, this.embedded = false});

  @override
  Widget build(BuildContext context) {
    final content = SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (embedded) ...[
            Text('Sentence Builder', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 4),
          ],
          Text(
            'Follow step-by-step categories with instructions, examples, and interactive practice.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          ...LearningData.builderCategories.map(
            (cat) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: AppCard(
                padding: const EdgeInsets.all(16),
                onTap: () => Navigator.of(context).pushNamed(cat.route),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconBox(icon: cat.icon, color: cat.color, size: 46),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(cat.title, style: Theme.of(context).textTheme.titleMedium),
                              const SizedBox(height: 2),
                              Text(cat.subtitle, style: Theme.of(context).textTheme.bodyMedium),
                            ],
                          ),
                        ),
                        StatusBadge(label: cat.badge, color: cat.color),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(cat.instructions, style: Theme.of(context).textTheme.bodyMedium),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceAlt(context),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Examples',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                              color: cat.color,
                              letterSpacing: 0.4,
                            ),
                          ),
                          const SizedBox(height: 4),
                          ...cat.examples.map(
                            (ex) => Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: Text('• $ex', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 13.5)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'Start Exercises',
                          style: TextStyle(color: cat.color, fontWeight: FontWeight.w800, fontSize: 13.5),
                        ),
                        const SizedBox(width: 4),
                        Icon(Icons.arrow_forward_rounded, size: 16, color: cat.color),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          const SectionHeader(title: 'More Skill Builders'),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: AppCard(
                  padding: const EdgeInsets.all(14),
                  onTap: () => Navigator.of(context).pushNamed('/rearrangement'),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconBox(icon: Icons.shuffle_rounded, color: AppColors.sky, size: 38),
                      SizedBox(height: 8),
                      Text('Rearrange', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                      Text('3 difficulty levels', style: TextStyle(fontSize: 12, color: AppColors.lightTextMuted)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: AppCard(
                  padding: const EdgeInsets.all(14),
                  onTap: () => Navigator.of(context).pushNamed('/grammar-correction'),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconBox(icon: Icons.spellcheck_rounded, color: AppColors.error, size: 38),
                      SizedBox(height: 8),
                      Text('Correction', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                      Text('Fix grammar live', style: TextStyle(fontSize: 12, color: AppColors.lightTextMuted)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );

    if (embedded) return SafeArea(child: content);
    return Scaffold(
      appBar: AppBar(title: const Text('Sentence Builder')),
      body: content,
    );
  }
}
