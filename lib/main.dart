import 'dart:math';
import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const KnowItApp());
}

const ink = Color(0xFF47354F);
const cream = Color(0xFFFFF5DF);
const pink = Color(0xFFFFB8C9);
const mint = Color(0xFFBCE8CF);
const blue = Color(0xFFB8D7FF);
const yellow = Color(0xFFFFE08C);
const purple = Color(0xFFD5C4FF);

class KnowItApp extends StatelessWidget {
  const KnowItApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KnowIt!',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: cream,
        colorScheme: ColorScheme.fromSeed(seedColor: pink),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 22, 22, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'KNOWIT! ✦ YOUR LEARNING BUDDY',
                          style: TextStyle(
                            fontSize: 10,
                            letterSpacing: 1,
                            fontWeight: FontWeight.w900,
                            color: ink,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Hey, Smarty!',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1.2,
                            color: ink,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          "Ready for today's adventure?",
                          style: TextStyle(
                            fontSize: 13,
                            color: ink.withValues(alpha: 0.75),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const BearMascot(),
                ],
              ),

              const SizedBox(height: 26),

              // PLAYER PROGRESS
              Container(
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: mint,
                  border: Border.all(color: ink, width: 2.5),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: const [
                    BoxShadow(color: ink, offset: Offset(0, 5)),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: ink, width: 2),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.emoji_events_rounded,
                        color: Color(0xFFE7A62E),
                        size: 35,
                      ),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'MY ADVENTURE',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1,
                              color: ink,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Level 1 · Little Explorer',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: ink,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: const LinearProgressIndicator(
                              value: 0,
                              minHeight: 11,
                              backgroundColor: Colors.white,
                              color: pink,
                            ),
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            '0 XP · Let the fun begin!',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // CATEGORY TITLE
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Pick your quest!',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.7,
                        color: ink,
                      ),
                    ),
                  ),
                  Transform.rotate(
                    angle: 0.15,
                    child: const Text('✦ ✨', style: TextStyle(fontSize: 23)),
                  ),
                ],
              ),
              const SizedBox(height: 7),
              Text(
                'Tiny quizzes, BIG brain energy!',
                style: TextStyle(
                  color: ink.withValues(alpha: 0.7),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 19),

              // TOPIC GRID
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 18,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 0.78,
                children: [
                  TopicCard(
                    title: 'World Flags',
                    subtitle: 'Learn the flags!',
                    emoji: '🌍',
                    color: pink,
                    available: true,
                    buttonLabel: 'SEE FLAGS →',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const WorldFlagsScreen(),
                        ),
                      );
                    },
                  ),
                  TopicCard(
                    title: 'Math Magic',
                    subtitle: 'Numbers can be fun!',
                    emoji: '🧮',
                    color: blue,
                    available: true,
                    buttonLabel: 'SEE MODES →',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MathMagicScreen(),
                        ),
                      );
                    },
                  ),
                  const TopicCard(
                    title: 'History Quest',
                    subtitle: 'Stories from the past',
                    emoji: '🏰',
                    color: yellow,
                  ),
                  const TopicCard(
                    title: 'Brain Sparks',
                    subtitle: 'Facts, science & more',
                    emoji: '💡',
                    color: purple,
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // BOTTOM MESSAGE
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 15,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: ink, width: 2),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Column(
                  children: [
                    Text('🌈 🧸 ⭐', style: TextStyle(fontSize: 25)),
                    SizedBox(height: 7),
                    Text(
                      'Every little fact makes you smarter!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: ink,
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Made with curiosity & love ♡',
                      style: TextStyle(
                        color: Color(0xFF8C778F),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BearMascot extends StatelessWidget {
  const BearMascot({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 0.08,
      child: Container(
        width: 82,
        height: 88,
        decoration: BoxDecoration(
          color: yellow,
          border: Border.all(color: ink, width: 2.5),
          borderRadius: BorderRadius.circular(27),
          boxShadow: const [BoxShadow(color: ink, offset: Offset(0, 4))],
        ),
        child: const Center(child: Text('🐻', style: TextStyle(fontSize: 46))),
      ),
    );
  }
}

class TopicCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String emoji;
  final Color color;
  final bool available;
  final String? buttonLabel;
  final VoidCallback? onTap;

  const TopicCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.color,
    this.available = false,
    this.buttonLabel,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final label =
        buttonLabel ?? (available ? "LET'S PLAY! →" : '🔒 COMING SOON');

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(25),
        onTap: () {
          if (available) {
            if (onTap != null) {
              onTap!();
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WorldFlagsScreen()),
              );
            }
          } else {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('$title is coming soon! ✨')));
          }
        },
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 15, 14, 14),
          decoration: BoxDecoration(
            color: color,
            border: Border.all(color: ink, width: 2.5),
            borderRadius: BorderRadius.circular(25),
            boxShadow: const [BoxShadow(color: ink, offset: Offset(0, 5))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.8),
                      border: Border.all(color: ink, width: 2),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Center(
                      child: Text(emoji, style: const TextStyle(fontSize: 30)),
                    ),
                  ),
                  Text(
                    available ? '✦' : '⋆',
                    style: const TextStyle(
                      fontSize: 28,
                      color: ink,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  height: 1.1,
                  fontWeight: FontWeight.w900,
                  color: ink,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 11,
                  height: 1.3,
                  fontWeight: FontWeight.w600,
                  color: ink,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 7,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: ink, width: 1.8),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: ink,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MathMagicScreen extends StatelessWidget {
  const MathMagicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        foregroundColor: ink,
        elevation: 0,
        title: const Text(
          'Math Magic 🧮',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 8, 22, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: blue,
                border: Border.all(color: ink, width: 2.5),
                borderRadius: BorderRadius.circular(25),
                boxShadow: const [BoxShadow(color: ink, offset: Offset(0, 5))],
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('✨', style: TextStyle(fontSize: 34)),
                  SizedBox(height: 8),
                  Text(
                    'Choose your math challenge!',
                    style: TextStyle(
                      color: ink,
                      fontSize: 21,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Pick a mode and see how many answers you can get.',
                    style: TextStyle(
                      color: ink,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            _MathModeCard(
              title: '60-Second Sprint',
              subtitle: 'Solve as many questions as you can. They get harder as you go!',
              emoji: '⏱️',
              color: yellow,
              buttonLabel: 'PLAY THIS MODE →',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MathSprintGameScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            _MathModeCard(
              title: 'More modes coming soon',
              subtitle: 'New ways to practice math are on the way.',
              emoji: '🔮',
              color: purple,
              buttonLabel: 'COMING SOON',
            ),
          ],
        ),
      ),
    );
  }
}

class _MathModeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String emoji;
  final Color color;
  final String buttonLabel;
  final VoidCallback? onTap;

  const _MathModeCard({
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.color,
    required this.buttonLabel,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: color,
            border: Border.all(color: ink, width: 2.5),
            borderRadius: BorderRadius.circular(24),
            boxShadow: const [BoxShadow(color: ink, offset: Offset(0, 4))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 34)),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  color: ink,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: const TextStyle(
                  color: ink,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 15),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: ink, width: 1.8),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  buttonLabel,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: ink,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MathProblem {
  final String question;
  final int answer;
  final List<int> options;

  _MathProblem(this.question, this.answer, Random random)
    : options = _generateOptions(answer, random);

  static List<int> _generateOptions(int answer, Random random) {
    final options = <int>{answer};
    final range = max(10, answer ~/ 2);
    while (options.length < 4) {
      final offset = random.nextInt(range) + 1;
      final candidate = answer + (random.nextBool() ? offset : -offset);
      if (candidate >= 0) options.add(candidate);
    }
    return options.toList()..shuffle(random);
  }
}

class MathSprintGameScreen extends StatefulWidget {
  const MathSprintGameScreen({super.key});

  @override
  State<MathSprintGameScreen> createState() => _MathSprintGameScreenState();
}

class _MathSprintGameScreenState extends State<MathSprintGameScreen> {
  static const _gameDuration = Duration(seconds: 60);
  final Random _random = Random();
  late _MathProblem _problem;
  late Timer _timer;
  int _remainingSeconds = _gameDuration.inSeconds;
  int _score = 0;
  int _answeredCount = 0;
  String? _feedback;
  bool _isFinished = false;

  @override
  void initState() {
    super.initState();
    _problem = _generateProblem();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_remainingSeconds <= 1) {
        _remainingSeconds = 0;
        _finishGame();
      } else if (mounted) {
        setState(() => _remainingSeconds--);
      }
    });
  }

  _MathProblem _generateProblem() {
    final level = _answeredCount ~/ 4;
    if (level == 0) {
      final first = _random.nextInt(10) + 1;
      final second = _random.nextInt(10) + 1;
      if (_random.nextBool()) {
        return _MathProblem('$first + $second', first + second, _random);
      }
      final larger = max(first, second);
      final smaller = min(first, second);
      return _MathProblem('$larger − $smaller', larger - smaller, _random);
    }

    if (level == 1) {
      final first = _random.nextInt(41) + 10;
      final second = _random.nextInt(41) + 10;
      if (_random.nextBool()) {
        return _MathProblem('$first + $second', first + second, _random);
      }
      final larger = max(first, second);
      final smaller = min(first, second);
      return _MathProblem('$larger − $smaller', larger - smaller, _random);
    }

    if (level == 2) {
      final first = _random.nextInt(11) + 2;
      final second = _random.nextInt(11) + 2;
      return _MathProblem('$first × $second', first * second, _random);
    }

    if (level.isOdd) {
      final first = _random.nextInt(90) + 10;
      final second = _random.nextInt(8) + 2;
      return _MathProblem('$first × $second', first * second, _random);
    }

    final divisor = _random.nextInt(11) + 2;
    final quotient = _random.nextInt(19) + 2;
    return _MathProblem('${divisor * quotient} ÷ $divisor', quotient, _random);
  }

  void _selectAnswer(int answer) {
    if (_isFinished) return;
    final isCorrect = answer == _problem.answer;
    setState(() {
      _answeredCount++;
      if (isCorrect) _score++;
      _feedback = isCorrect
          ? 'Correct! 🎉'
          : 'Not quite — the answer was ${_problem.answer}.';
      _problem = _generateProblem();
    });
  }

  void _finishGame() {
    if (_isFinished) return;
    _isFinished = true;
    _timer.cancel();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => MathSprintResultScreen(
          score: _score,
          answeredCount: _answeredCount,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');

    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        foregroundColor: ink,
        elevation: 0,
        title: const Text(
          '60-Second Sprint ⏱️',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: _SprintStatCard(
                      label: 'TIME LEFT',
                      value: '$minutes:$seconds',
                      color: pink,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _SprintStatCard(
                      label: 'CORRECT',
                      value: '$_score',
                      color: mint,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: _remainingSeconds / _gameDuration.inSeconds,
                  minHeight: 12,
                  backgroundColor: Colors.white,
                  color: pink,
                ),
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 24,
                ),
                decoration: BoxDecoration(
                  color: yellow,
                  border: Border.all(color: ink, width: 2.5),
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: const [
                    BoxShadow(color: ink, offset: Offset(0, 5)),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'SOLVE THIS!',
                      style: TextStyle(
                        color: ink,
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      _problem.question,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: ink,
                        fontSize: 42,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              for (var index = 0; index < _problem.options.length; index++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: SizedBox(
                    height: 52,
                    child: ElevatedButton(
                      key: ValueKey('math-option-$index'),
                      onPressed: () => _selectAnswer(_problem.options[index]),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: ink,
                        side: const BorderSide(color: ink, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(17),
                        ),
                      ),
                      child: Text(
                        '${String.fromCharCode(65 + index)}. ${_problem.options[index]}',
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ),
              SizedBox(
                height: 36,
                child: Center(
                  child: Text(
                    _feedback ?? 'Questions get harder as you answer more!',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: ink,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SprintStatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _SprintStatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: ink, width: 2),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              color: ink,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: ink,
              fontSize: 23,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class MathSprintResultScreen extends StatefulWidget {
  final int score;
  final int answeredCount;

  const MathSprintResultScreen({
    super.key,
    required this.score,
    required this.answeredCount,
  });

  @override
  State<MathSprintResultScreen> createState() => _MathSprintResultScreenState();
}

class _MathSprintResultScreenState extends State<MathSprintResultScreen> {
  late final AudioPlayer _audioPlayer;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _playCompletionSound();
  }

  Future<void> _playCompletionSound() async {
    await _audioPlayer.play(AssetSource('audio/quiz_complete.wav'));
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accuracy = widget.answeredCount == 0
        ? 0
        : (widget.score / widget.answeredCount * 100).round();

    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: purple,
                border: Border.all(color: ink, width: 2.5),
                borderRadius: BorderRadius.circular(30),
                boxShadow: const [BoxShadow(color: ink, offset: Offset(0, 6))],
              ),
              child: Column(
                children: [
                  const Text('⏱️', style: TextStyle(fontSize: 72)),
                  const SizedBox(height: 12),
                  const Text(
                    'TIME’S UP!',
                    style: TextStyle(
                      color: ink,
                      fontSize: 27,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Amazing brain sprint!',
                    style: TextStyle(color: ink, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    '${widget.score} / ${widget.answeredCount}',
                    style: const TextStyle(
                      color: ink,
                      fontSize: 48,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Text(
                    'CORRECT ANSWERS',
                    style: TextStyle(
                      color: ink,
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: ink, width: 2),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      'You answered ${widget.answeredCount} '
                      '${widget.answeredCount == 1 ? 'question' : 'questions'}.\n'
                      'Accuracy: $accuracy%',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: ink,
                        height: 1.6,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MathSprintGameScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ink,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(17),
                        ),
                      ),
                      child: const Text(
                        'PLAY AGAIN ↻',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'BACK TO MATH MAGIC',
                      style: TextStyle(color: ink, fontWeight: FontWeight.w900),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class WorldFlag {
  final String flag;
  final String name;

  const WorldFlag({required this.flag, required this.name});
}

const allWorldFlags = <WorldFlag>[
  WorldFlag(flag: '🇦🇫', name: 'Afghanistan'),
  WorldFlag(flag: '🇦🇱', name: 'Albania'),
  WorldFlag(flag: '🇩🇿', name: 'Algeria'),
  WorldFlag(flag: '🇦🇩', name: 'Andorra'),
  WorldFlag(flag: '🇦🇴', name: 'Angola'),
  WorldFlag(flag: '🇦🇬', name: 'Antigua and Barbuda'),
  WorldFlag(flag: '🇦🇷', name: 'Argentina'),
  WorldFlag(flag: '🇦🇲', name: 'Armenia'),
  WorldFlag(flag: '🇦🇺', name: 'Australia'),
  WorldFlag(flag: '🇦🇹', name: 'Austria'),
  WorldFlag(flag: '🇦🇿', name: 'Azerbaijan'),
  WorldFlag(flag: '🇧🇸', name: 'Bahamas'),
  WorldFlag(flag: '🇧🇭', name: 'Bahrain'),
  WorldFlag(flag: '🇧🇩', name: 'Bangladesh'),
  WorldFlag(flag: '🇧🇧', name: 'Barbados'),
  WorldFlag(flag: '🇧🇾', name: 'Belarus'),
  WorldFlag(flag: '🇧🇪', name: 'Belgium'),
  WorldFlag(flag: '🇧🇿', name: 'Belize'),
  WorldFlag(flag: '🇧🇯', name: 'Benin'),
  WorldFlag(flag: '🇧🇹', name: 'Bhutan'),
  WorldFlag(flag: '🇧🇴', name: 'Bolivia'),
  WorldFlag(flag: '🇧🇦', name: 'Bosnia and Herzegovina'),
  WorldFlag(flag: '🇧🇼', name: 'Botswana'),
  WorldFlag(flag: '🇧🇷', name: 'Brazil'),
  WorldFlag(flag: '🇧🇳', name: 'Brunei'),
  WorldFlag(flag: '🇧🇬', name: 'Bulgaria'),
  WorldFlag(flag: '🇧🇫', name: 'Burkina Faso'),
  WorldFlag(flag: '🇧🇮', name: 'Burundi'),
  WorldFlag(flag: '🇨🇻', name: 'Cabo Verde'),
  WorldFlag(flag: '🇰🇭', name: 'Cambodia'),
  WorldFlag(flag: '🇨🇲', name: 'Cameroon'),
  WorldFlag(flag: '🇨🇦', name: 'Canada'),
  WorldFlag(flag: '🇨🇫', name: 'Central African Republic'),
  WorldFlag(flag: '🇹🇩', name: 'Chad'),
  WorldFlag(flag: '🇨🇱', name: 'Chile'),
  WorldFlag(flag: '🇨🇳', name: 'China'),
  WorldFlag(flag: '🇨🇴', name: 'Colombia'),
  WorldFlag(flag: '🇰🇲', name: 'Comoros'),
  WorldFlag(flag: '🇨🇩', name: 'Congo (DRC)'),
  WorldFlag(flag: '🇨🇬', name: 'Congo (Republic)'),
  WorldFlag(flag: '🇨🇷', name: 'Costa Rica'),
  WorldFlag(flag: '🇨🇮', name: "Côte d'Ivoire"),
  WorldFlag(flag: '🇭🇷', name: 'Croatia'),
  WorldFlag(flag: '🇨🇺', name: 'Cuba'),
  WorldFlag(flag: '🇨🇾', name: 'Cyprus'),
  WorldFlag(flag: '🇨🇿', name: 'Czechia'),
  WorldFlag(flag: '🇩🇰', name: 'Denmark'),
  WorldFlag(flag: '🇩🇯', name: 'Djibouti'),
  WorldFlag(flag: '🇩🇲', name: 'Dominica'),
  WorldFlag(flag: '🇩🇴', name: 'Dominican Republic'),
  WorldFlag(flag: '🇪🇨', name: 'Ecuador'),
  WorldFlag(flag: '🇪🇬', name: 'Egypt'),
  WorldFlag(flag: '🇸🇻', name: 'El Salvador'),
  WorldFlag(flag: '🇬🇶', name: 'Equatorial Guinea'),
  WorldFlag(flag: '🇪🇷', name: 'Eritrea'),
  WorldFlag(flag: '🇪🇪', name: 'Estonia'),
  WorldFlag(flag: '🇸🇿', name: 'Eswatini'),
  WorldFlag(flag: '🇪🇹', name: 'Ethiopia'),
  WorldFlag(flag: '🇫🇯', name: 'Fiji'),
  WorldFlag(flag: '🇫🇮', name: 'Finland'),
  WorldFlag(flag: '🇫🇷', name: 'France'),
  WorldFlag(flag: '🇬🇦', name: 'Gabon'),
  WorldFlag(flag: '🇬🇲', name: 'Gambia'),
  WorldFlag(flag: '🇬🇪', name: 'Georgia'),
  WorldFlag(flag: '🇩🇪', name: 'Germany'),
  WorldFlag(flag: '🇬🇭', name: 'Ghana'),
  WorldFlag(flag: '🇬🇷', name: 'Greece'),
  WorldFlag(flag: '🇬🇩', name: 'Grenada'),
  WorldFlag(flag: '🇬🇹', name: 'Guatemala'),
  WorldFlag(flag: '🇬🇳', name: 'Guinea'),
  WorldFlag(flag: '🇬🇼', name: 'Guinea-Bissau'),
  WorldFlag(flag: '🇬🇾', name: 'Guyana'),
  WorldFlag(flag: '🇭🇹', name: 'Haiti'),
  WorldFlag(flag: '🇭🇳', name: 'Honduras'),
  WorldFlag(flag: '🇭🇺', name: 'Hungary'),
  WorldFlag(flag: '🇮🇸', name: 'Iceland'),
  WorldFlag(flag: '🇮🇳', name: 'India'),
  WorldFlag(flag: '🇮🇩', name: 'Indonesia'),
  WorldFlag(flag: '🇮🇷', name: 'Iran'),
  WorldFlag(flag: '🇮🇶', name: 'Iraq'),
  WorldFlag(flag: '🇮🇪', name: 'Ireland'),
  WorldFlag(flag: '🇮🇱', name: 'Israel'),
  WorldFlag(flag: '🇮🇹', name: 'Italy'),
  WorldFlag(flag: '🇯🇲', name: 'Jamaica'),
  WorldFlag(flag: '🇯🇵', name: 'Japan'),
  WorldFlag(flag: '🇯🇴', name: 'Jordan'),
  WorldFlag(flag: '🇰🇿', name: 'Kazakhstan'),
  WorldFlag(flag: '🇰🇪', name: 'Kenya'),
  WorldFlag(flag: '🇰🇮', name: 'Kiribati'),
  WorldFlag(flag: '🇽🇰', name: 'Kosovo'),
  WorldFlag(flag: '🇰🇼', name: 'Kuwait'),
  WorldFlag(flag: '🇰🇬', name: 'Kyrgyzstan'),
  WorldFlag(flag: '🇱🇦', name: 'Laos'),
  WorldFlag(flag: '🇱🇻', name: 'Latvia'),
  WorldFlag(flag: '🇱🇧', name: 'Lebanon'),
  WorldFlag(flag: '🇱🇸', name: 'Lesotho'),
  WorldFlag(flag: '🇱🇷', name: 'Liberia'),
  WorldFlag(flag: '🇱🇾', name: 'Libya'),
  WorldFlag(flag: '🇱🇮', name: 'Liechtenstein'),
  WorldFlag(flag: '🇱🇹', name: 'Lithuania'),
  WorldFlag(flag: '🇱🇺', name: 'Luxembourg'),
  WorldFlag(flag: '🇲🇬', name: 'Madagascar'),
  WorldFlag(flag: '🇲🇼', name: 'Malawi'),
  WorldFlag(flag: '🇲🇾', name: 'Malaysia'),
  WorldFlag(flag: '🇲🇻', name: 'Maldives'),
  WorldFlag(flag: '🇲🇱', name: 'Mali'),
  WorldFlag(flag: '🇲🇹', name: 'Malta'),
  WorldFlag(flag: '🇲🇭', name: 'Marshall Islands'),
  WorldFlag(flag: '🇲🇷', name: 'Mauritania'),
  WorldFlag(flag: '🇲🇺', name: 'Mauritius'),
  WorldFlag(flag: '🇲🇽', name: 'Mexico'),
  WorldFlag(flag: '🇫🇲', name: 'Micronesia'),
  WorldFlag(flag: '🇲🇩', name: 'Moldova'),
  WorldFlag(flag: '🇲🇨', name: 'Monaco'),
  WorldFlag(flag: '🇲🇳', name: 'Mongolia'),
  WorldFlag(flag: '🇲🇪', name: 'Montenegro'),
  WorldFlag(flag: '🇲🇦', name: 'Morocco'),
  WorldFlag(flag: '🇲🇿', name: 'Mozambique'),
  WorldFlag(flag: '🇲🇲', name: 'Myanmar'),
  WorldFlag(flag: '🇳🇦', name: 'Namibia'),
  WorldFlag(flag: '🇳🇷', name: 'Nauru'),
  WorldFlag(flag: '🇳🇵', name: 'Nepal'),
  WorldFlag(flag: '🇳🇱', name: 'Netherlands'),
  WorldFlag(flag: '🇳🇿', name: 'New Zealand'),
  WorldFlag(flag: '🇳🇮', name: 'Nicaragua'),
  WorldFlag(flag: '🇳🇪', name: 'Niger'),
  WorldFlag(flag: '🇳🇬', name: 'Nigeria'),
  WorldFlag(flag: '🇰🇵', name: 'North Korea'),
  WorldFlag(flag: '🇲🇰', name: 'North Macedonia'),
  WorldFlag(flag: '🇳🇴', name: 'Norway'),
  WorldFlag(flag: '🇴🇲', name: 'Oman'),
  WorldFlag(flag: '🇵🇰', name: 'Pakistan'),
  WorldFlag(flag: '🇵🇼', name: 'Palau'),
  WorldFlag(flag: '🇵🇸', name: 'Palestine'),
  WorldFlag(flag: '🇵🇦', name: 'Panama'),
  WorldFlag(flag: '🇵🇬', name: 'Papua New Guinea'),
  WorldFlag(flag: '🇵🇾', name: 'Paraguay'),
  WorldFlag(flag: '🇵🇪', name: 'Peru'),
  WorldFlag(flag: '🇵🇭', name: 'Philippines'),
  WorldFlag(flag: '🇵🇱', name: 'Poland'),
  WorldFlag(flag: '🇵🇹', name: 'Portugal'),
  WorldFlag(flag: '🇶🇦', name: 'Qatar'),
  WorldFlag(flag: '🇷🇴', name: 'Romania'),
  WorldFlag(flag: '🇷🇺', name: 'Russia'),
  WorldFlag(flag: '🇷🇼', name: 'Rwanda'),
  WorldFlag(flag: '🇰🇳', name: 'Saint Kitts and Nevis'),
  WorldFlag(flag: '🇱🇨', name: 'Saint Lucia'),
  WorldFlag(flag: '🇻🇨', name: 'Saint Vincent and the Grenadines'),
  WorldFlag(flag: '🇼🇸', name: 'Samoa'),
  WorldFlag(flag: '🇸🇲', name: 'San Marino'),
  WorldFlag(flag: '🇸🇹', name: 'Sao Tome and Principe'),
  WorldFlag(flag: '🇸🇦', name: 'Saudi Arabia'),
  WorldFlag(flag: '🇸🇳', name: 'Senegal'),
  WorldFlag(flag: '🇷🇸', name: 'Serbia'),
  WorldFlag(flag: '🇸🇨', name: 'Seychelles'),
  WorldFlag(flag: '🇸🇱', name: 'Sierra Leone'),
  WorldFlag(flag: '🇸🇬', name: 'Singapore'),
  WorldFlag(flag: '🇸🇰', name: 'Slovakia'),
  WorldFlag(flag: '🇸🇮', name: 'Slovenia'),
  WorldFlag(flag: '🇸🇧', name: 'Solomon Islands'),
  WorldFlag(flag: '🇸🇴', name: 'Somalia'),
  WorldFlag(flag: '🇿🇦', name: 'South Africa'),
  WorldFlag(flag: '🇰🇷', name: 'South Korea'),
  WorldFlag(flag: '🇸🇸', name: 'South Sudan'),
  WorldFlag(flag: '🇪🇸', name: 'Spain'),
  WorldFlag(flag: '🇱🇰', name: 'Sri Lanka'),
  WorldFlag(flag: '🇸🇩', name: 'Sudan'),
  WorldFlag(flag: '🇸🇷', name: 'Suriname'),
  WorldFlag(flag: '🇸🇪', name: 'Sweden'),
  WorldFlag(flag: '🇨🇭', name: 'Switzerland'),
  WorldFlag(flag: '🇸🇾', name: 'Syria'),
  WorldFlag(flag: '🇹🇼', name: 'Taiwan'),
  WorldFlag(flag: '🇹🇯', name: 'Tajikistan'),
  WorldFlag(flag: '🇹🇿', name: 'Tanzania'),
  WorldFlag(flag: '🇹🇭', name: 'Thailand'),
  WorldFlag(flag: '🇹🇱', name: 'Timor-Leste'),
  WorldFlag(flag: '🇹🇬', name: 'Togo'),
  WorldFlag(flag: '🇹🇴', name: 'Tonga'),
  WorldFlag(flag: '🇹🇹', name: 'Trinidad and Tobago'),
  WorldFlag(flag: '🇹🇳', name: 'Tunisia'),
  WorldFlag(flag: '🇹🇷', name: 'Turkey'),
  WorldFlag(flag: '🇹🇲', name: 'Turkmenistan'),
  WorldFlag(flag: '🇹🇻', name: 'Tuvalu'),
  WorldFlag(flag: '🇺🇬', name: 'Uganda'),
  WorldFlag(flag: '🇺🇦', name: 'Ukraine'),
  WorldFlag(flag: '🇦🇪', name: 'United Arab Emirates'),
  WorldFlag(flag: '🇬🇧', name: 'United Kingdom'),
  WorldFlag(flag: '🇺🇸', name: 'United States'),
  WorldFlag(flag: '🇺🇾', name: 'Uruguay'),
  WorldFlag(flag: '🇺🇿', name: 'Uzbekistan'),
  WorldFlag(flag: '🇻🇺', name: 'Vanuatu'),
  WorldFlag(flag: '🇻🇦', name: 'Vatican City'),
  WorldFlag(flag: '🇻🇪', name: 'Venezuela'),
  WorldFlag(flag: '🇻🇳', name: 'Vietnam'),
  WorldFlag(flag: '🇾🇪', name: 'Yemen'),
  WorldFlag(flag: '🇿🇲', name: 'Zambia'),
  WorldFlag(flag: '🇿🇼', name: 'Zimbabwe'),
];

class FlagQuestion {
  final String flag;
  final String question;
  final List<String> options;
  final String answer;
  final String fact;

  const FlagQuestion({
    required this.flag,
    required this.question,
    required this.options,
    required this.answer,
    required this.fact,
  });
}

class WorldFlagsScreen extends StatelessWidget {
  const WorldFlagsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        foregroundColor: ink,
        elevation: 0,
        title: const Text(
          'World Flags 🌍',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: mint,
                  border: Border.all(color: ink, width: 2.5),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(color: ink, offset: Offset(0, 4)),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'MEMORIZE THE FLAGS',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                        color: ink,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Explore all ${allWorldFlags.length} flags before you start the quiz!',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: ink.withValues(alpha: 0.8),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(22, 0, 22, 16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.35,
                ),
                itemCount: allWorldFlags.length,
                itemBuilder: (context, index) {
                  final item = allWorldFlags[index];
                  final colors = [pink, blue, yellow, purple, mint];
                  final cardColor = colors[index % colors.length];
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: cardColor,
                      border: Border.all(color: ink, width: 2),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(color: ink, offset: Offset(0, 3)),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(item.flag, style: const TextStyle(fontSize: 38)),
                        const SizedBox(height: 8),
                        Text(
                          item.name,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: ink,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 20),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const FlagQuizScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ink,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "LET'S PLAY! START QUIZ →",
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FlagQuizScreen extends StatefulWidget {
  const FlagQuizScreen({super.key});

  @override
  State<FlagQuizScreen> createState() => _FlagQuizScreenState();
}

class _FlagQuizScreenState extends State<FlagQuizScreen> {
  static const _quizLength = 10;
  late final List<FlagQuestion> questions;
  final Random _random = Random();
  int questionIndex = 0;
  int score = 0;
  String? selectedAnswer;
  bool answered = false;

  @override
  void initState() {
    super.initState();
    questions = _generateQuestions();
  }

  List<FlagQuestion> _generateQuestions() {
    final pool = List<WorldFlag>.from(allWorldFlags)..shuffle(_random);
    final count = min(_quizLength, pool.length);
    return List<FlagQuestion>.generate(count, (index) {
      final correct = pool[index];
      final wrongPool =
          allWorldFlags.where((flag) => flag.name != correct.name).toList()
            ..shuffle(_random);
      final options = <String>[
        correct.name,
        ...wrongPool.take(3).map((flag) => flag.name),
      ]..shuffle(_random);

      return FlagQuestion(
        flag: correct.flag,
        question: 'Which country does this flag belong to?',
        options: options,
        answer: correct.name,
        fact: 'This is the national flag of ${correct.name}.',
      );
    });
  }

  FlagQuestion get currentQuestion => questions[questionIndex];

  void selectAnswer(String option) {
    if (answered) return;

    setState(() {
      selectedAnswer = option;
      answered = true;

      if (option == currentQuestion.answer) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (questionIndex < questions.length - 1) {
      setState(() {
        questionIndex++;
        selectedAnswer = null;
        answered = false;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              QuizResultScreen(score: score, total: questions.length),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = currentQuestion;

    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        foregroundColor: ink,
        elevation: 0,
        title: const Text(
          'World Flags 🌍',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'QUESTION ${questionIndex + 1} OF '
                    '${questions.length}',
                    style: const TextStyle(
                      color: ink,
                      fontWeight: FontWeight.w900,
                      fontSize: 12,
                    ),
                  ),
                  Text(
                    '⭐ $score points',
                    style: const TextStyle(
                      color: ink,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: (questionIndex + 1) / questions.length,
                  minHeight: 12,
                  backgroundColor: Colors.white,
                  color: pink,
                ),
              ),
              const SizedBox(height: 28),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: yellow,
                  border: Border.all(color: ink, width: 2.5),
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: const [
                    BoxShadow(color: ink, offset: Offset(0, 5)),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'GUESS THE FLAG!',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                        color: ink,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(question.flag, style: const TextStyle(fontSize: 100)),
                    const SizedBox(height: 18),
                    Text(
                      question.question,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 19,
                        color: ink,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              ...question.options.map((option) {
                final isSelected = selectedAnswer == option;
                final isCorrect = option == question.answer;

                Color cardColor = Colors.white;

                if (answered && isCorrect) {
                  cardColor = mint;
                } else if (answered && isSelected && !isCorrect) {
                  cardColor = pink;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => selectAnswer(option),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 17,
                        ),
                        decoration: BoxDecoration(
                          color: cardColor,
                          border: Border.all(color: ink, width: 2),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                option,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: ink,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                            if (answered && isCorrect)
                              const Icon(
                                Icons.check_circle_rounded,
                                color: Color(0xFF315B3B),
                              )
                            else if (answered && isSelected)
                              const Icon(
                                Icons.cancel_rounded,
                                color: Color(0xFFB83250),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
              if (answered) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: selectedAnswer == question.answer ? mint : pink,
                    border: Border.all(color: ink, width: 2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        selectedAnswer == question.answer
                            ? '🎉 YOU GOT IT!'
                            : '💡 LEARN SOMETHING NEW!',
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          color: ink,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Answer: ${question.answer}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          color: ink,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        question.fact,
                        style: const TextStyle(
                          color: ink,
                          height: 1.4,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton(
                  onPressed: nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ink,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 54),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  child: Text(
                    questionIndex == questions.length - 1
                        ? 'SEE MY RESULTS 🏆'
                        : 'NEXT QUESTION →',
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class QuizResultScreen extends StatefulWidget {
  final int score;
  final int total;

  const QuizResultScreen({super.key, required this.score, required this.total});

  @override
  State<QuizResultScreen> createState() => _QuizResultScreenState();
}

class _QuizResultScreenState extends State<QuizResultScreen> {
  late final AudioPlayer _audioPlayer;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _playCompletionSound();
  }

  Future<void> _playCompletionSound() async {
    await _audioPlayer.play(AssetSource('audio/quiz_complete.wav'));
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final xp = widget.score * 10;
    final percentage = widget.score / widget.total;
    final message = percentage == 1
        ? 'PERFECT SCORE! 🌟'
        : percentage >= 0.6
        ? 'GREAT JOB, EXPLORER! 🎉'
        : 'KEEP LEARNING! 💪';

    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: purple,
                border: Border.all(color: ink, width: 2.5),
                borderRadius: BorderRadius.circular(30),
                boxShadow: const [BoxShadow(color: ink, offset: Offset(0, 6))],
              ),
              child: Column(
                children: [
                  const Text('🏆', style: TextStyle(fontSize: 85)),
                  const SizedBox(height: 14),
                  const Text(
                    'QUIZ COMPLETE!',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                      color: ink,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      color: ink,
                    ),
                  ),
                  const SizedBox(height: 25),
                  Text(
                    '${widget.score} / ${widget.total}',
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w900,
                      color: ink,
                    ),
                  ),
                  const Text(
                    'CORRECT ANSWERS',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: ink,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: ink, width: 2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '⭐ You earned $xp XP!\n'
                      '🧠 Every question is a chance to learn.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        height: 1.8,
                        fontWeight: FontWeight.w800,
                        color: ink,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const FlagQuizScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ink,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(17),
                        ),
                      ),
                      child: const Text(
                        'PLAY AGAIN ↻',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text(
                      'BACK TO HOME',
                      style: TextStyle(color: ink, fontWeight: FontWeight.w900),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
