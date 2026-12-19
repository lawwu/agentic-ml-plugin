# Experiment tracker: run folders

Each run keeps its own record in `runs/<run-id>/`, the `--out-dir` the skills write to. `runs/champion.md` names the run in use.

## Operations

- **Log a run**: pass `--out-dir runs/<run-id>` to every skill in the run. The record is the skill artifacts there: `train-model.json`, `train-metrics.json`, `provenance-train.json`, `eval-metrics-val.json` and `evidence.md`.
- **Find the baseline**: `build-baseline.json` in the run's own folder. The best baseline is the entry with `is_best`.
- **Find the champion**: `runs/champion.md` gives the run ID, the date it was promoted and who signed it off.
- **Compare runs**: compare only runs whose `splits/split-manifest.json` files carry the same `test_keys_sha256`. Read the comparison from the paired evaluation in `check-eval.json`.
- **Link a run**: the path `runs/<run-id>/`, with the git commit that holds it.

Changing `runs/champion.md` is a promotion, which needs the user's sign-off.
