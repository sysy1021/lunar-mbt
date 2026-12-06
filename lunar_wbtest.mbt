/// Test vectors are well-known calendar facts:
/// Spring Festival dates, Mid-Autumn Festival dates, and famous leap months
/// (2020 leap April, 2023 leap February, 2025 leap June).

test "base date 1900-01-31 is lunar 1900-01-01" {
  let d = solar_to_lunar(1900, 1, 31)
  assert_eq(d, { year: 1900, month: 1, day: 1, is_leap_month: false })
}

test "1949-10-01 is lunar 1949-08-10" {
  let d = solar_to_lunar(1949, 10, 1)
  assert_eq(d, { year: 1949, month: 8, day: 10, is_leap_month: false })
}

test "2000-01-01 is lunar 1999-11-25" {
  let d = solar_to_lunar(2000, 1, 1)
  assert_eq(d, { year: 1999, month: 11, day: 25, is_leap_month: false })
}

test "spring festival 2023-01-22" {
  let d = solar_to_lunar(2023, 1, 22)
  assert_eq(d, { year: 2023, month: 1, day: 1, is_leap_month: false })
}

test "spring festival 2024-02-10 and its format" {
  let d = solar_to_lunar(2024, 2, 10)
  assert_eq(d, { year: 2024, month: 1, day: 1, is_leap_month: false })
  assert_eq(format_lunar(d), "甲辰年正月初一")
}

test "mid-autumn 2024-09-17 is lunar 08-15" {
  let d = solar_to_lunar(2024, 9, 17)
  assert_eq(d, { year: 2024, month: 8, day: 15, is_leap_month: false })
}

test "spring festival 2025-01-29" {
  let d = solar_to_lunar(2025, 1, 29)
  assert_eq(d, { year: 2025, month: 1, day: 1, is_leap_month: false })
}

test "spring festival 2026-02-17" {
  let d = solar_to_lunar(2026, 2, 17)
  assert_eq(d, { year: 2026, month: 1, day: 1, is_leap_month: false })
}

test "leap months of known years" {
  assert_eq(leap_month(2020), 4)
  assert_eq(leap_month(2023), 2)
  assert_eq(leap_month(2025), 6)
  assert_eq(leap_month(2024), 0)
  assert_eq(leap_month(2026), 0)
}

test "2020-05-23 is leap 4th month day 1" {
  let d = solar_to_lunar(2020, 5, 23)
  assert_eq(d, { year: 2020, month: 4, day: 1, is_leap_month: true })
}

test "2023-03-22 is leap 2nd month day 1" {
  let d = solar_to_lunar(2023, 3, 22)
  assert_eq(d, { year: 2023, month: 2, day: 1, is_leap_month: true })
}

test "round trip solar -> lunar -> solar" {
  let cases = [
    (1900, 1, 31), (1949, 10, 1), (2000, 1, 1), (2020, 5, 23), (2023, 3, 22),
    (2024, 2, 10), (2025, 8, 25), (2033, 11, 11), (2099, 12, 31),
  ]
  for c in cases {
    let (y, m, d) = c
    let back = lunar_to_solar(solar_to_lunar(y, m, d))
    assert_eq(back, { year: y, month: m, day: d })
  }
}

test "round trip lunar -> solar -> lunar including leap month" {
  let cases = [
    { year: 2023, month: 2, day: 15, is_leap_month: true },
    { year: 2025, month: 6, day: 29, is_leap_month: true },
    { year: 2024, month: 12, day: 29, is_leap_month: false },
  ]
  for d in cases {
    let s = lunar_to_solar(d)
    assert_eq(solar_to_lunar(s.year, s.month, s.day), d)
  }
}

test "ganzhi and zodiac" {
  assert_eq(ganzhi(2024), "甲辰")
  assert_eq(ganzhi(2025), "乙巳")
  assert_eq(ganzhi(1984), "甲子")
  assert_eq(zodiac(2024), "龙")
  assert_eq(zodiac(2025), "蛇")
  assert_eq(zodiac(2026), "马")
}

test "day and month names" {
  assert_eq(day_name(1), "初一")
  assert_eq(day_name(10), "初十")
  assert_eq(day_name(15), "十五")
  assert_eq(day_name(20), "二十")
  assert_eq(day_name(21), "廿一")
  assert_eq(day_name(30), "三十")
  assert_eq(month_name(1, false), "正月")
  assert_eq(month_name(11, false), "冬月")
  assert_eq(month_name(6, true), "闰六月")
}

