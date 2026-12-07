/// Chinese lunar calendar core: Gregorian <-> lunar conversion for 1900-2100.
///
/// Encoding of `lunar_info` (one entry per year, 1900..2100):
/// - bits 0-3 (0xF): leap month number, 0 means no leap month that year
/// - bit 16 (0x10000): leap month length, 1 = 30 days, 0 = 29 days
/// - bits 4-15: lengths of regular months 1..12; month m uses bit (0x10000 >> m),
///   1 = 30 days, 0 = 29 days

#derive(Eq, Debug)
pub(all) struct LunarDate {
  year : Int
  month : Int // 1..12
  day : Int // 1..30
  is_leap_month : Bool
}

#derive(Eq, Debug)
pub(all) struct SolarDate {
  year : Int
  month : Int
  day : Int
}

fn lunar_info_table() -> Array[Int] {
  [
    0x04bd8, 0x04ae0, 0x0a570, 0x054d5, 0x0d260, 0x0d950, 0x16554, 0x056a0, 0x09ad0, 0x055d2,
    0x04ae0, 0x0a5b6, 0x0a4d0, 0x0d250, 0x1d255, 0x0b540, 0x0d6a0, 0x0ada2, 0x095b0, 0x14977,
    0x04970, 0x0a4b0, 0x0b4b5, 0x06a50, 0x06d40, 0x1ab54, 0x02b60, 0x09570, 0x052f2, 0x04970,
    0x06566, 0x0d4a0, 0x0ea50, 0x06e95, 0x05ad0, 0x02b60, 0x186e3, 0x092e0, 0x1c8d7, 0x0c950,
    0x0d4a0, 0x1d8a6, 0x0b550, 0x056a0, 0x1a5b4, 0x025d0, 0x092d0, 0x0d2b2, 0x0a950, 0x0b557,
    0x06ca0, 0x0b550, 0x15355, 0x04da0, 0x0a5b0, 0x14573, 0x052b0, 0x0a9a8, 0x0e950, 0x06aa0,
    0x0aea6, 0x0ab50, 0x04b60, 0x0aae4, 0x0a570, 0x05260, 0x0f263, 0x0d950, 0x05b57, 0x056a0,
    0x096d0, 0x04dd5, 0x04ad0, 0x0a4d0, 0x0d4d4, 0x0d250, 0x0d558, 0x0b540, 0x0b6a0, 0x195a6,
    0x095b0, 0x049b0, 0x0a974, 0x0a4b0, 0x0b27a, 0x06a50, 0x06d40, 0x0af46, 0x0ab60, 0x09570,
    0x04af5, 0x04970, 0x064b0, 0x074a3, 0x0ea50, 0x06b58, 0x055c0, 0x0ab60, 0x096d5, 0x092e0,
    0x0c960, 0x0d954, 0x0d4a0, 0x0da50, 0x07552, 0x056a0, 0x0abb7, 0x025d0, 0x092d0, 0x0cab5,
    0x0a950, 0x0b4a0, 0x0baa4, 0x0ad50, 0x055d9, 0x04ba0, 0x0a5b0, 0x15176, 0x052b0, 0x0a930,
    0x07954, 0x06aa0, 0x0ad50, 0x05b52, 0x04b60, 0x0a6e6, 0x0a4e0, 0x0d260, 0x0ea65, 0x0d530,
    0x05aa0, 0x076a3, 0x096d0, 0x04afb, 0x04ad0, 0x0a4d0, 0x1d0b6, 0x0d250, 0x0d520, 0x0dd45,
    0x0b5a0, 0x056d0, 0x055b2, 0x049b0, 0x0a577, 0x0a4b0, 0x0aa50, 0x1b255, 0x06d20, 0x0ada0,
    0x14b63, 0x09370, 0x049f8, 0x04970, 0x064b0, 0x168a6, 0x0ea50, 0x06b20, 0x1a6c4, 0x0aae0,
    0x0a2e0, 0x0d2e3, 0x0c960, 0x0d557, 0x0d4a0, 0x0da50, 0x05d55, 0x056a0, 0x0a6d0, 0x055d4,
    0x052d0, 0x0a9b8, 0x0a950, 0x0b4a0, 0x0b6a6, 0x0ad50, 0x055a0, 0x0aba4, 0x0a5b0, 0x052b0,
    0x0b273, 0x06930, 0x07337, 0x06aa0, 0x0ad50, 0x14b55, 0x04b60, 0x0a570, 0x054e4, 0x0d160,
    0x0e968, 0x0d520, 0x0daa0, 0x16aa6, 0x056d0, 0x04ae0, 0x0a9d4, 0x0a2d0, 0x0d150, 0x0f252,
    0x0d960,
  ]
}

