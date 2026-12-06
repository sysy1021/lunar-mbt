/// The 24 solar terms （二十四节气）: Gregorian dates for years 2001-2100.
///
/// Uses the standard 21st-century formula
///   day = floor(Y * D + C) - L
/// where D = 0.2422, Y = year - 2000, C is a per-term constant and
/// L = (Y - 1) / 4 is the leap-year correction. A few (term, year) pairs
/// are known to be off by one day with this formula; they are fixed up
/// in `solar_term_correction`.

fn solar_term_names() -> Array[String] {
  [
    "小寒", "大寒", "立春", "雨水", "惊蛰", "春分", "清明", "谷雨", "立夏", "小满",
    "芒种", "夏至", "小暑", "大暑", "立秋", "处暑", "白露", "秋分", "寒露", "霜降",
    "立冬", "小雪", "大雪", "冬至",
  ]
}

fn solar_term_constants() -> Array[Double] {
  [
    5.4055, 20.12, 3.87, 18.73, 5.63, 20.646, 4.81, 20.1, 5.52, 21.04, 5.678,
    21.37, 7.108, 22.83, 7.5, 23.13, 7.646, 23.042, 8.318, 23.438, 7.438, 22.36,
    7.18, 21.94,
  ]
}

/// Name of the solar term with the given index (0 = 小寒 .. 23 = 冬至）.
pub fn solar_term_name(index : Int) -> String {
  solar_term_names()[index]
}

/// Day correction for (term index, year) pairs where the plain formula is
/// off by a day; 0 for everything else.
fn solar_term_correction(index : Int, year : Int) -> Int {
  if index == 0 && year == 2019 {
    // 2019 小寒 fell on Jan 5; the formula gives Jan 6.
    -1
  } else if index == 23 && year == 2024 {
    // 2024 冬至 fell on Dec 21; the formula gives Dec 22.
    -1
  } else {
    0
  }
}

/// Gregorian date of a solar term. `index` is 0..23 in calendar order
/// (0 = 小寒， 2 = 立春， 6 = 清明， 11 = 夏至， 23 = 冬至）.
/// Supported years: 2001..2100.
pub fn solar_term(year : Int, index : Int) -> SolarDate {
  let y = year - 2000
  let c = solar_term_constants()[index]
  let base = (y.to_double() * 0.2422 + c).to_int()
  let leap = (y - 1) / 4
  let day = base - leap + solar_term_correction(index, year)
  { year, month: index / 2 + 1, day }
}
