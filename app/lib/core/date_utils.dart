class AppDateUtils{
  static bool isSameDay(DateTime a, DateTime b){
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
  static String formatDayMonth(DateTime date){
    final day = date.day.toString().padLeft(2,'0');
    final month = date.month.toString().padLeft(2,'0');
    return '$day.$month';
  }
}