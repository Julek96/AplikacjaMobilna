class RelaxTechnique {
  final String id;
  final String name;
  final String description;
  final String icon;

  const RelaxTechnique({required this.id, required this.name, required this.description, required this.icon});
  
}

const relaxTechniques = [
  RelaxTechnique(id: 'breathing_478', name: 'Breath 4-7-8', description: 'Short regulation of breath', icon: '🌬️'),
  RelaxTechnique(id: 'neck_stretch', name: 'Nect stretching', description: 'Short brake to stretch muscles of neck', icon: '🧘‍♂️')
];