# Experiment tracker: MLflow

Runs are tracked in MLflow at `<tracking URI, or "the server in $MLFLOW_TRACKING_URI">`. This repository's experiment is `<experiment name>`. The registered model is `<registered model name, or "none yet">`.

## Operations

- **Log a run**: `mlflow.set_tracking_uri("<tracking URI>")` (leave it out when the address is in `$MLFLOW_TRACKING_URI`, which MLflow reads itself), `mlflow.set_experiment("<experiment name>")`, then `mlflow.start_run(run_name=<run-id>)`. Log the parameters, the metrics, `provenance-train.json` as an artifact and the model. Tag the run with `git_sha`, `split_sha256` (the `test_keys_sha256` of the split manifest) and `role`: `baseline`, `candidate`, or `diagnostic` for a run that must never be promoted, such as one trained on labels the team has ruled out.
- **Find the baseline**: `mlflow.search_runs(experiment_names=["<experiment name>"], filter_string="tags.role = 'baseline'")`, newest first.
- **Find the champion**: `MlflowClient().get_model_version_by_alias("<registered model name>", "champion")`. Its `run_id` is the run that trained it.
- **Compare runs**: compare only runs whose `split_sha256` tags match. Read the comparison from the paired evaluation in `check-eval.json`, since the tracker's metric table carries no intervals.
- **Link a run**: `<tracking URI>/#/experiments/<experiment id>/runs/<run id>`. Record it as `tracking_url` in the run's artifact.

Registering a model version and moving the `champion` alias are `needs-approval` actions.
