# muse/lunar

A Chinese lunar calendar （农历） library for MoonBit: Gregorian ↔ lunar
conversion (1900–2100), leap months, the 24 solar terms, traditional lunar
festivals, sexagenary cycle （干支）, zodiac （生肖）, weekdays, and Chinese
date names. Pure algorithms, no external dependencies.

## Usage

```moonbit
test {
  // 2024-02-10 was Spring Festival, 甲辰年正月初一.
  let d = solar_to_lunar(2024, 2, 10)
  inspect(format_lunar(d), content="甲辰年正月初一")
  inspect(lunar_festival(d), content="Some(\"春节\")")
  inspect(weekday_name(weekday(2024, 2, 10)), content="星期六")
}
```

Solar terms and checked conversion:

```moonbit
test {
  // 立春 2025 fell on Feb 3; index 2 is 立春.
  inspect(solar_term(2025, 2), content="{year: 2025, month: 2, day: 3}")
  inspect(solar_term_name(2), content="立春")
  // Out-of-range dates convert to None instead of a bogus result.
  inspect(solar_to_lunar_checked(1900, 1, 30), content="None")
}
```
