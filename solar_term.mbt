/// The 24 solar terms （二十四节气）: Gregorian dates, computed from the
/// Sun's apparent ecliptic longitude.
///
/// A solar term is the moment the Sun's apparent longitude reaches a
/// specific multiple of 15 degrees （小寒 = 285°, then +15° per term).
/// The longitude is evaluated with the standard low-precision solar
/// algorithm (error about 0.01°, roughly 15 minutes of time) and the
/// crossing instant is found by iteration; the result is the
/// Beijing-time (UTC+8) calendar date of the crossing.
///
/// This replaces the previous [Y*D+C]-L mean formula. That formula put
/// the leap-year correction entirely on the far side of February, so in
/// leap years every term from 惊蛰 to 大雪 came out one day late (e.g.
/// 清明 2024: formula Apr 5, almanac Apr 4), and it still wobbled by a
/// day in isolated years (e.g. 雨水 2026: formula Feb 19, almanac
/// Feb 18). The longitude method has no such systematic error; the full
/// 2024, 2025 and 2026 term tables are regression-tested against the
/// Hong Kong Observatory calendars.

fn solar_term_names() -> Array[String] {
  [
    "小寒", "大寒", "立春", "雨水", "惊蛰", "春分", "清明", "谷雨", "立夏", "小满",
    "芒种", "夏至", "小暑", "大暑", "立秋", "处暑", "白露", "秋分", "寒露", "霜降",
    "立冬", "小雪", "大雪", "冬至",
  ]
}

/// Name of the solar term with the given index (0 = 小寒 .. 23 = 冬至）.
pub fn solar_term_name(index : Int) -> String {
  solar_term_names()[index]
}

fn sind(deg : Double) -> Double {
  @math.sin(deg * 3.141592653589793 / 180.0)
}

/// Reduce an angle to [0, 360).
fn norm360(x : Double) -> Double {
  x - (x / 360.0).floor() * 360.0
}

/// Reduce an angle to [-180, 180).
fn norm180(x : Double) -> Double {
  let v = norm360(x)
  if v >= 180.0 { v - 360.0 } else { v }
}

/// The Sun's apparent ecliptic longitude in degrees, by the standard
/// low-precision algorithm from the Astronomical Almanac (as used in
/// NOAA's solar calculations; error about 0.01 degrees).
/// `jd` is the Julian day.
fn sun_longitude(jd : Double) -> Double {
  let t = (jd - 2451545.0) / 36525.0 // Julian centuries since J2000.0
  let l0 = norm360(280.46646 + t * (36000.76983 + 0.0003032 * t)) // mean longitude
  let m = norm360(357.52911 + t * (35999.05029 - 0.0001537 * t)) // mean anomaly
  // Equation of center.
  let c = (1.914602 - t * (0.004817 + 0.000014 * t)) * sind(m) +
    (0.019993 - 0.000101 * t) * sind(2.0 * m) +
    0.000289 * sind(3.0 * m)
  // Apparent longitude: correct for nutation and aberration.
  let omega = 125.04 - 1934.136 * t
  norm360(l0 + c - 0.00569 - 0.00478 * sind(omega))
}

/// Gregorian date of a solar term. `index` is 0..23 in calendar order
/// (0 = 小寒， 2 = 立春， 6 = 清明， 11 = 夏至， 23 = 冬至）.
/// Supported years: 1900..2100.
pub fn solar_term(year : Int, index : Int) -> SolarDate {
  let target = norm360(285.0 + 15.0 * index.to_double())
  // Initial guess: noon Beijing time on the 15th of the term's nominal
  // month (every term falls between the 4th and the 23rd, so this is
  // never more than about 11 days off). 2440587.5 is the Julian day of
  // 1970-01-01 00:00 UTC; +4/24h lands on 12:00 CST.
  let month = index / 2 + 1
  let mut jd =
    days_from_civil(year, month, 15).to_double() + 2440587.5 + 4.0 / 24.0
  // Newton-style iteration: the Sun moves about 0.9856 degrees per day.
  for _ in 0..<6 {
    let diff = norm180(target - sun_longitude(jd))
    jd = jd + diff / 0.9856
  }
  // Calendar date in Beijing time: shift by +8h, then take the Julian
  // day number (2440588 is the JDN of 1970-01-01).
  let beijing_jdn = (jd + 8.0 / 24.0 + 0.5).floor()
  civil_from_days(beijing_jdn.to_int() - 2440588)
}
