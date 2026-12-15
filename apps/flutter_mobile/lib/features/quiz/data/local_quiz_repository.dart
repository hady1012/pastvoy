import '../domain/quiz.dart';

/// Bundled, offline quiz questions keyed by destination id.
///
/// Questions use widely documented general-knowledge facts only. They are a
/// learning aid and are not a historically reviewed reconstruction claim.
class LocalQuizRepository {
  const LocalQuizRepository._();

  static const instance = LocalQuizRepository._();

  bool hasQuiz(String destinationId) => _quizzes.containsKey(destinationId);

  List<QuizQuestion> questionsFor(String destinationId) =>
      _quizzes[destinationId] ?? const [];
}

const _quizzes = <String, List<QuizQuestion>>{
  'caesarea-demo': [
    QuizQuestion(
      prompt: 'Which ruler built the harbour city of Caesarea Maritima?',
      options: ['Herod the Great', 'Alexander the Great', 'Hadrian', 'Saladin'],
      correctIndex: 0,
      explanation:
          'Herod the Great founded the city in the late 1st century BCE.',
    ),
    QuizQuestion(
      prompt: 'Caesarea was named in honour of which Roman emperor?',
      options: ['Nero', 'Augustus', 'Trajan', 'Constantine'],
      correctIndex: 1,
      explanation: 'The name honours Caesar Augustus, Herod\'s patron.',
    ),
    QuizQuestion(
      prompt: 'What was the name of Caesarea\'s ancient artificial harbour?',
      options: ['Piraeus', 'Ostia', 'Sebastos', 'Portus'],
      correctIndex: 2,
      explanation: 'Sebastos is the Greek form of "Augustus".',
    ),
  ],
  'petra-demo': [
    QuizQuestion(
      prompt: 'Which people made Petra their capital?',
      options: ['Phoenicians', 'Nabataeans', 'Hittites', 'Assyrians'],
      correctIndex: 1,
      explanation: 'Petra was the capital of the Nabataean kingdom.',
    ),
    QuizQuestion(
      prompt: 'What is the narrow gorge leading into Petra called?',
      options: ['The Siq', 'The Wadi Rum', 'The Negev', 'The Kidron'],
      correctIndex: 0,
      explanation: 'Visitors still enter Petra through the Siq.',
    ),
    QuizQuestion(
      prompt: 'What is Petra\'s most famous rock-cut facade popularly called?',
      options: ['The Lighthouse', 'The Citadel', 'The Treasury', 'The Forum'],
      correctIndex: 2,
      explanation: 'Al-Khazneh is popularly known as the Treasury.',
    ),
  ],
  'colosseum-demo': [
    QuizQuestion(
      prompt: 'What was the original name of the Colosseum?',
      options: [
        'Circus Maximus',
        'Flavian Amphitheatre',
        'Theatre of Pompey',
        'Pantheon',
      ],
      correctIndex: 1,
      explanation: 'It was built by the Flavian dynasty of emperors.',
    ),
    QuizQuestion(
      prompt: 'Which emperor began building the Colosseum?',
      options: ['Vespasian', 'Caligula', 'Marcus Aurelius', 'Julius Caesar'],
      correctIndex: 0,
      explanation: 'Vespasian began it around 70-72 CE.',
    ),
    QuizQuestion(
      prompt: 'Under which emperor was the Colosseum inaugurated in 80 CE?',
      options: ['Domitian', 'Augustus', 'Titus', 'Nero'],
      correctIndex: 2,
      explanation: 'Titus, Vespasian\'s son, opened it with long games.',
    ),
  ],
  'jerusalem-demo': [
    QuizQuestion(
      prompt: 'Into how many traditional quarters is the Old City divided?',
      options: ['Two', 'Three', 'Four', 'Six'],
      correctIndex: 2,
      explanation:
          'The Muslim, Christian, Jewish and Armenian quarters are the '
          'traditional division.',
    ),
    QuizQuestion(
      prompt: 'Which Ottoman sultan built the present Old City walls?',
      options: [
        'Mehmed II',
        'Suleiman the Magnificent',
        'Selim I',
        'Abdul Hamid II',
      ],
      correctIndex: 1,
      explanation: 'The walls were rebuilt in the 1530s under Suleiman.',
    ),
    QuizQuestion(
      prompt: 'In which year was the Old City added to the UNESCO list?',
      options: ['1972', '1981', '1999', '2005'],
      correctIndex: 1,
      explanation: 'It was inscribed on the World Heritage List in 1981.',
    ),
  ],
};
