class Artwork {
  const Artwork({
    required this.id,
    required this.title,
    required this.artist,
    required this.origin,
    required this.colorStory,
  });

  final String id;
  final String title;
  final String artist;
  final String origin;
  final String colorStory;
}

const famousArtworks = <Artwork>[
  Artwork(
    id: 'starry-night',
    title: 'The Starry Night',
    artist: 'Vincent van Gogh',
    origin: 'Saint-Rémy-de-Provence, 1889',
    colorStory: 'Swirling blues and luminous yellows create movement and contrast across the night sky.',
  ),
  Artwork(
    id: 'great-wave',
    title: 'The Great Wave off Kanagawa',
    artist: 'Katsushika Hokusai',
    origin: 'Japan, about 1831',
    colorStory: 'Prussian blue and pale paper tones make the wave feel both graphic and expansive.',
  ),
  Artwork(
    id: 'mona-lisa',
    title: 'Mona Lisa',
    artist: 'Leonardo da Vinci',
    origin: 'Italy, early 16th century',
    colorStory: 'Layered earth colors and soft transitions help unify the figure and landscape.',
  ),
  Artwork(
    id: 'water-lilies',
    title: 'Water Lilies',
    artist: 'Claude Monet',
    origin: 'France, 1890s–1920s',
    colorStory: 'Changing greens, blues, violets, and reflections describe light on water.',
  ),
  Artwork(
    id: 'guernica',
    title: 'Guernica',
    artist: 'Pablo Picasso',
    origin: 'Spain, 1937',
    colorStory: 'A restricted grayscale palette intensifies the mural’s sharp forms and emotional force.',
  ),
  Artwork(
    id: 'bharat-mata',
    title: 'Bharat Mata',
    artist: 'Abanindranath Tagore',
    origin: 'India, 1905',
    colorStory: 'A restrained warm palette supports the painting’s symbolic and historical context.',
  ),
  Artwork(
    id: 'night-watch',
    title: 'The Night Watch',
    artist: 'Rembrandt van Rijn',
    origin: 'Dutch Republic, 1642',
    colorStory: 'Warm highlights emerge from deep shadows to guide attention through a busy scene.',
  ),
  Artwork(
    id: 'birth-of-venus',
    title: 'The Birth of Venus',
    artist: 'Sandro Botticelli',
    origin: 'Florence, late 15th century',
    colorStory: 'Pale skin tones, flowing hair, and a cool sea establish a delicate, balanced palette.',
  ),
  Artwork(
    id: 'girl-pearl',
    title: 'Girl with a Pearl Earring',
    artist: 'Johannes Vermeer',
    origin: 'Dutch Republic, about 1665',
    colorStory: 'A luminous earring and blue headscarf stand out against a dark ground.',
  ),
  Artwork(
    id: 'raja-ravi-varma',
    title: 'Hamsa Damayanti',
    artist: 'Raja Ravi Varma',
    origin: 'India, late 19th century',
    colorStory: 'Rich textiles and naturalistic lighting join Indian subjects with academic painting methods.',
  ),
  Artwork(
    id: 'ajanta-bodhisattva',
    title: 'Bodhisattva Padmapani mural',
    artist: 'Ajanta workshop',
    origin: 'Ajanta, India, about the 5th–6th century',
    colorStory: 'Earth pigments and carefully modulated contours give the figure a composed presence.',
  ),
  Artwork(
    id: 'monet-impression',
    title: 'Impression, Sunrise',
    artist: 'Claude Monet',
    origin: 'France, 1872',
    colorStory:
        'A small orange sun contrasts with cool blue-gray water and mist.',
  ),
];
