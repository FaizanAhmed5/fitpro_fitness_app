import 'package:flutter/material.dart';
import 'dart:async';

class WorkoutDetailPage extends StatefulWidget {
  final Map<String, dynamic> workout;

  const WorkoutDetailPage({required this.workout, Key? key}) : super(key: key);

  @override
  _WorkoutDetailPageState createState() => _WorkoutDetailPageState();
}

class _WorkoutDetailPageState extends State<WorkoutDetailPage> {
  bool _isWorkoutStarted = false;
  int _currentExerciseIndex = 0;
  Timer? _timer;
  int _secondsRemaining = 40;

  final List<Map<String, dynamic>> _exercises = [
    {'name': 'Warm-up Jog', 'duration': 60, 'reps': null},
    {'name': 'Push-ups', 'duration': 40, 'reps': '15 reps'},
    {'name': 'Squats', 'duration': 40, 'reps': '20 reps'},
    {'name': 'Plank', 'duration': 40, 'reps': 'Hold'},
    {'name': 'Lunges', 'duration': 40, 'reps': '12 each leg'},
    {'name': 'Burpees', 'duration': 40, 'reps': '10 reps'},
    {'name': 'Mountain Climbers', 'duration': 40, 'reps': '20 reps'},
    {'name': 'Rest', 'duration': 30, 'reps': null},
  ];

  void _startWorkout() {
    setState(() {
      _isWorkoutStarted = true;
      _secondsRemaining = _exercises[_currentExerciseIndex]['duration'];
    });
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        _nextExercise();
      }
    });
  }

  void _nextExercise() {
    _timer?.cancel();
    if (_currentExerciseIndex < _exercises.length - 1) {
      setState(() {
        _currentExerciseIndex++;
        _secondsRemaining = _exercises[_currentExerciseIndex]['duration'];
      });
      _startTimer();
    } else {
      _completeWorkout();
    }
  }

  void _previousExercise() {
    _timer?.cancel();
    if (_currentExerciseIndex > 0) {
      setState(() {
        _currentExerciseIndex--;
        _secondsRemaining = _exercises[_currentExerciseIndex]['duration'];
      });
      _startTimer();
    }
  }

  void _completeWorkout() {
    _timer?.cancel();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Icon(Icons.celebration, color: Colors.amber, size: 32),
            SizedBox(width: 12),
            Text('Workout Complete!'),
          ],
        ),
        content: Text('Great job! You\'ve completed the workout.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentExercise = _exercises[_currentExerciseIndex];

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(widget.workout['name']),
        backgroundColor: widget.workout['color'],
        foregroundColor: Colors.white,
      ),
      body: _isWorkoutStarted ? _buildWorkoutView() : _buildOverviewView(),
    );
  }

  Widget _buildOverviewView() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Image
          Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  widget.workout['color'],
                  widget.workout['color'].withOpacity(0.7)
                ],
              ),
            ),
            child: Center(
              child: Icon(
                widget.workout['icon'],
                size: 80,
                color: Colors.white,
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.workout['name'],
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                SizedBox(height: 16),

                // Stats Row
                Row(
                  children: [
                    _StatChip(
                      icon: Icons.timer,
                      label: widget.workout['duration'],
                    ),
                    SizedBox(width: 12),
                    _StatChip(
                      icon: Icons.local_fire_department,
                      label: widget.workout['calories'],
                    ),
                    SizedBox(width: 12),
                    _StatChip(
                      icon: Icons.fitness_center,
                      label: widget.workout['exercises'],
                    ),
                  ],
                ),
                SizedBox(height: 24),

                Text(
                  'Exercise List',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                SizedBox(height: 16),

                // Exercise List
                ...List.generate(_exercises.length, (index) {
                  final exercise = _exercises[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 12),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 5,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: widget.workout['color'].withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '${index + 1}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: widget.workout['color'],
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                exercise['name'],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey[800],
                                ),
                              ),
                              if (exercise['reps'] != null)
                                Text(
                                  exercise['reps'],
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[600],
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Text(
                          '${exercise['duration']}s',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                SizedBox(height: 24),

                // Start Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _startWorkout,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: widget.workout['color'],
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Start Workout',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWorkoutView() {
    final currentExercise = _exercises[_currentExerciseIndex];
    final progress = (_currentExerciseIndex + 1) / _exercises.length;

    return Column(
      children: [
        // Progress Bar
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey[200],
          valueColor: AlwaysStoppedAnimation<Color>(widget.workout['color']),
          minHeight: 4,
        ),

        Expanded(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Exercise ${_currentExerciseIndex + 1}/${_exercises.length}',
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
                SizedBox(height: 24),
                Text(
                  currentExercise['name'],
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                  textAlign: TextAlign.center,
                ),
                if (currentExercise['reps'] != null) ...[
                  SizedBox(height: 8),
                  Text(
                    currentExercise['reps'],
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                ],
                SizedBox(height: 48),
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.workout['color'].withOpacity(0.1),
                    border: Border.all(color: widget.workout['color'], width: 8),
                  ),
                  child: Center(
                    child: Text(
                      '$_secondsRemaining',
                      style: TextStyle(
                        fontSize: 64,
                        fontWeight: FontWeight.bold,
                        color: widget.workout['color'],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 48),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (_currentExerciseIndex > 0)
                      IconButton(
                        onPressed: _previousExercise,
                        icon: Icon(Icons.skip_previous, size: 40),
                        color: widget.workout['color'],
                      ),
                    SizedBox(width: 32),
                    IconButton(
                      onPressed: _nextExercise,
                      icon: Icon(Icons.skip_next, size: 40),
                      color: widget.workout['color'],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _StatChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.grey[700]),
          SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(fontSize: 14, color: Colors.grey[700]),
          ),
        ],
      ),
    );
  }
}
