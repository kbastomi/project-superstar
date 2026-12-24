import 'package:flutter/material.dart';

void main() {
  runApp(const SuperstarApp());
}

class SuperstarApp extends StatelessWidget {
  const SuperstarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Project Superstar',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF6B9D),
          brightness: Brightness.light,
        ).copyWith(
          primary: const Color(0xFFFF5C93),
          secondary: const Color(0xFF9C6BFF),
          tertiary: const Color(0xFFFFC107),
          surface: const Color(0xFFFFF8FC),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF4FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFF4FA),
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Color(0xFF5B2C6F),
            fontSize: 24,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.3,
          ),
        ),
      ),
      home: const SuperstarHomePage(),
    );
  }
}

enum TaskFrequency {
  daily('Daily', '☀️', Color(0xFFFF9F43)),
  weekly('Weekly', '📅', Color(0xFF9C6BFF)),
  special('Special', '✨', Color(0xFFFF5C93));

  const TaskFrequency(this.label, this.emoji, this.color);
  final String label;
  final String emoji;
  final Color color;
}

class TaskItem {
  TaskItem({
    required this.id,
    required this.title,
    required this.points,
    required this.emoji,
    this.frequency = TaskFrequency.daily,
    this.isDone = false,
  });

  final String id;
  final String title;
  final int points;
  final String emoji;
  final TaskFrequency frequency;
  bool isDone;
}

class _EmojiOption {
  const _EmojiOption(this.emoji, this.label);
  final String emoji;
  final String label;
}

const List<_EmojiOption> _categoryOptions = [
  _EmojiOption('📚', 'Homework'),
  _EmojiOption('📖', 'Reading'),
  _EmojiOption('🧹', 'Chores'),
  _EmojiOption('🎨', 'Art'),
  _EmojiOption('🏃', 'Active'),
  _EmojiOption('💖', 'Kindness'),
];

class SuperstarHomePage extends StatefulWidget {
  const SuperstarHomePage({super.key});

  @override
  State<SuperstarHomePage> createState() => _SuperstarHomePageState();
}

class _SuperstarHomePageState extends State<SuperstarHomePage> {
  TaskFrequency _selectedTab = TaskFrequency.daily;
  int _selectedFilter = 0; // 0 = All, 1 = To Do, 2 = Done

  final List<TaskItem> _tasks = [
    TaskItem(
      id: '1',
      title: 'Finish math homework',
      points: 5,
      emoji: '📚',
      frequency: TaskFrequency.daily,
    ),
    TaskItem(
      id: '2',
      title: 'Read for 15 minutes',
      points: 3,
      emoji: '📖',
      frequency: TaskFrequency.daily,
      isDone: true,
    ),
    TaskItem(
      id: '3',
      title: 'Tidy up my desk',
      points: 4,
      emoji: '🧹',
      frequency: TaskFrequency.weekly,
    ),
    TaskItem(
      id: '4',
      title: 'Help make dinner with family',
      points: 10,
      emoji: '💖',
      frequency: TaskFrequency.special,
    ),
  ];

  int get _earnedStars =>
      _tasks.where((t) => t.isDone).fold(0, (sum, t) => sum + t.points);

  int get _totalPossibleStars =>
      _tasks.fold(0, (sum, t) => sum + t.points);

  String get _rankTitle {
    final stars = _earnedStars;
    if (stars >= 30) return 'Galaxy Superstar 👑';
    if (stars >= 20) return 'Shining Star 🌟';
    if (stars >= 10) return 'Star Collector ✨';
    return 'Rising Sparkle 💫';
  }

  List<TaskItem> get _filteredTasks {
    final tabTasks = _tasks.where((t) => t.frequency == _selectedTab);
    if (_selectedFilter == 1) {
      return tabTasks.where((t) => !t.isDone).toList();
    }
    if (_selectedFilter == 2) {
      return tabTasks.where((t) => t.isDone).toList();
    }
    return tabTasks.toList();
  }

