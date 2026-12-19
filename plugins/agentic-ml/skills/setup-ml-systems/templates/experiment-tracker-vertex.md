# Experiment tracker: Vertex AI Experiments

Runs are tracked in Vertex AI Experiments in project `<Google Cloud project>`, region `<region>`, experiment `<experiment name>`. The registered model is `<Model Registry model ID, or "none yet">`.

## Operations

- **Log a run**: `aiplatform.init(project="<Google Cloud project>", location="<region>", experiment="<experiment name>")`, then `aiplatform.start_run(<run-id>)`. Run names take lowercase letters, digits and hyphens. Log the parameters with `aiplatform.log_params`, including `git_sha`, `split_sha256` (the `test_keys_sha256` of the split manifest) and `role`: `baseline`, `candidate`, or `diagnostic` for a run that must never be promoted, such as one trained on labels the team has ruled out. Log the metrics with `aiplatform.log_metrics`, then `aiplatform.end_run()`.
- **Find the baseline**: `aiplatform.get_experiment_df("<experiment name>")`, keeping the rows where `param.role` is `baseline`, newest first.
- **Find the champion**: `aiplatform.Model("<Model Registry model ID>@champion")`, the version that carries the `champion` alias.
- **Compare runs**: compare only runs whose `param.split_sha256` values match. Read the comparison from the paired evaluation in `check-eval.json`, since the experiment table carries no intervals.
- **Link a run**: the run's page in the Google Cloud console, under Vertex AI, Experiments, `<experiment name>`. Record its address as `tracking_url` in the run's artifact.

Uploading a model version and moving the `champion` alias are `needs-approval` actions.
