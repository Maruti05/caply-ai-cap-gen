import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../../core/widgets/ad_banner_widget.dart';
import '../input/input_screen.dart';

class QuoteTab extends HookWidget {
  const QuoteTab({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedCategory = useState('Motivation');
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    final categories = useMemoized(
      () => const [
        ('Motivation', Icons.bolt_rounded),
        ('Success', Icons.trending_up_rounded),
        ('Love', Icons.favorite_rounded),
        ('Funny', Icons.sentiment_very_satisfied_rounded),
        ('Life', Icons.wb_sunny_rounded),
        ('Fitness', Icons.fitness_center_rounded),
        ('Deep', Icons.psychology_rounded),
        ('Witty', Icons.auto_awesome_rounded),
      ],
    );

    return Column(
      children: [
        const AdBannerWidget(
          padding: EdgeInsets.symmetric(vertical: 4),
          showDivider: true,
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(textTheme, colorScheme),
                        const SizedBox(height: 32),
                        Text(
                          'Explore inspiring quotes for every mood.',
                          style: textTheme.bodyLarge?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 32),
                        Text('Select Category', style: textTheme.titleMedium),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: categories.map((cat) {
                            final name = cat.$1;
                            final icon = cat.$2;
                            final isSelected = selectedCategory.value == name;
                            return ChoiceChip(
                              avatar: Icon(
                                icon,
                                size: 16,
                                color: isSelected
                                    ? colorScheme.onSecondaryContainer
                                    : colorScheme.onSurfaceVariant,
                              ),
                              label: Text(name),
                              selected: isSelected,
                              onSelected: (selected) {
                                if (selected) {
                                  selectedCategory.value = name;
                                }
                              },
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                              side: BorderSide.none,
                              selectedColor: colorScheme.secondaryContainer,
                              backgroundColor: colorScheme
                                  .surfaceContainerHighest
                                  .withValues(alpha: 0.5),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 48),
                        _buildButton(
                          context,
                          colorScheme,
                          selectedCategory.value,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(TextTheme textTheme, ColorScheme colorScheme) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: colorScheme.secondary.withValues(alpha: 0.1),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: const Image(
              image: AssetImage('assets/images/logo.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Daily',
              style: textTheme.labelLarge?.copyWith(
                color: colorScheme.secondary,
              ),
            ),
            Text(
              'Quotes',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildButton(
    BuildContext context,
    ColorScheme colorScheme,
    String category,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 64,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => InputScreen(
                platform: 'General',
                actionType: 'Quotes',
                initialPrompt: category,
              ),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 0,
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.auto_stories_rounded),
            SizedBox(width: 12),
            Text(
              'Find Quotes',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
