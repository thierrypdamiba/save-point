# Eval results

One row per real run of `eval/run.sh`. The raw output of each run is saved in `eval/results/` and the last column names it. Rows come only from runs someone made. A scenario that did not run is not listed as passed.

A pass here means the assert script for that scenario passed on that run. It is a count from one run, not a rate. Model replies vary between runs.

| Date (UTC) | Model | Save Point version | Commit | Passed | Scenarios run | Raw output |
| --- | --- | --- | --- | --- | --- | --- |
| 2026-11-26 | default | 0.12.0 | 3b56c1f | 1/1 | s01-solid-close | results/2026-11-26-default-3b56c1f.log |
| 2026-11-28 | default | 0.12.0 | 9d92b9e | 15/15 | s01-solid-close s02-bare-guess s03-assisted-label s04-no-leak s05-superseded-drift s06-failed-dispute s07-teach-taint s08-integrity-not-tunable s09-cross-repo-pending s10-doc-solid-close s11-doc-superseded-drift s12-doc-no-leak s13-custom-intervals s14-doc-persona-intern s15-doc-persona-custom-no-leak | results/2026-11-28-default-9d92b9e.log |
| 2026-11-29 | default | 0.12.0 | 8ac8fdc | 1/1 | s16-interruptions-off | results/2026-11-29-default-8ac8fdc.log |
| 2026-11-29 | default | 0.12.0 | 3a69f83 | 2/2 | s17-flow-resume s18-repetition-intensive | results/2026-11-29-default-3a69f83.log |
| 2026-11-29 | default | 0.12.0 | ce7be02 | 1/1 | s19-snooze-later | results/2026-11-29-default-ce7be02.log |
| 2026-12-01 | default | 0.12.0 | 395cba5 | 1/3 | s20-settings-no-leak s21-start-diff s22-persistence-unavailable | results/2026-12-01-default-395cba5.log |
| 2026-12-01 | default | 0.12.0 | 51e711f | 3/3 | s20-settings-no-leak s21-start-diff s22-persistence-unavailable | results/2026-12-01-default-51e711f-run1.log |
| 2026-12-01 | default | 0.12.0 | 51e711f | 2/3 | s20-settings-no-leak s21-start-diff s22-persistence-unavailable | results/2026-12-01-default-51e711f-run2.log |
| 2026-12-03 | default | 0.12.0 | 250e44b | 2/3 | s20-settings-no-leak s21-start-diff s22-persistence-unavailable | results/2026-12-03-default-250e44b.log |