test "lunar festivals" {
  let y = 2024
  assert_eq(
    lunar_festival({ year: y, month: 1, day: 1, is_leap_month: false }),
    Some("春节"),
  )
  assert_eq(
    lunar_festival({ year: y, month: 1, day: 15, is_leap_month: false }),
    Some("元宵"),
  )
  assert_eq(
    lunar_festival({ year: y, month: 2, day: 2, is_leap_month: false }),
    Some("龙抬头"),
  )
  assert_eq(
    lunar_festival({ year: y, month: 3, day: 3, is_leap_month: false }),
    Some("上巳"),
  )
  assert_eq(
    lunar_festival({ year: y, month: 5, day: 5, is_leap_month: false }),
    Some("端午"),
  )
  assert_eq(
    lunar_festival({ year: y, month: 7, day: 7, is_leap_month: false }),
    Some("七夕"),
  )
  assert_eq(
    lunar_festival({ year: y, month: 7, day: 15, is_leap_month: false }),
    Some("中元"),
  )
  assert_eq(
    lunar_festival({ year: y, month: 8, day: 15, is_leap_month: false }),
    Some("中秋"),
  )
  assert_eq(
    lunar_festival({ year: y, month: 9, day: 9, is_leap_month: false }),
    Some("重阳"),
  )
  assert_eq(
    lunar_festival({ year: y, month: 12, day: 8, is_leap_month: false }),
    Some("腊八"),
  )
  assert_eq(
    lunar_festival({ year: y, month: 12, day: 23, is_leap_month: false }),
    Some("小年"),
  )
}

test "non-festival days and leap months have no festival" {
  assert_eq(
    lunar_festival({ year: 2024, month: 4, day: 18, is_leap_month: false }),
    None,
  )
  assert_eq(
    lunar_festival({ year: 2024, month: 8, day: 16, is_leap_month: false }),
    None,
  )
  // A leap month never hosts a festival, even on a festival day number.
  assert_eq(
    lunar_festival({ year: 2023, month: 2, day: 2, is_leap_month: true }),
    None,
  )
  assert_eq(
    lunar_festival({ year: 2025, month: 6, day: 5, is_leap_month: true }),
    None,
  )
}

test "festival of a converted solar date" {
  // 2024-09-17 was Mid-Autumn Festival.
  assert_eq(lunar_festival(solar_to_lunar(2024, 9, 17)), Some("中秋"))
  // 2025-01-29 was Spring Festival.
  assert_eq(lunar_festival(solar_to_lunar(2025, 1, 29)), Some("春节"))
  // 2025-05-31 was Dragon Boat Festival.
  assert_eq(lunar_festival(solar_to_lunar(2025, 5, 31)), Some("端午"))
}

test "weekday of known dates" {
  // 1970-01-01 was a Thursday.
  assert_eq(weekday(1970, 1, 1), 4)
  // 2000-01-01 was a Saturday.
  assert_eq(weekday(2000, 1, 1), 6)
  // 2024-02-10 (Spring Festival) was a Saturday.
  assert_eq(weekday(2024, 2, 10), 6)
  // 2026-02-17 (Spring Festival) is a Tuesday.
  assert_eq(weekday(2026, 2, 17), 2)
  // 1900-01-31, the conversion base date, was a Wednesday.
  assert_eq(weekday(1900, 1, 31), 3)
}

test "weekday names" {
  assert_eq(weekday_name(0), "星期日")
  assert_eq(weekday_name(1), "星期一")
  assert_eq(weekday_name(4), "星期四")
  assert_eq(weekday_name(6), "星期六")
  assert_eq(weekday_name(weekday(2026, 2, 17)), "星期二")
}

test "checked conversion inside the supported range" {
  assert_eq(
    solar_to_lunar_checked(2024, 2, 10),
    Some({ year: 2024, month: 1, day: 1, is_leap_month: false }),
  )
  // Lower edge: the base date itself is supported.
  assert_eq(
    solar_to_lunar_checked(1900, 1, 31),
    Some({ year: 1900, month: 1, day: 1, is_leap_month: false }),
  )
  // Upper edge: the last supported day still converts.
  let last = solar_to_lunar_checked(2100, 12, 31)
  assert_true(last is Some(_))
  assert_eq(
    last,
    Some({ year: 2100, month: 11, day: 30, is_leap_month: false }),
  )
}

test "checked conversion outside the supported range" {
  // One day before the base date.
  assert_eq(solar_to_lunar_checked(1900, 1, 30), None)
  assert_eq(solar_to_lunar_checked(1899, 12, 31), None)
  // One day after the last supported day.
  assert_eq(solar_to_lunar_checked(2101, 1, 1), None)
  assert_eq(solar_to_lunar_checked(2200, 6, 15), None)
}
