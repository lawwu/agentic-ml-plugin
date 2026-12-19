# Use recorded delivery times for dispatch history

For dispatch predictions, include earlier deliveries in courier history only when their scans are visible in the scoring snapshot. Filtering by delivery time alone leaks late uploads into historical predictions. We accept less history so that offline evaluation uses the information available to dispatch.

**Evidence** — The [synthetic replay](#cutoff-check) shows how the two policies differ. It assumes the snapshot includes scans recorded exactly at the cutoff.

**Revisit if** a new feed can establish that dispatch received a scan before the warehouse recorded it. Replay the affected predictions with the earlier receipt timestamps before switching.

## Cutoff check

A courier delivers a parcel at 09:00. Its scan first appears at 09:20. A prediction at 09:10 must exclude the delivery. At 09:20 it counts.

```sql
WITH scans AS (
  SELECT TIMESTAMP '2026-01-01 09:00:00' AS delivered_at,
         TIMESTAMP '2026-01-01 09:20:00' AS recorded_at
), predictions AS (
  SELECT TIMESTAMP '2026-01-01 09:10:00' AS cutoff
  UNION ALL
  SELECT TIMESTAMP '2026-01-01 09:20:00'
)
SELECT cutoff,
       delivered_at <= cutoff AS using_event_time,
       recorded_at <= cutoff AS using_recorded_time
FROM predictions CROSS JOIN scans
ORDER BY cutoff
```

The event-time rule returns true twice. The chosen rule returns false, then true.
