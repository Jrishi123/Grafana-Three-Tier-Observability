# Validation Notes

## Final rehearsal — 2026-11-27 (IST)

Final alert configuration:
- Evaluation interval: 20 seconds
- API availability pending period: 20 seconds
- HTTP 5xx pending period: 40 seconds
- p95 latency pending period: 30 seconds
- p95 latency threshold: 500ms
- HTTP 5xx threshold: 5%

### API availability fault injection

- Injection start: 23:11:36
- Alert pending: 23:11:50
- Alert firing: 23:12:10
- Detection time: 34 seconds
- Alert returned to Normal: 23:14:10

### HTTP 5xx fault injection

- Injection start: 23:23:16
- Alert pending: 23:23:33
- Alert firing: 23:24:13
- Detection time: 57 seconds
- Alert returned to Normal: 23:24:33

### p95 latency fault injection

- Injection start: 23:27:21
- Alert pending: 23:27:36
- Alert firing: 23:28:16
- Latency fault disabled: 23:30:01
- Alert returned to Normal: 23:31:16
- Detection time: 55 seconds
- Recovery time: 75 seconds

### Normal-load validation

- Start: 22:37:52
- End: 22:43:02
- Duration: 5 minutes 10 seconds
- Grafana showed all three alert rules Normal after validation.

## Results

| Validation | Measured result | Target | Status |
|---|---:|---:|---|
| API outage detection | 34 seconds | 120 seconds | PASS |
| HTTP 5xx detection | 57 seconds | 120 seconds | PASS |
| p95 latency detection | 55 seconds | 120 seconds | PASS |
| p95 latency recovery | 75 seconds | 120 seconds | PASS |
| Normal-load observation | 5m 10s | 5 minutes | PASS |

All three alert rules were subsequently observed in the Normal state.

## Earlier p95 configuration comparison

An earlier configuration using a 5-minute query window and 60-second pending period took 293 seconds from latency fault removal to Normal.

The final configuration uses a 1-minute query window and 30-second pending period. The final rehearsal measured 55-second detection and 75-second recovery.

## Evidence and scope

Results are based on terminal timestamps, API responses, Docker Compose status, and Grafana alert history/screenshots recorded during the local synthetic lab rehearsal.

The API outage recovery timestamp records when Grafana returned to Normal; the exact API restart timestamp was not separately captured, so API recovery duration is not claimed.

All timings are specific to this local synthetic environment and should not be interpreted as production service-level guarantees.
