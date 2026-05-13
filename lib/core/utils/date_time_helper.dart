class DateTimeHelper {
  DateTimeHelper._();

  static String formatDate(
    DateTime date,
  ) {
    return
        "${date.day}/${date.month}/${date.year}";
  }
}