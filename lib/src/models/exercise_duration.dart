enum ExerciseDuration {
  min15(minutes: 15),
  min30(minutes: 30),
  min45(minutes: 45),
  min60(minutes: 60),
  min90(minutes: 90),
  min120(minutes: 120);

  const ExerciseDuration({required this.minutes});

  final int minutes;
}
