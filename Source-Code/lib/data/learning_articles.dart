class LearningArticle {
  const LearningArticle({
    required this.id,
    required this.title,
    required this.summary,
    required this.assetPath,
  });

  final String id;
  final String title;
  final String summary;
  final String assetPath;
}

const learningArticles = <LearningArticle>[
  LearningArticle(
    id: 'coloring-types',
    title: 'Art coloring types',
    summary: 'Explore color by medium, style, and purpose.',
    assetPath: 'assets/learning/01-art-coloring-types.md',
  ),
  LearningArticle(
    id: 'folk-art-history',
    title: 'A history of folk art',
    summary: 'Learn how community traditions carry local knowledge and visual language.',
    assetPath: 'assets/learning/02-folk-art-history.md',
  ),
  LearningArticle(
    id: 'traditional-coloring',
    title: 'Different types of art colouring',
    summary: 'Compare traditional and contemporary coloring media.',
    assetPath: 'assets/learning/03-art-colouring-types.md',
  ),
  LearningArticle(
    id: 'natural-colors',
    title: 'Importance of natural colors',
    summary: 'Explore natural color knowledge, materials, and responsible use.',
    assetPath: 'assets/learning/04-importance-of-natural-colors.md',
  ),
  LearningArticle(
    id: 'color-patterns',
    title: 'Traditional color patterns',
    summary: 'Discover pattern, repetition, and regional visual traditions.',
    assetPath: 'assets/learning/05-traditional-color-patterns.md',
  ),
  LearningArticle(
    id: 'ancient-techniques',
    title: 'Ancient painting techniques',
    summary: 'Learn about the surfaces, binders, and methods behind historic painting.',
    assetPath: 'assets/learning/06-ancient-painting-techniques.md',
  ),
  LearningArticle(
    id: 'natural-dyes',
    title: 'How natural dyes are made',
    summary: 'Follow the basic steps from source material to dyed fiber.',
    assetPath: 'assets/learning/07-how-natural-dyes-are-made.md',
  ),
  LearningArticle(
    id: 'coloring-tools',
    title: 'Tools used for art coloring',
    summary: 'Choose tools and surfaces to suit a coloring technique.',
    assetPath: 'assets/learning/08-art-coloring-tools.md',
  ),
  LearningArticle(
    id: 'traditional-styles',
    title: 'Famous traditional coloring styles',
    summary: 'Meet art traditions through their materials and visual features.',
    assetPath: 'assets/learning/09-famous-traditional-coloring-styles.md',
  ),
  LearningArticle(
    id: 'combinations',
    title: 'Meaning of color combinations',
    summary: 'See how hue, contrast, and context shape a palette.',
    assetPath: 'assets/learning/10-meaning-of-color-combinations.md',
  ),
  LearningArticle(
    id: 'tutorials',
    title: 'Simple coloring tutorials',
    summary: 'Practice with short, approachable coloring exercises.',
    assetPath: 'assets/learning/11-simple-coloring-tutorials.md',
  ),
  LearningArticle(
    id: 'indian-designs',
    title: 'Traditional Indian art designs',
    summary: 'Explore selected Indian art traditions with contextual notes.',
    assetPath: 'assets/learning/12-traditional-indian-art-designs.md',
  ),
  LearningArticle(
    id: 'colors-culture',
    title: 'Use of colors in culture',
    summary: 'Explore contextual color associations without treating them as universal.',
    assetPath: 'assets/learning/13-colors-in-culture.md',
  ),
  LearningArticle(
    id: 'brushes',
    title: 'Painting brush types',
    summary: 'Learn how brush shapes and fibers affect marks.',
    assetPath: 'assets/learning/14-painting-brushes.md',
  ),
  LearningArticle(
    id: 'beginner-designs',
    title: 'Easy designs for beginners',
    summary: 'Try small designs that build confidence with color.',
    assetPath: 'assets/learning/15-easy-designs-for-beginners.md',
  ),
  LearningArticle(
    id: 'preserving-art',
    title: 'Preserving traditional art',
    summary: 'Support living traditions, artists, and material knowledge.',
    assetPath: 'assets/learning/16-preserving-traditional-art.md',
  ),
  LearningArticle(
    id: 'historical-artworks',
    title: 'Famous historical artworks',
    summary: 'Look at influential works through their materials and palettes.',
    assetPath: 'assets/learning/17-famous-historical-artworks.md',
  ),
  LearningArticle(
    id: 'warm-cool',
    title: 'Warm and cool colors',
    summary: 'Use relative color temperature to shape focus and atmosphere.',
    assetPath: 'assets/learning/18-warm-and-cool-colors.md',
  ),
  LearningArticle(
    id: 'festival-art',
    title: 'Traditional festival art',
    summary: 'Explore festival designs and their local contexts.',
    assetPath: 'assets/learning/19-traditional-festival-art-designs.md',
  ),
  LearningArticle(
    id: 'artists',
    title: 'Artists and artworks',
    summary: 'Meet artists and consider how they used color.',
    assetPath: 'assets/learning/20-famous-artists-and-artworks.md',
  ),
  LearningArticle(
    id: 'coloring-methods',
    title: 'Different coloring methods',
    summary: 'Compare layering, washes, hatching, and other techniques.',
    assetPath: 'assets/learning/21-different-coloring-methods.md',
  ),
  LearningArticle(
    id: 'mandala-designs',
    title: 'Simple mandala designs',
    summary: 'Practice symmetry, repetition, and palette planning.',
    assetPath: 'assets/learning/22-simple-mandala-coloring-designs.md',
  ),
  LearningArticle(
    id: 'cultural-importance',
    title: 'Cultural importance of art',
    summary: 'Understand art as identity, memory, and shared expression.',
    assetPath: 'assets/learning/23-cultural-importance-of-art.md',
  ),
  LearningArticle(
    id: 'improve-coloring',
    title: 'Tips to improve coloring',
    summary: 'Build control through small, repeatable practice habits.',
    assetPath: 'assets/learning/24-tips-for-improving-colouring.md',
  ),
  LearningArticle(
    id: 'natural-materials',
    title: 'Natural coloring materials',
    summary:
        'Compare earth, plant, and animal-based colorants and their safety.',
    assetPath: 'assets/learning/25-natural-coloring-materials.md',
  ),
  LearningArticle(
    id: 'mixing-basics',
    title: 'Color mixing basics',
    summary:
        'Test small mixtures and record proportions for repeatable results.',
    assetPath: 'assets/learning/26-color-mixing-basics.md',
  ),
  LearningArticle(
    id: 'coloring-examples',
    title: 'Step-by-step coloring examples',
    summary: 'Follow guided leaf and sunset studies.',
    assetPath: 'assets/learning/27-step-by-step-coloring-examples.md',
  ),
];
