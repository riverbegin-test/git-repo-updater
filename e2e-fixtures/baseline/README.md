# E2E fixture baseline

本目录是测试工具维护的长期基线文件（不属于业务代码）。`../.state.json` 记录最近一次 run 的场景、
文件清单与 risk profile；每次 run 只更新少数 baseline 文件，并清空上一轮 run 目录。

## Current window

- previous_run: `20261216t034022z-directory-restructure-f1ae9f03`
- previous_scenario: `directory-restructure`
- run_id: `20261216t034414z-docs-and-config-4f2a4759`
- scenario: `docs-and-config`
- seed_tag: `68380073`
- profile: `safe`
- theme: `solar`
- batch: `golf`
- variant: `format coverage sweep`

## What this run verifies

- moved files keep their original content
- the commit message carries this run id
- approval merges the run directory into STAGING

## Rules

- 所有改动都在 `e2e-fixtures/` 内，绝不触碰业务文件。
- 每次 run 生成一个新的 `runs/<run-id>/`，上一轮 run 目录里的文件会被移动到新目录或删除。
- baseline 文件跨 run 保留，只做有内容意义的小步修改（不是只改时间戳）。

## Run log

| run | scenario | profile | variant |
| --- | --- | --- | --- |
| `20261216t034022z-directory-restructure-f1ae9f03` | `directory-restructure` | previous | - |
| `20261216t034414z-docs-and-config-4f2a4759` | `docs-and-config` | `safe` | format coverage sweep |
