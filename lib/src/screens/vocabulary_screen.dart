import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../components/common_widgets.dart';
import '../context/progress_provider.dart';
import '../theme/app_theme.dart';
import '../utils/learning_data.dart';

class VocabularyScreen extends StatefulWidget {
  const VocabularyScreen({super.key});

  @override
  State<VocabularyScreen> createState() => _VocabularyScreenState();
}

class _VocabularyScreenState extends State<VocabularyScreen> {
  String _level = 'All';
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();
    final favorites = progress.favoriteWords;

    final filtered = LearningData.vocabularyWords.where((w) {
      if (_level == 'Favorites' && !favorites.contains(w.id)) return false;
      if (_level != 'All' && _level != 'Favorites' && w.level != _level) return false;
      if (_search.trim().isNotEmpty) {
        final q = _search.toLowerCase();
        return w.word.toLowerCase().contains(q) || w.meaning.toLowerCase().contains(q);
      }
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Vocabulary Development')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search words or meanings...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
              onChanged: (v) => setState(() => _search = v),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: FilterChipRow(
              items: const ['All', 'Beginner', 'Intermediate', 'Advanced', 'Favorites'],
              selected: _level,
              activeColor: AppColors.warning,
              onSelected: (v) => setState(() => _level = v),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: filtered.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(16),
                    child: EmptyStateCard(
                      icon: Icons.bookmark_border_rounded,
                      title: _level == 'Favorites' ? 'No Favourite Words Yet' : 'No Matching Words',
                      subtitle: _level == 'Favorites'
                          ? 'Tap the heart icon on any word card to save it here for quick revision.'
                          : 'Try adjusting your search query or level filter.',
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    itemCount: filtered.length,
                    itemBuilder: (context, idx) {
                      final w = filtered[idx];
                      final isFav = favorites.contains(w.id);
                      final levelColor = w.level == 'Beginner'
                          ? AppColors.success
                          : w.level == 'Intermediate'
                              ? AppColors.blue
                              : AppColors.purple;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: AppCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Wrap(
                                      crossAxisAlignment: WrapCrossAlignment.center,
                                      spacing: 8,
                                      runSpacing: 4,
                                      children: [
                                        Text(
                                          w.word,
                                          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 20),
                                        ),
                                        Text(
                                          '${w.pos} · ${w.phonetic}',
                                          style: TextStyle(fontSize: 12.5, color: AppTheme.mutedText(context)),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: isFav ? 'Remove favourite' : 'Save favourite',
                                    icon: Icon(
                                      isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                                      color: isFav ? AppColors.pink : AppTheme.mutedText(context),
                                    ),
                                    onPressed: () {
                                      progress.toggleFavoriteWord(w.id);
                                      showAppSnack(
                                        context,
                                        isFav ? 'Removed "${w.word}" from favourites.' : 'Saved "${w.word}" to favourites!',
                                      );
                                    },
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              StatusBadge(label: w.level, color: levelColor),
                              const SizedBox(height: 10),
                              Text(w.meaning, style: Theme.of(context).textTheme.bodyLarge),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: [
                                  ...w.synonyms.map((s) => StatusBadge(label: '≈ $s', color: AppColors.secondary)),
                                  ...w.antonyms.map((a) => StatusBadge(label: '≠ $a', color: AppColors.error)),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: AppTheme.surfaceAlt(context),
                                  borderRadius: BorderRadius.circular(AppRadius.sm),
                                ),
                                child: Text(
                                  '"${w.example}"',
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontStyle: FontStyle.italic),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
