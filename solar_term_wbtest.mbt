/// Solar-term test vectors are known almanac facts.

test "lichun 2024/2025/2026" {
  assert_eq(solar_term(2024, 2), { year: 2024, month: 2, day: 4 })
  assert_eq(solar_term(2025, 2), { year: 2025, month: 2, day: 3 })
  assert_eq(solar_term(2026, 2), { year: 2026, month: 2, day: 4 })
}

test "qingming 2025/2026" {
  assert_eq(solar_term(2025, 6), { year: 2025, month: 4, day: 4 })
  assert_eq(solar_term(2026, 6), { year: 2026, month: 4, day: 5 })
}

test "xiazhi 2025 and dongzhi 2024/2025" {
  assert_eq(solar_term(2025, 11), { year: 2025, month: 6, day: 21 })
  assert_eq(solar_term(2024, 23), { year: 2024, month: 12, day: 21 })
  assert_eq(solar_term(2025, 23), { year: 2025, month: 12, day: 21 })
}

test "solar term names" {
  assert_eq(solar_term_name(0), "小寒")
  assert_eq(solar_term_name(2), "立春")
  assert_eq(solar_term_name(6), "清明")
  assert_eq(solar_term_name(11), "夏至")
  assert_eq(solar_term_name(23), "冬至")
}

test "all 24 solar terms of 2025 match the almanac" {
  let expected = [
    5, 20, 3, 18, 5, 20, 4, 20, 5, 21, 5, 21, 7, 22, 7, 23, 7, 23, 8, 23, 7, 22,
    7, 21,
  ]
  for i in 0..<24 {
    let d = solar_term(2025, i)
    assert_eq(d.year, 2025)
    assert_eq(d.month, i / 2 + 1)
    assert_eq(d.day, expected[i])
  }
}

/// Regression: expected days are the Hong Kong Observatory's published
/// solar-term dates for 2024 (a leap year). The old mean formula put every
/// term from 惊蛰 to 大雪 one day late in leap years, including 清明
/// (formula: Apr 5; almanac: Apr 4).
test "all 24 solar terms of 2024 match HKO" {
  let expected = [
    6, 20, 4, 19, 5, 20, 4, 19, 5, 20, 5, 21, 6, 22, 7, 22, 7, 22, 8, 23, 7, 22,
    6, 21,
  ]
  for i in 0..<24 {
    let d = solar_term(2024, i)
    assert_eq(d.year, 2024)
    assert_eq(d.month, i / 2 + 1)
    assert_eq(d.day, expected[i])
  }
}

/// Regression: expected days are the Hong Kong Observatory's published
/// solar-term dates for 2026. The old mean formula gave 雨水 as Feb 19;
/// the almanac date is Feb 18.
test "all 24 solar terms of 2026 match HKO" {
  let expected = [
    5, 20, 4, 18, 5, 20, 5, 20, 5, 21, 5, 21, 7, 23, 7, 23, 7, 23, 8, 23, 7, 22,
    7, 22,
  ]
  for i in 0..<24 {
    let d = solar_term(2026, i)
    assert_eq(d.year, 2026)
    assert_eq(d.month, i / 2 + 1)
    assert_eq(d.day, expected[i])
  }
}
