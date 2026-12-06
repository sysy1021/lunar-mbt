/// Traditional festivals of the Chinese lunar calendar.

/// Festival celebrated on a lunar date, or `None` if the date is not a
/// traditional festival. Dates in a leap month are never festivals.
pub fn lunar_festival(date : LunarDate) -> String? {
  if date.is_leap_month {
    return None
  }
  match (date.month, date.day) {
    (1, 1) => Some("春节")
    (1, 15) => Some("元宵")
    (2, 2) => Some("龙抬头")
    (3, 3) => Some("上巳")
    (5, 5) => Some("端午")
    (7, 7) => Some("七夕")
    (7, 15) => Some("中元")
    (8, 15) => Some("中秋")
    (9, 9) => Some("重阳")
    (12, 8) => Some("腊八")
    (12, 23) => Some("小年")
    _ => None
  }
}
