/// Achievements worked out from the user's saved data.
enum TravelBadge {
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

  bool has(TravelBadge badge) => switch (badge) {
    TravelBadge.firstVisit => visited >= 1,
    TravelBadge.fiveVisits => visited >= 5,
    TravelBadge.allVisits => places > 0 && visited >= places,
    TravelBadge.firstNote => notes >= 1,
    TravelBadge.firstQuiz => quizzesFinished >= 1,
    TravelBadge.perfectQuiz => perfectQuizzes >= 1,
    TravelBadge.allQuizzes => places > 0 && perfectQuizzes >= places,
    TravelBadge.threeRatings => ratings >= 3,
  };
}
