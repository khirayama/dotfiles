# pstack model configuration. One line per role. Delete a line to fall back to the skill default.
# `inherit-parent` or `auto` as a value: the role runs on the parent chat model (omit Agent `model` and spawn `general-purpose`). Alias entries in a panel list still count toward its fan-out. An effort token after the alias keeps that reasoning level.
# defaults: 3
# budget: large (xhigh)
feature, refactoring: inherit-parent xhigh
bug-fix: inherit-parent xhigh
perf-issue: inherit-parent xhigh
hillclimb: inherit-parent xhigh
judgment and prose: inherit-parent xhigh
arena runners: inherit-parent high, inherit-parent high, inherit-parent high
arena cross-judge pool: opus high
swarm workers: inherit-parent high
interrogate reviewers: inherit-parent high, inherit-parent high, inherit-parent high
