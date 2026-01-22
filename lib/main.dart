import 'package:flutter/material.dart';

void main() {
  runApp(const ToiletTimeFunApp());
}

class ToiletTimeFunApp extends StatelessWidget {
  const ToiletTimeFunApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF4B7BE5),
        primary: const Color(0xFF4B7BE5),
        secondary: const Color(0xFF2BB673),
        surface: const Color(0xFFF4F8FB),
      ),
      scaffoldBackgroundColor: const Color(0xFFF4F8FB),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontWeight: FontWeight.w700,
          color: Color(0xFF1B2A41),
        ),
        titleLarge: TextStyle(
          fontWeight: FontWeight.w600,
          color: Color(0xFF1B2A41),
        ),
      ),
      cardTheme: CardTheme(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        elevation: 2,
      ),
      useMaterial3: true,
    );

    return MaterialApp(
      title: 'Toilet Time Fun',
      theme: theme,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Toilet Time Fun'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pick a potty-time activity 🚽',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            const Text(
              'Sudoku, Tic-Tac-Toe, or a quick laugh. Make every break a fun break.',
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  _MenuCard(
                    title: 'Sudoku Splash',
                    subtitle: 'Brainy bubbles',
                    icon: Icons.grid_4x4,
                    color: const Color(0xFF4B7BE5),
                    onTap: () => _openPage(context, const SudokuPage()),
                  ),
                  _MenuCard(
                    title: 'XO Flush',
                    subtitle: 'Classic tic-tac-toe',
                    icon: Icons.close,
                    color: const Color(0xFF2BB673),
                    onTap: () => _openPage(context, const TicTacToePage()),
                  ),
                  _MenuCard(
                    title: 'Joke Roll',
                    subtitle: 'Toilet humor',
                    icon: Icons.emoji_emotions,
                    color: const Color(0xFFF59F00),
                    onTap: () => _openPage(context, const JokesPage()),
                  ),
                  _MenuCard(
                    title: 'Fresh Tips',
                    subtitle: 'Bathroom breaks done right',
                    icon: Icons.spa,
                    color: const Color(0xFF8E7CC3),
                    onTap: () => _openPage(context, const TipsPage()),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openPage(BuildContext context, Widget page) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => page),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: color.withOpacity(0.15),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TicTacToePage extends StatefulWidget {
  const TicTacToePage({super.key});

  @override
  State<TicTacToePage> createState() => _TicTacToePageState();
}

class _TicTacToePageState extends State<TicTacToePage> {
  List<String?> _board = List.filled(9, null);
  String _currentPlayer = 'X';
  String? _winner;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('XO Flush'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    _statusText(),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Tap a tile to drop your mark.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.builder(
                itemCount: 9,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final value = _board[index];
                  return InkWell(
                    onTap: () => _handleTap(index),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFFD6E2F1),
                          width: 2,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          value ?? '',
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: value == 'X'
                                ? const Color(0xFF4B7BE5)
                                : const Color(0xFF2BB673),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            FilledButton.icon(
              onPressed: _resetGame,
              icon: const Icon(Icons.restart_alt),
              label: const Text('Reset board'),
            ),
          ],
        ),
      ),
    );
  }

  void _handleTap(int index) {
    if (_board[index] != null || _winner != null) {
      return;
    }

    setState(() {
      _board[index] = _currentPlayer;
      _winner = _calculateWinner();
      if (_winner == null) {
        _currentPlayer = _currentPlayer == 'X' ? 'O' : 'X';
      }
    });
  }

  String _statusText() {
    if (_winner != null) {
      return '$_winner wins the flush!';
    }
    if (!_board.contains(null)) {
      return 'It\'s a squeaky clean tie.';
    }
    return 'Player $_currentPlayer, your turn.';
  }

  String? _calculateWinner() {
    const lines = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (final line in lines) {
      final a = _board[line[0]];
      final b = _board[line[1]];
      final c = _board[line[2]];
      if (a != null && a == b && a == c) {
        return a;
      }
    }
    return null;
  }

  void _resetGame() {
    setState(() {
      _board = List.filled(9, null);
      _currentPlayer = 'X';
      _winner = null;
    });
  }
}

