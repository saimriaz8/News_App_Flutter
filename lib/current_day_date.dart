DateTime now = DateTime.now();
  String getDayOfWeek(DateTime date) {
    const daysOfWeek = [
      "Monday",
      "Tuesday",
      "Wednesday",
      "Thursday",
      "Friday",
      "Saturday",
      "Sunday",
    ];
    return daysOfWeek[date.weekday - 1];
  }



  String currentDay = getDayOfWeek(now);
  String currentDate = "${now.day}-${now.month}-${now.year}";