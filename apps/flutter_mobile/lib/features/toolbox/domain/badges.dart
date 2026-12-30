/// Achievements worked out from the user's saved data.
enum Badge {
  firstVisit,
  fiveVisits,
  allVisits,
  firstNote,
  firstQuiz,
  perfectQuiz,
  allQuizzes,
  threeRatings,
}

/// The numbers the badges depend on.
class BadgeProgress {
  const BadgeProgress({
    this.places = 0,
    this.visited = 0,
    this.notes = 0,
    this.quizzesFinished = 0,
    this.perfectQuizzes = 0,
    this.ratings = 0,
  });

  final int places;
  final int visited;
  final int notes;
  final int quizzesFinished;

  /// Places whose best score is a full score.
  final int perfectQuizzes;
  final int ratings;

  bool has(Badge badge) => switch (badge) {
    Badge.firstVisit => visited >= 1,
    Badge.fiveVisits => visited >= 5,
    Badge.allVisits => places > 0 && visited >= places,
    Badge.firstNote => notes >= 1,
    Badge.firstQuiz => quizzesFinished >= 1,
    Badge.perfectQuiz => perfectQuizzes >= 1,
    Badge.allQuizzes => places > 0 && perfectQuizzes >= places,
    Badge.threeRatings => ratings >= 3,
  };
}
