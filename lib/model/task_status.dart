enum TaskStatus { pending, completed }

extension TaskStatusMapper on TaskStatus {
  String toValue() {
    switch (this) {
      case TaskStatus.pending:
        return 'pending';
      case TaskStatus.completed:
        return 'completed';
    }
  }

  static TaskStatus fromValue(String value) {
    switch (value) {
      case 'completed':
        return TaskStatus.completed;
      case 'pending':
        return TaskStatus.pending;
      default:
        return TaskStatus.pending;
    }
  }
}
