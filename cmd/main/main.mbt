/// Demo: convert a few well-known Gregorian dates to lunar dates (with
/// weekday and festival), list some 2025 solar terms, and convert one
/// lunar date back to Gregorian.
fn main {
  let cases = [
    (1900, 1, 31), (1949, 10, 1), (2000, 1, 1), (2024, 2, 10), (2024, 9, 17),
    (2025, 1, 29), (2026, 2, 17),
  ]
  for c in cases {
    let (y, m, d) = c
    let lunar = @lunar.solar_to_lunar(y, m, d)
    let fest = match @lunar.lunar_festival(lunar) {
      Some(name) => " · " + name
      None => ""
    }
    let wd = @lunar.weekday_name(@lunar.weekday(y, m, d))
    println(
      "\{y}-\{m}-\{d} (\{wd}) -> \{@lunar.format_lunar(lunar)} (生肖\{@lunar.zodiac(lunar.year)})\{fest}",
    )
  }
  for idx in [2, 6, 11, 23] {
    let t = @lunar.solar_term(2025, idx)
    println("2025 \{@lunar.solar_term_name(idx)} -> \{t.year}-\{t.month}-\{t.day}")
  }
  let back = @lunar.lunar_to_solar(
    { year: 2025, month: 6, day: 1, is_leap_month: true },
  )
  println("2025年闰六月初一 -> \{back.year}-\{back.month}-\{back.day}")
}
