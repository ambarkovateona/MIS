class Exam {
  final String subject;
  final DateTime dateTime;
  final List<String> rooms;

  Exam({
    required this.subject,
    required this.dateTime,
    required this.rooms,
  });

  // An exam counts as past once its start time has passed
  bool get isPast => dateTime.isBefore(DateTime.now());

  // Date in the format dd.MM.yyyy
  String get formattedDate {
    final day = dateTime.day.toString().padLeft(2, '0');
    final month = dateTime.month.toString().padLeft(2, '0');
    return '$day.$month.${dateTime.year}';
  }

  // Time in the format HH:mm
  String get formattedTime {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}
