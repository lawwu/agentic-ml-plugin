# Experiment tracker: Weights & Biases

Runs are tracked in Weights & Biases under `<entity>/<project>`. The champion model is the artifact `<registry path of the model, or "none yet">`.

## Operations

- **Log a run**: `wandb.init(entity="<entity>", project="<project>", name=<run-id>, config=<parameters>, tags=[<role>])`, where the role is `baseline`, `candidate`, or `diagnostic` for a run that must never be promoted, such as one trained on labels the team has ruled out. Put `git_sha` and `split_sha256` (the `test_keys_sha256` of the split manifest) in `config`. Log the metrics, then `provenance-train.json` and the model as artifacts.
- **Find the baseline**: `wandb.Api().runs("<entity>/<project>", filters={"tags": {"$in": ["baseline"]}})`, newest first.
- **Find the champion**: the artifact version that carries the `champion` alias at the registry path above. `artifact.logged_by()` is the run that trained it.
- **Compare runs**: compare only runs whose `split_sha256` values match. Read the comparison from the paired evaluation in `check-eval.json`, since the run table carries no intervals.
- **Link a run**: `run.url`. Record it as `tracking_url` in the run's artifact.

Linking an artifact to the registry and moving the `champion` alias are `needs-approval` actions.
