# lunar-mbt

A Chinese lunar calendar （农历） library written in MoonBit.

公历与农历互转、闰月、干支、生肖、中文日期名，覆盖 1900–2100 年。纯算法实现，无外部依赖。

## Features

- `solar_to_lunar` — Gregorian date → lunar date （含闰月标记）
- `lunar_to_solar` — lunar date → Gregorian date
- `leap_month` / `leap_days` / `month_days` / `year_days` — calendar facts
- `ganzhi` （干支）, `zodiac` （生肖）
- `month_name` / `day_name` / `format_lunar` — Chinese rendering, e.g. `甲辰年正月初一`

## Example

Run the demo:

```bash
moon run cmd/main
```

```
1900-1-31 -> 庚子年正月初一 (生肖鼠)
1949-10-1 -> 己丑年八月初十 (生肖牛)
2000-1-1 -> 己卯年冬月廿五 (生肖兔)
2024-2-10 -> 甲辰年正月初一 (生肖龙)
2024-9-17 -> 甲辰年八月十五 (生肖龙)
2025-1-29 -> 乙巳年正月初一 (生肖蛇)
2026-2-17 -> 丙午年正月初一 (生肖马)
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

15 test cases cover Spring Festival dates across 1900–2026, Mid-Autumn
Festival, famous leap months (2020 leap April, 2023 leap February, 2025 leap
June), and both conversion directions round-tripping.

## How it works

Each year 1900–2100 is encoded in one integer: the low nibble is the leap
month, one bit marks the leap month's length, and 12 bits give the lengths of
the regular months. Conversions count days from the base date 1900-01-31
(lunar 1900-01-01) using a civil-date day-number algorithm, then walk years
and months. The sexagenary cycle is computed from `(year - 4) mod 60`.

## License

MIT