  void _toggleTask(TaskItem task) {
    setState(() {
      task.isDone = !task.isDone;
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor:
            task.isDone ? const Color(0xFF9C6BFF) : const Color(0xFF8E7C93),
        duration: const Duration(seconds: 2),
        content: Text(
          task.isDone
              ? 'Yay! +${task.points} ${task.points == 1 ? 'star' : 'stars'} earned! ⭐'
              : 'Task moved back to To Do.',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  void _deleteTask(TaskItem task) {
    setState(() {
      _tasks.removeWhere((t) => t.id == task.id);
    });
  }

  void _showAddTaskSheet() {
    final titleController = TextEditingController();
    int selectedPoints = 3;
    String selectedEmoji = '📚';
    TaskFrequency selectedFrequency = _selectedTab;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final bottomInset = MediaQuery.of(context).viewInsets.bottom;
            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(24, 20, 24, 24 + bottomInset),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 44,
                      height: 5,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE5D4EB),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Add a New Star Task ✨',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF5B2C6F),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: titleController,
                    autofocus: true,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: 'What do you want to do?',
                      hintText: 'e.g. Practice piano for 10 mins',
                      filled: true,
                      fillColor: const Color(0xFFFFF4FA),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Task type',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF6B4C7A),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: TaskFrequency.values.map((freq) {
                      final isSelected = selectedFrequency == freq;
                      return ChoiceChip(
                        label: Text('${freq.emoji} ${freq.label}'),
                        selected: isSelected,
                        selectedColor: freq.color.withValues(alpha: 0.22),
                        backgroundColor: const Color(0xFFF8F1FA),
                        side: BorderSide(
                          color: isSelected
                              ? freq.color
                              : const Color(0xFFEBDCF2),
                        ),
                        onSelected: (_) {
                          setModalState(() => selectedFrequency = freq);
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Pick a category',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF6B4C7A),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _categoryOptions.map((option) {
                      final isSelected = selectedEmoji == option.emoji;
                      return ChoiceChip(
                        label: Text('${option.emoji} ${option.label}'),
                        selected: isSelected,
                        selectedColor: const Color(0xFFFFD6E7),
                        backgroundColor: const Color(0xFFF8F1FA),
                        onSelected: (_) {
                          setModalState(() => selectedEmoji = option.emoji);
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Star points',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF6B4C7A),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF3CD),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '⭐ $selectedPoints ${selectedPoints == 1 ? 'star' : 'stars'}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: Color(0xFFB7791F),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Slider(
                    value: selectedPoints.toDouble(),
                    min: 1,
                    max: 10,
                    divisions: 9,
                    activeColor: const Color(0xFFFFC107),
                    label: '$selectedPoints ⭐',
                    onChanged: (value) {
                      setModalState(() => selectedPoints = value.round());
                    },
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFFF5C93),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: () {
                        final text = titleController.text.trim();
                        if (text.isEmpty) return;
                        setState(() {
                          _tasks.insert(
                            0,
                            TaskItem(
                              id: DateTime.now().microsecondsSinceEpoch.toString(),
                              title: text,
                              points: selectedPoints,
                              emoji: selectedEmoji,
                              frequency: selectedFrequency,
                            ),
                          );
                          _selectedTab = selectedFrequency;
                        });
                        Navigator.of(sheetContext).pop();
                      },
                      icon: const Icon(Icons.star_rounded),
                      label: const Text(
                        'Add Task',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = _totalPossibleStars == 0
        ? 0.0
        : (_earnedStars / _totalPossibleStars).clamp(0.0, 1.0);
    final tasks = _filteredTasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text('⭐ Project Superstar'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              // Star Summary Banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF7EB3), Color(0xFF9C6BFF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF7EB3).withValues(alpha: 0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'My Star Jar',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '$_earnedStars ⭐',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 34,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _rankTitle,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 10,
                        backgroundColor: Colors.white.withValues(alpha: 0.28),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFFFFE066),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$_earnedStars of $_totalPossibleStars stars collected',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Daily / Weekly / Special Tabs
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xFFEBDCF2),
                    width: 1.5,
                  ),
                ),
                child: Row(
                  children: TaskFrequency.values.map((freq) {
                    final isSelected = _selectedTab == freq;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedTab = freq),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? freq.color
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                freq.emoji,
                                style: const TextStyle(fontSize: 14),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                freq.label,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: isSelected
                                      ? Colors.white
                                      : const Color(0xFF6B4C7A),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 12),
              // Filter Chips
              Row(
                children: [
                  _FilterButton(
                    label: 'All',
                    selected: _selectedFilter == 0,
                    onTap: () => setState(() => _selectedFilter = 0),
                  ),
                  const SizedBox(width: 8),
                  _FilterButton(
                    label: 'To Do',
                    selected: _selectedFilter == 1,
                    onTap: () => setState(() => _selectedFilter = 1),
                  ),
                  const SizedBox(width: 8),
                  _FilterButton(
                    label: 'Done ⭐',
                    selected: _selectedFilter == 2,
                    onTap: () => setState(() => _selectedFilter = 2),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // Task List
              Expanded(
                child: tasks.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              '🌟',
                              style: TextStyle(fontSize: 48),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _selectedFilter == 2
                                  ? 'No finished tasks yet — you got this!'
                                  : 'All caught up! Add a new star task.',
                              style: const TextStyle(
                                color: Color(0xFF7B5E8A),
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.only(bottom: 88),
                        itemCount: tasks.length,
                        itemBuilder: (context, index) {
                          final task = tasks[index];
                          return Card(
                            elevation: 0,
                            margin: const EdgeInsets.only(bottom: 10),
                            color: task.isDone
                                ? const Color(0xFFF3EBFA)
                                : Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(
                                color: task.isDone
                                    ? const Color(0xFFD9C2F0)
                                    : const Color(0xFFFFE0EC),
                                width: 1.5,
                              ),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 6,
                              ),
                              onTap: () => _toggleTask(task),
                              leading: CircleAvatar(
                                radius: 22,
                                backgroundColor: task.isDone
                                    ? const Color(0xFFFFE066)
                                    : const Color(0xFFFFEEF5),
                                child: Text(
                                  task.isDone ? '⭐' : task.emoji,
                                  style: const TextStyle(fontSize: 20),
                                ),
                              ),
                              title: Text(
                                task.title,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: task.isDone
                                      ? const Color(0xFF8C739C)
                                      : const Color(0xFF4A2559),
                                  decoration: task.isDone
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFFF3CD),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        '+${task.points} ${task.points == 1 ? 'star' : 'stars'}',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xFFB7791F),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      task.isDone
                                          ? Icons.check_circle_rounded
                                          : Icons.radio_button_unchecked_rounded,
                                      color: task.isDone
                                          ? const Color(0xFF9C6BFF)
                                          : const Color(0xFFFF8AB4),
                                      size: 28,
                                    ),
                                    onPressed: () => _toggleTask(task),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete_outline_rounded,
                                      color: Color(0xFFB9A4C4),
                                      size: 22,
                                    ),
                                    onPressed: () => _deleteTask(task),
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
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddTaskSheet,
        backgroundColor: const Color(0xFFFF5C93),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'New Task',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}

class _FilterButton extends StatelessWidget {
  const _FilterButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: const Color(0xFFFF5C93),
      backgroundColor: Colors.white,
      labelStyle: TextStyle(
        color: selected ? Colors.white : const Color(0xFF6B4C7A),
        fontWeight: FontWeight.w700,
      ),
      side: BorderSide(
        color: selected ? const Color(0xFFFF5C93) : const Color(0xFFEBDCF2),
      ),
    );
  }
}
