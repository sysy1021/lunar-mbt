/// Day of the week for Gregorian dates.

/// Day of the week: 0 = Sunday, 1 = Monday, ..., 6 = Saturday.
/// Derived from the day count: 1970-01-01 (day 0) was a Thursday.
pub fn weekday(year : Int, month : Int, day : Int) -> Int {
  let days = days_from_civil(year, month, day)
  ((days + 4) % 7 + 7) % 7
}

/// Chinese name of a weekday value returned by `weekday`,
/// e.g. 0 -> "星期日", 6 -> "星期六".
pub fn weekday_name(wd : Int) -> String {
  let names = ["星期日", "星期一", "星期二", "星期三", "星期四", "星期五", "星期六"]
  names[wd]
}
