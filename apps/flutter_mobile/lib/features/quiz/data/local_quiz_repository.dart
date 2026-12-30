import '../domain/quiz.dart';

/// Bundled, offline quiz questions keyed by destination id.
///
/// Questions use widely documented general-knowledge facts only. They are a
/// learning aid and are not a historically reviewed reconstruction claim.
class LocalQuizRepository {
  const LocalQuizRepository._();

  static const instance = LocalQuizRepository._();

  bool hasQuiz(String destinationId) => _quizzes.containsKey(destinationId);

  List<QuizQuestion> get allQuestions => [
    for (final questions in _quizzes.values) ...questions,
  ];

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
  'giza-pyramids': [
    QuizQuestion(
      prompt: 'For which pharaoh was the Great Pyramid of Giza built?',
      options: ['Ramesses II', 'Khufu', 'Tutankhamun', 'Akhenaten'],
      correctIndex: 1,
      explanation: 'The Great Pyramid is the tomb of Khufu (Cheops).',
    ),
    QuizQuestion(
      prompt: 'Which monument has a lion\'s body and a human head?',
      options: ['The Great Sphinx', 'The Colossi', 'Abu Simbel', 'Karnak'],
      correctIndex: 0,
      explanation: 'The Great Sphinx lies beside the Giza pyramids.',
    ),
    QuizQuestion(
      prompt: 'Which Seven Wonders list still has a standing monument?',
      options: [
        'The Ancient Wonders',
        'The Medieval Wonders',
        'The Industrial Wonders',
        'The Natural Wonders',
      ],
      correctIndex: 0,
      explanation:
          'The Great Pyramid is the only Ancient Wonder still standing.',
    ),
  ],
  'jerash-ruins': [
    QuizQuestion(
      prompt: 'Jerash was a city of which Roman-era league of towns?',
      options: ['The Decapolis', 'The Delian League', 'The Hanse', 'Etruria'],
      correctIndex: 0,
      explanation: 'Gerasa belonged to the Decapolis, ten Hellenistic cities.',
    ),
    QuizQuestion(
      prompt: 'What unusual shape is Jerash\'s famous colonnaded plaza?',
      options: ['Triangular', 'Oval', 'Hexagonal', 'Star-shaped'],
      correctIndex: 1,
      explanation: 'The Oval Plaza is ringed by Ionic columns.',
    ),
    QuizQuestion(
      prompt: 'Which emperor\'s visit is marked by an arch at Jerash?',
      options: ['Hadrian', 'Nero', 'Diocletian', 'Caligula'],
      correctIndex: 0,
      explanation: 'Hadrian\'s Arch was built for his visit around 130 CE.',
    ),
  ],
  'acropolis-athens': [
    QuizQuestion(
      prompt: 'To which goddess was the Parthenon dedicated?',
      options: ['Hera', 'Aphrodite', 'Athena', 'Artemis'],
      correctIndex: 2,
      explanation: 'It honoured Athena Parthenos, patron of Athens.',
    ),
    QuizQuestion(
      prompt: 'Which statesman led the Acropolis building programme?',
      options: ['Pericles', 'Solon', 'Leonidas', 'Alexander'],
      correctIndex: 0,
      explanation: 'Pericles championed it in the 5th century BCE.',
    ),
    QuizQuestion(
      prompt: 'What are the sculpted maidens of the Erechtheion called?',
      options: ['Muses', 'Caryatids', 'Sirens', 'Nymphs'],
      correctIndex: 1,
      explanation: 'The Caryatids serve as columns on the south porch.',
    ),
  ],
  'pompeii-ruins': [
    QuizQuestion(
      prompt: 'Which volcano buried Pompeii?',
      options: ['Etna', 'Stromboli', 'Vesuvius', 'Santorini'],
      correctIndex: 2,
      explanation: 'Mount Vesuvius erupted in 79 CE.',
    ),
    QuizQuestion(
      prompt: 'Which Roman writer described the eruption in his letters?',
      options: ['Pliny the Younger', 'Virgil', 'Cicero', 'Ovid'],
      correctIndex: 0,
      explanation: 'He wrote two letters to the historian Tacitus.',
    ),
    QuizQuestion(
      prompt: 'Which neighbouring town was also buried in the eruption?',
      options: ['Ostia', 'Herculaneum', 'Ravenna', 'Paestum'],
      correctIndex: 1,
      explanation: 'Herculaneum was covered by pyroclastic flows.',
    ),
  ],
  'stonehenge': [
    QuizQuestion(
      prompt: 'Stonehenge\'s layout aligns with which yearly event?',
      options: ['The solstices', 'Full moons', 'Eclipses', 'Spring tides'],
      correctIndex: 0,
      explanation: 'It frames the midsummer sunrise and midwinter sunset.',
    ),
    QuizQuestion(
      prompt: 'Where did Stonehenge\'s smaller bluestones come from?',
      options: ['Scotland', 'Wales', 'France', 'Ireland'],
      correctIndex: 1,
      explanation: 'They came from the Preseli Hills in west Wales.',
    ),
    QuizQuestion(
      prompt: 'In which English county does Stonehenge stand?',
      options: ['Kent', 'Cornwall', 'Wiltshire', 'Yorkshire'],
      correctIndex: 2,
      explanation: 'It stands on Salisbury Plain in Wiltshire.',
    ),
  ],
  'machu-picchu': [
    QuizQuestion(
      prompt: 'Which civilisation built Machu Picchu?',
      options: ['The Maya', 'The Aztecs', 'The Inca', 'The Olmec'],
      correctIndex: 2,
      explanation: 'It was built for the Inca emperor Pachacuti.',
    ),
    QuizQuestion(
      prompt: 'Who brought Machu Picchu to world attention in 1911?',
      options: [
        'Hiram Bingham',
        'Howard Carter',
        'Heinrich Schliemann',
        'Arthur Evans',
      ],
      correctIndex: 0,
      explanation: 'The Yale lecturer Hiram Bingham publicised the site.',
    ),
    QuizQuestion(
      prompt: 'Which steep peak rises behind the citadel?',
      options: ['Aconcagua', 'Huayna Picchu', 'Chimborazo', 'Misti'],
      correctIndex: 1,
      explanation: 'Huayna Picchu appears in most classic photos.',
    ),
  ],
  'angkor-wat': [
    QuizQuestion(
      prompt: 'To which Hindu god was Angkor Wat first dedicated?',
      options: ['Shiva', 'Brahma', 'Vishnu', 'Ganesha'],
      correctIndex: 2,
      explanation: 'King Suryavarman II dedicated it to Vishnu.',
    ),
    QuizQuestion(
      prompt: 'Which national flag shows Angkor Wat?',
      options: ['Thailand', 'Cambodia', 'Laos', 'Vietnam'],
      correctIndex: 1,
      explanation: 'Its towers appear on the flag of Cambodia.',
    ),
    QuizQuestion(
      prompt: 'Which direction does Angkor Wat face, unlike most temples?',
      options: ['West', 'East', 'North', 'South'],
      correctIndex: 0,
      explanation: 'Its west-facing entrance is unusual for Khmer temples.',
    ),
  ],
  'great-wall': [
    QuizQuestion(
      prompt: 'Which dynasty built most of the wall seen by visitors today?',
      options: ['Qin', 'Han', 'Tang', 'Ming'],
      correctIndex: 3,
      explanation: 'The brick and stone sections are mostly Ming.',
    ),
    QuizQuestion(
      prompt: 'Which emperor first linked earlier walls into one system?',
      options: ['Qin Shi Huang', 'Kublai Khan', 'Kangxi', 'Wu Zetian'],
      correctIndex: 0,
      explanation: 'The first emperor of a unified China joined them.',
    ),
    QuizQuestion(
      prompt: 'What was the wall\'s main purpose?',
      options: [
        'Flood control',
        'Defence of the northern frontier',
        'A trade road',
        'Irrigation',
      ],
      correctIndex: 1,
      explanation: 'It defended against raids from the northern steppe.',
    ),
  ],
};
