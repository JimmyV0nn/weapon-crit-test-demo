# Weapon Crit Test Demo — Unreal Engine 5 Functional Tests

A demonstration project focused on testing **non-deterministic (probability-based)**
game mechanics in Unreal Engine 5. It implements a weapon critical-hit system and a
suite of functional tests that validate probabilistic behavior.

## System Under Test

`BP_Weapon` — a weapon with a random critical-hit chance:
- `BaseDamage` (40), `CritChance` (0.2), `CritMultiplier` (2.0)
- `CalculateDamage()` — rolls a random value; on a crit, returns
  `BaseDamage * CritMultiplier`, otherwise returns `BaseDamage`

## Test Suite

Testing randomness requires different strategies than deterministic values:

| Test | Strategy | Expected |
|------|----------|----------|
| `FT_Weapon_NeverCrit` | Crit chance = 0 (extreme value removes randomness) | Damage == 40 |
| `FT_Weapon_AlwaysCrit` | Crit chance = 1 (always crits) | Damage == 80 |
| `FT_Weapon_CritRateDistribution` | Statistical: 1000 rolls at 20% chance | Crit count within tolerance of 200 |

### Testing randomness — key ideas
- **Extreme values** (0 and 1) collapse randomness into a deterministic result, so
  exact assertions can verify boundaries and the crit damage calculation.
- **Statistical assertion** runs a large sample and checks the observed crit rate
  against the expected probability within a tolerance range — never an exact value,
  since random results fluctuate. A larger sample reduces variance, allowing a
  tighter tolerance. Too tight a tolerance makes the test flaky; too loose makes it
  meaningless.

## Running the Tests

### From the command line

Runs the suite headless and exports a report to `TestReport/`. Exit code `0` means
all tests passed.

## Continuous Integration

`.github/workflows/run-tests.yml` runs the suite on push, targeting a **self-hosted
runner** (Unreal Engine must be pre-installed).

## Notes

Built as a hands-on exercise in testing probabilistic systems — covering extreme-value
techniques, statistical assertions, sample size vs. variance, and the trade-off between
tolerance width and test reliability.