fn info_of(year : Int) -> Int {
  lunar_info_table()[year - 1900]
}

/// Which month is the leap month of a lunar year; 0 = no leap month.
pub fn leap_month(year : Int) -> Int {
  info_of(year) & 0xf
}

/// Days in the leap month of a lunar year; 0 if there is no leap month.
pub fn leap_days(year : Int) -> Int {
  if leap_month(year) == 0 {
    0
  } else if (info_of(year) & 0x10000) != 0 {
    30
  } else {
    29
  }
}

/// Days in a regular (non-leap) lunar month, 29 or 30.
pub fn month_days(year : Int, month : Int) -> Int {
  if (info_of(year) & (0x10000 >> month)) != 0 {
    30
  } else {
    29
  }
}

/// Total days in a lunar year, including its leap month if any.
pub fn year_days(year : Int) -> Int {
  let info = info_of(year)
  let mut sum = 348
  let mut bit = 0x8000
  while bit > 0x8 {
    if (info & bit) != 0 {
      sum = sum + 1
    }
    bit = bit >> 1
  }
  sum + leap_days(year)
}

/// Days since 1970-01-01 for a Gregorian date (Howard Hinnant's algorithm).
fn days_from_civil(y : Int, m : Int, d : Int) -> Int {
  let yy = if m <= 2 { y - 1 } else { y }
  let era = (if yy >= 0 { yy } else { yy - 399 }) / 400
  let yoe = yy - era * 400
  let mp = (m + 9) % 12
  let doy = (153 * mp + 2) / 5 + d - 1
  let doe = yoe * 365 + yoe / 4 - yoe / 100 + doy
  era * 146097 + doe - 719468
}

