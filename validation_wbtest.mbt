/// Regression tests: `solar_to_lunar_checked` must reject Gregorian dates
/// that do not exist instead of silently rolling them into the next month
/// (days_from_civil normalizes 2026-02-30 to 2026-03-02).

test "checked rejects nonexistent days" {
  assert_eq(solar_to_lunar_checked(2026, 2, 30), None)
  assert_eq(solar_to_lunar_checked(2026, 2, 29), None) // 2026 is not a leap year
  assert_eq(solar_to_lunar_checked(2026, 4, 31), None) // April has 30 days
  assert_eq(solar_to_lunar_checked(2026, 1, 32), None)
  assert_eq(solar_to_lunar_checked(2100, 2, 29), None) // 2100: century non-leap
}

test "checked rejects out-of-range months and days" {
  assert_eq(solar_to_lunar_checked(2026, 13, 1), None)
  assert_eq(solar_to_lunar_checked(2026, 0, 10), None)
  assert_eq(solar_to_lunar_checked(2026, 1, 0), None)
}

test "checked accepts real leap days" {
  // 2024-02-29 exists and is lunar 2024-01-20.
  assert_eq(
    solar_to_lunar_checked(2024, 2, 29),
    Some({ year: 2024, month: 1, day: 20, is_leap_month: false }),
  )
  // 2000-02-29 exists (400-year leap) and is lunar 2000-01-25.
  assert_eq(
    solar_to_lunar_checked(2000, 2, 29),
    Some({ year: 2000, month: 1, day: 25, is_leap_month: false }),
  )
}

test "is_valid_solar_date basics" {
  assert_eq(is_valid_solar_date(2026, 2, 28), true)
  assert_eq(is_valid_solar_date(2026, 2, 30), false)
  assert_eq(is_valid_solar_date(2024, 2, 29), true)
  assert_eq(is_valid_solar_date(2023, 2, 29), false)
  assert_eq(is_valid_solar_date(2026, 12, 31), true)
  assert_eq(is_valid_solar_date(2026, 12, 32), false)
}
