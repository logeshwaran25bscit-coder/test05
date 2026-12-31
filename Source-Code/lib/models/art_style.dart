class ArtStyle {
  const ArtStyle({
    required this.id,
    required this.name,
    required this.region,
    required this.description,
    required this.materials,
    required this.motifs,
  });

  final String id;
  final String name;
  final String region;
  final String description;
  final String materials;
  final String motifs;
}

const artStyles = <ArtStyle>[
  ArtStyle(
    id: 'madhubani',
    name: 'Madhubani',
    region: 'Mithila, Bihar, India',
    description: 'A regional painting tradition recognized for dense pattern, strong outlines, and subjects drawn from nature, stories, and community life.',
    materials: 'Traditionally natural pigments on prepared walls or paper; modern works use varied surfaces and colors.',
    motifs: 'Fish, birds, plants, geometric borders, and narrative scenes.',
  ),
  ArtStyle(
    id: 'warli',
    name: 'Warli',
    region: 'Maharashtra, India',
    description: 'A community art tradition using rhythmic geometric figures to depict daily life, work, celebrations, and the natural world.',
    materials:
        'Traditionally white rice-paste pigment on an earth-colored wall.',
    motifs: 'Human figures, trees, animals, circles, and communal dance.',
  ),
  ArtStyle(
    id: 'gond',
    name: 'Gond',
    region: 'Central India',
    description: 'A diverse Indigenous painting tradition whose artists build forms with repeated lines, dots, and marks.',
    materials:
        'Contemporary works often use paper, canvas, and commercial paints.',
    motifs: 'Animals, plants, stories, and relationships between people and nature.',
  ),
  ArtStyle(
    id: 'pattachitra',
    name: 'Pattachitra',
    region: 'Odisha and Bengal, India',
    description: 'A family of painted-cloth and scroll traditions with controlled outlines and detailed narrative compositions.',
    materials: 'Prepared cloth or scrolls, mineral and plant colors, and fine brushes.',
    motifs: 'Mythological stories, ornamental borders, and figures in profile.',
  ),
  ArtStyle(
    id: 'kalamkari',
    name: 'Kalamkari',
    region: 'Andhra Pradesh and Telangana, India',
    description: 'A textile tradition combining hand-drawn or block-printed designs with carefully applied dyes.',
    materials: 'Cotton cloth, a pen or carved blocks, and prepared dyes.',
    motifs: 'Floral vines, trees, and narrative panels.',
  ),
  ArtStyle(
    id: 'rangoli',
    name: 'Rangoli and Kolam',
    region: 'South Asia',
    description: 'Floor-drawing traditions made for homes and communal occasions, with practices that vary by place and community.',
    materials: 'Rice flour, colored powders, flowers, or other locally used materials.',
    motifs: 'Repeated dots, loops, symmetry, geometry, and floral forms.',
  ),
  ArtStyle(
    id: 'ajanta',
    name: 'Ajanta murals',
    region: 'Maharashtra, India',
    description: 'Paintings in rock-cut Buddhist monuments that preserve stories, figures, ornament, and evidence of historical workshop practice.',
    materials: 'Mineral pigments applied to prepared plaster surfaces.',
    motifs: 'Narrative scenes, courtly life, plants, and expressive figures.',
  ),
  ArtStyle(
    id: 'ukiyo-e',
    name: 'Ukiyo-e',
    region: 'Japan',
    description: 'A printmaking tradition that developed through collaboration between designers, carvers, printers, and publishers.',
    materials: 'Woodblocks, water-based pigments, and handmade paper.',
    motifs: 'Landscapes, actors, daily life, and seasonal scenes.',
  ),
];
