# lunar-mbt

A Chinese lunar calendar （农历） library written in MoonBit.

公历与农历互转、闰月、干支、生肖、中文日期名，覆盖 1900–2100 年。纯算法实现，无外部依赖。

## Features

- `solar_to_lunar` — Gregorian date → lunar date （含闰月标记）
- `lunar_to_solar` — lunar date → Gregorian date
- `solar_to_lunar_checked` — range-checked conversion returning `None`
  outside 1900-01-31..2100-12-31
- `leap_month` / `leap_days` / `month_days` / `year_days` — calendar facts
- `ganzhi` （干支）, `zodiac` （生肖）
- `month_name` / `day_name` / `format_lunar` — Chinese rendering, e.g. `甲辰年正月初一`
- `solar_term` / `solar_term_name` — the 24 solar terms （二十四节气） for
  2001–2100, computed with the standard `[Y*D+C]-L` formula plus documented
  one-day exception corrections
- `lunar_festival` — traditional festivals （春节、元宵、端午、中秋、重阳……)
  for a lunar date; leap months never host a festival
- `weekday` / `weekday_name` — day of the week for Gregorian dates

## Example

Run the demo:

```bash
moon run cmd/main
```

```
1900-1-31 (星期三) -> 庚子年正月初一 (生肖鼠) · 春节
1949-10-1 (星期六) -> 己丑年八月初十 (生肖牛)
2000-1-1 (星期六) -> 己卯年冬月廿五 (生肖兔)
2024-2-10 (星期六) -> 甲辰年正月初一 (生肖龙) · 春节
2024-9-17 (星期二) -> 甲辰年八月十五 (生肖龙) · 中秋
2025-1-29 (星期三) -> 乙巳年正月初一 (生肖蛇) · 春节
2026-2-17 (星期二) -> 丙午年正月初一 (生肖马) · 春节
2025 立春 -> 2025-2-3
2025 清明 -> 2025-4-4
2025 夏至 -> 2025-6-21
2025 冬至 -> 2025-12-21
2025年闰六月初一 -> 2025-7-25
```

Use it in code:

```moonbit
let d = @lunar.solar_to_lunar(2024, 2, 10)
@lunar.format_lunar(d) // "甲辰年正月初一"
```

## Tests

```bash
moon test
```

27 test cases cover Spring Festival dates across 1900–2026, Mid-Autumn
Festival, famous leap months (2020 leap April, 2023 leap February, 2025 leap
June), both conversion directions round-tripping, all 24 solar terms of 2025
against the almanac, every traditional festival, known weekdays, and the
edges of the supported range. CI (GitHub Actions) runs `moon check` and
`moon test` on every push and pull request to `main`.

## How it works

Each year 1900–2100 is encoded in one integer: the low nibble is the leap
month, one bit marks the leap month's length, and 12 bits give the lengths of
the regular months. Conversions count days from the base date 1900-01-31
(lunar 1900-01-01) using a civil-date day-number algorithm, then walk years
and months. The sexagenary cycle is computed from `(year - 4) mod 60`.

## License

MIT
