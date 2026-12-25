/// Task categories for the starter engine classifier.
enum TaskCategory {
  study,
  exercise,
  cleaning,
  writing,
  coding,
  communication,
  admin,
  creative,
  personal,
  unknown,
}

/// A generated starter action.
class StarterAction {
  final String action;
  final int estimatedSeconds;
  final String starterType;
  final double confidence;
  final bool isFromAI;

  const StarterAction({
    required this.action,
    this.estimatedSeconds = 20,
    this.starterType = 'generic',
    this.confidence = 1.0,
    this.isFromAI = false,
  });

  StarterAction copyWith({
    String? action,
    int? estimatedSeconds,
    String? starterType,
    double? confidence,
    bool? isFromAI,
  }) {
    return StarterAction(
      action: action ?? this.action,
      estimatedSeconds: estimatedSeconds ?? this.estimatedSeconds,
      starterType: starterType ?? this.starterType,
      confidence: confidence ?? this.confidence,
      isFromAI: isFromAI ?? this.isFromAI,
    );
  }

  Map<String, dynamic> toJson() => {
        'action': action,
        'estimatedSeconds': estimatedSeconds,
        'starterType': starterType,
        'confidence': confidence,
        'isFromAI': isFromAI,
      };

  factory StarterAction.fromJson(Map<String, dynamic> json) => StarterAction(
        action: json['action'] as String? ?? json['starter_action'] as String? ?? '',
        estimatedSeconds: json['estimatedSeconds'] as int? ??
            json['estimated_seconds'] as int? ??
            20,
        starterType: json['starterType'] as String? ??
            json['starter_type'] as String? ??
            'generic',
        confidence: (json['confidence'] as num?)?.toDouble() ?? 1.0,
        isFromAI: json['isFromAI'] as bool? ?? false,
      );

  /// Generic fallback when everything fails.
  static const StarterAction fallback = StarterAction(
    action: 'Open the material you need for this task.',
    estimatedSeconds: 15,
    starterType: 'generic_open',
    confidence: 0.5,
    isFromAI: false,
  );
}

/// A recorded task.
class TaskRecord {
  final String id;
  final String originalTask;
  final TaskCategory category;
  final String starterAction;
  final String starterType;
  final DateTime createdAt;

  const TaskRecord({
    required this.id,
    required this.originalTask,
    required this.category,
    required this.starterAction,
    required this.starterType,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'originalTask': originalTask,
        'category': category.name,
        'starterAction': starterAction,
        'starterType': starterType,
        'createdAt': createdAt.toIso8601String(),
      };

  factory TaskRecord.fromJson(Map<String, dynamic> json) => TaskRecord(
        id: json['id'] as String,
        originalTask: json['originalTask'] as String,
        category: TaskCategory.values.firstWhere(
          (c) => c.name == json['category'],
          orElse: () => TaskCategory.unknown,
        ),
        starterAction: json['starterAction'] as String,
        starterType: json['starterType'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}

/// A recorded session.
class SessionRecord {
  final String id;
  final String taskId;
  final String taskName;
  final String starterAction;
  final DateTime startedAt;
  final DateTime? endedAt;
  final int durationSeconds;
  final bool continued;
  final bool completed;
  final String? exitReason;

  SessionRecord copyWith({
    DateTime? endedAt,
    int? durationSeconds,
    bool? continued,
  }) {
    return SessionRecord(
      id: id,
      taskId: taskId,
      taskName: taskName,
      starterAction: starterAction,
      startedAt: startedAt,
      endedAt: endedAt ?? this.endedAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      continued: continued ?? this.continued,
      completed: completed,
      exitReason: exitReason,
    );
  }

  const SessionRecord({
    required this.id,
    required this.taskId,
    required this.taskName,
    required this.starterAction,
    required this.startedAt,
    this.endedAt,
    required this.durationSeconds,
    required this.continued,
    required this.completed,
    this.exitReason,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'taskId': taskId,
        'taskName': taskName,
        'starterAction': starterAction,
        'startedAt': startedAt.toIso8601String(),
        'endedAt': endedAt?.toIso8601String(),
        'durationSeconds': durationSeconds,
        'continued': continued,
        'completed': completed,
        'exitReason': exitReason,
      };

  factory SessionRecord.fromJson(Map<String, dynamic> json) => SessionRecord(
        id: json['id'] as String,
        taskId: json['taskId'] as String,
        taskName: json['taskName'] as String,
        starterAction: json['starterAction'] as String,
        startedAt: DateTime.parse(json['startedAt'] as String),
        endedAt: json['endedAt'] != null
            ? DateTime.parse(json['endedAt'] as String)
            : null,
        durationSeconds: json['durationSeconds'] as int,
        continued: json['continued'] as bool,
        completed: json['completed'] as bool,
        exitReason: json['exitReason'] as String?,
      );
}

/// Timer state for the countdown screen.
enum TimerState {
  idle,
  running,
  paused,
  completed,
}

/// The timer that is running now, saved so it survives Android closing the app.
class ActiveTimer {
  final String taskName;
  final String starterAction;
  final DateTime startedAt;
  final DateTime endsAt;
  final int durationSeconds;

  /// Set when the user kept going, so the time is added to that session.
  final String? sessionId;

  const ActiveTimer({
    required this.taskName,
    required this.starterAction,
    required this.startedAt,
    required this.endsAt,
    required this.durationSeconds,
    this.sessionId,
  });

  Map<String, dynamic> toJson() => {
        'taskName': taskName,
        'starterAction': starterAction,
        'startedAt': startedAt.toIso8601String(),
        'endsAt': endsAt.toIso8601String(),
        'durationSeconds': durationSeconds,
        'sessionId': sessionId,
      };

  factory ActiveTimer.fromJson(Map<String, dynamic> json) => ActiveTimer(
        taskName: json['taskName'] as String,
        starterAction: json['starterAction'] as String,
        startedAt: DateTime.parse(json['startedAt'] as String),
        endsAt: DateTime.parse(json['endsAt'] as String),
        durationSeconds: json['durationSeconds'] as int,
        sessionId: json['sessionId'] as String?,
      );
}
