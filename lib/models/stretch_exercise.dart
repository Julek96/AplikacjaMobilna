class StretchExercise {
  final String title;
  final String description;
  final int duration;

  const StretchExercise({
    required this.title,
    required this.description,
    required this.duration,
  });
}

const stretchExercises = [

  StretchExercise(
    title: "Przechyl głowę w lewo",
    description: "Powoli przechyl głowę w lewo i utrzymaj pozycję.",
    duration: 20,
  ),

  StretchExercise(
    title: "Przechyl głowę w prawo",
    description: "Powoli przechyl głowę w prawo i utrzymaj pozycję.",
    duration: 20,
  ),

  StretchExercise(
    title: "Krążenie barkami",
    description: "Wykonuj powolne krążenia barkami.",
    duration: 20,
  ),

  StretchExercise(
    title: "Rozciągnij plecy",
    description: "Wyciągnij ręce przed siebie i rozciągnij plecy.",
    duration: 20,
  ),

];