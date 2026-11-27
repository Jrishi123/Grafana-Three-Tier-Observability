# Validation notes

## Measured p95 latency rehearsal (final settings)

The user-recorded rehearsal evidence supplied in the working conversation:
- Injection start: 2026-11-27 01:56:05 IST
- Pending: 01:56:26 IST
- Firing: 01:57:06 IST
- Latency disabled: 01:57:20 IST
- Normal: 01:58:26 IST
- Injection-to-Firing: 61 seconds
- Latency-OFF-to-Normal: 66 seconds

These timings met the 120-second latency detection/recovery targets in that rehearsal.

## Earlier p95 configuration comparison

An earlier 5-minute query / 60-second pending configuration took 293 seconds from latency OFF to Normal. The final configuration was changed to a 1-minute query / 30-second pending period and re-tested.

## Remaining verification

At the latest point in the working session, the normal-load observation was recorded from 02:00:50 to 02:05:13 IST (4 minutes 23 seconds), which is 37 seconds short of five minutes. Repeat a full five-minute normal-load observation with all three rules remaining Normal.

The API availability and HTTP 5xx detection limits must also be independently rehearsed using the final configuration and exact injection-start timestamps. Do not claim those final-setting timing targets have passed until the new rehearsals are recorded.

The full uninterrupted recording workflow duration must also be measured against the requested 15:00–50:59 window.