class SudokuPage extends StatefulWidget {
  const SudokuPage({super.key});

  @override
  State<SudokuPage> createState() => _SudokuPageState();
}

class _SudokuPageState extends State<SudokuPage> {
  final List<List<int?>> _puzzle = [
    [1, null, null, 4],
    [null, 4, null, null],
    [null, null, 4, null],
    [4, null, null, 1],
  ];

  final List<List<int>> _solution = [
    [1, 2, 3, 4],
    [3, 4, 1, 2],
    [2, 1, 4, 3],
    [4, 3, 2, 1],
  ];

  late List<List<TextEditingController>> _controllers;
  String _message = 'Fill the grid with numbers 1-4.';

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(4, (row) {
      return List.generate(4, (col) {
        final value = _puzzle[row][col];
        return TextEditingController(text: value?.toString() ?? '');
      });
    });
  }

  @override
  void dispose() {
    for (final row in _controllers) {
      for (final controller in row) {
        controller.dispose();
      }
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sudoku Splash'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    _message,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  const Text('Keep each row and column squeaky clean.'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildGrid(),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _checkSolution,
              icon: const Icon(Icons.bubble_chart_outlined),
              label: const Text('Check puzzle'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD6E2F1), width: 2),
      ),
      child: Column(
        children: List.generate(4, (row) {
          return Row(
            children: List.generate(4, (col) {
              final isFixed = _puzzle[row][col] != null;
              return Expanded(
                child: Container(
                  margin: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: isFixed ? const Color(0xFFE8F1FF) : Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFD6E2F1)),
                  ),
                  child: TextField(
                    controller: _controllers[row][col],
                    enabled: !isFixed,
                    textAlign: TextAlign.center,
                    keyboardType: TextInputType.number,
                    maxLength: 1,
                    decoration: const InputDecoration(
                      counterText: '',
                      border: InputBorder.none,
                    ),
                  ),
                ),
              );
            }),
          );
        }),
      ),
    );
  }

  void _checkSolution() {
    final entries = List.generate(4, (row) {
      return List.generate(4, (col) {
        final text = _controllers[row][col].text.trim();
        return int.tryParse(text);
      });
    });

    final isComplete = entries.every(
      (row) => row.every((value) => value != null && value! >= 1 && value <= 4),
    );

    if (!isComplete) {
      setState(() {
        _message = 'Fill every spot with numbers 1-4.';
      });
      return;
    }

    final matches = List.generate(4, (row) {
      return List.generate(4, (col) {
        return entries[row][col] == _solution[row][col];
      });
    });

    final solved = matches.every((row) => row.every((cell) => cell));

    setState(() {
      _message = solved
          ? 'You solved it! Give the toilet a victory flush.'
          : 'Not quite. Give it another scrub!';
    });
  }
}

class JokesPage extends StatelessWidget {
  const JokesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final jokes = [
      'Why did the toilet paper roll down the hill? To get to the bottom.',
      'What do you call a queen who makes bread? A brioche monarch.',
      'I told a toilet joke once. It was a real knee-slapper.',
      'Why did the plumber sleep with a wrench? He wanted tight dreams.',
      'My bathroom tried to tell a joke. It was a bit too dry.',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Joke Roll'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: jokes.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.emoji_emotions, color: Color(0xFFF59F00)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      jokes[index],
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class TipsPage extends StatelessWidget {
  const TipsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tips = [
      'Set a timer for 5-10 minutes to keep breaks healthy.',
      'Stretch your legs between puzzles for better circulation.',
      'Keep wipes handy for a fresh finish.',
      'Sip water after every bathroom break.',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fresh Tips'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.bathroom, color: Color(0xFF8E7CC3)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Quick tips to keep your break comfy.',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: tips.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          const Icon(Icons.water_drop, color: Color(0xFF4B7BE5)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              tips[index],
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