/// Inverse of `days_from_civil`.
fn civil_from_days(z0 : Int) -> SolarDate {
  let z = z0 + 719468
  let era = (if z >= 0 { z } else { z - 146096 }) / 146097
  let doe = z - era * 146097
  let yoe = (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365
  let y = yoe + era * 400
  let doy = doe - (365 * yoe + yoe / 4 - yoe / 100)
  let mp = (5 * doy + 2) / 153
  let d = doy - (153 * mp + 2) / 5 + 1
  let m = if mp < 10 { mp + 3 } else { mp - 9 }
  { year: if m <= 2 { y + 1 } else { y }, month: m, day: d }
}

/// Convert a Gregorian date to the Chinese lunar date.
/// Supported range: 1900-01-31 .. 2100-12-31.
pub fn solar_to_lunar(year : Int, month : Int, day : Int) -> LunarDate {
  let mut offset =
    days_from_civil(year, month, day) - days_from_civil(1900, 1, 31)
  let mut ly = 1900
  while offset >= year_days(ly) {
    offset = offset - year_days(ly)
    ly = ly + 1
  }
  let leap = leap_month(ly)
  let mut lm = 1
  let mut cur_leap = false
  let mut leap_pending = leap != 0
  let mut done = false
  while !done {
    let days_here = if cur_leap { leap_days(ly) } else { month_days(ly, lm) }
    if offset < days_here {
      done = true
    } else {
      offset = offset - days_here
      if !cur_leap && leap_pending && lm == leap {
        cur_leap = true
        leap_pending = false
      } else {
        cur_leap = false
        lm = lm + 1
      }
    }
  }
  { year: ly, month: lm, day: offset + 1, is_leap_month: cur_leap }
}

/// Whether a Gregorian year is a leap year.
fn gregorian_leap_year(year : Int) -> Bool {
  (year % 4 == 0 && year % 100 != 0) || year % 400 == 0
}

/// Days in a Gregorian month; 0 when `month` is outside 1..12.
fn gregorian_month_days(year : Int, month : Int) -> Int {
  match month {
    1 | 3 | 5 | 7 | 8 | 10 | 12 => 31
    4 | 6 | 9 | 11 => 30
    2 => if gregorian_leap_year(year) { 29 } else { 28 }
    _ => 0
  }
}

/// Whether a Gregorian date actually exists (month in 1..12 and day in
/// 1..days-of-month). `days_from_civil` on its own normalizes impossible
/// dates (2026-02-30 becomes 2026-03-02), so checked conversions must
/// validate with this first.
pub fn is_valid_solar_date(year : Int, month : Int, day : Int) -> Bool {
  month >= 1 && month <= 12 && day >= 1 && day <= gregorian_month_days(year, month)
}

/// Checked version of `solar_to_lunar`: returns `None` when the Gregorian
/// date does not exist (e.g. 2026-02-30) or is outside the supported
/// range 1900-01-31 .. 2100-12-31.
pub fn solar_to_lunar_checked(
  year : Int,
  month : Int,
  day : Int
) -> LunarDate? {
  if !is_valid_solar_date(year, month, day) {
    return None
  }
  let days = days_from_civil(year, month, day)
  if days < days_from_civil(1900, 1, 31) ||
    days > days_from_civil(2100, 12, 31) {
    None
  } else {
    Some(solar_to_lunar(year, month, day))
  }
}

/// Convert a lunar date back to the Gregorian date.
pub fn lunar_to_solar(date : LunarDate) -> SolarDate {
  let mut offset = 0
  let mut y = 1900
  while y < date.year {
    offset = offset + year_days(y)
    y = y + 1
  }
  let leap = leap_month(date.year)
  let mut m = 1
  let mut cur_leap = false
  let mut leap_pending = leap != 0
  let mut done = false
  while !done {
    if m == date.month && cur_leap == date.is_leap_month {
      done = true
    } else {
      offset = offset +
        (if cur_leap { leap_days(date.year) } else { month_days(date.year, m) })
      if !cur_leap && leap_pending && m == leap {
        cur_leap = true
        leap_pending = false
      } else {
        cur_leap = false
        m = m + 1
      }
    }
  }
  civil_from_days(days_from_civil(1900, 1, 31) + offset + date.day - 1)
}

/// Sexagenary (干支) name of a lunar year, e.g. 2024 -> "甲辰".
pub fn ganzhi(year : Int) -> String {
  let tiangan = ["甲", "乙", "丙", "丁", "戊", "己", "庚", "辛", "壬", "癸"]
  let dizhi = ["子", "丑", "寅", "卯", "辰", "巳", "午", "未", "申", "酉", "戌", "亥"]
  let idx = (year - 4) % 60
  tiangan[idx % 10] + dizhi[idx % 12]
}

/// Zodiac animal (生肖) of a lunar year, e.g. 2024 -> "龙".
pub fn zodiac(year : Int) -> String {
  let animals = ["鼠", "牛", "虎", "兔", "龙", "蛇", "马", "羊", "猴", "鸡", "狗", "猪"]
  animals[(year - 4) % 12]
}

/// Chinese name of a lunar month, e.g. 1 -> "正月", 11 -> "冬月".
pub fn month_name(month : Int, is_leap : Bool) -> String {
  let names = [
    "正月", "二月", "三月", "四月", "五月", "六月", "七月", "八月", "九月", "十月",
    "冬月", "腊月",
  ]
  if is_leap { "闰" + names[month - 1] } else { names[month - 1] }
}

/// Chinese name of a lunar day of month, e.g. 1 -> "初一", 15 -> "十五", 20 -> "二十".
pub fn day_name(day : Int) -> String {
  let digits = ["", "一", "二", "三", "四", "五", "六", "七", "八", "九", "十"]
  if day <= 10 {
    "初" + digits[day]
  } else if day < 20 {
    "十" + digits[day - 10]
  } else if day == 20 {
    "二十"
  } else if day < 30 {
    "廿" + digits[day - 20]
  } else {
    "三十"
  }
}

/// Full Chinese rendering, e.g. "甲辰年正月初一".
pub fn format_lunar(date : LunarDate) -> String {
  ganzhi(date.year) + "年" +
  month_name(date.month, date.is_leap_month) +
  day_name(date.day)
}
