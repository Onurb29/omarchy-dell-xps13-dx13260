# Performance baseline — 8 GB model

Recorded December 1, 2026. These are snapshots under changing interactive workloads, not a controlled benchmark or a clean-boot comparison.

## Memory and compression

| Metric | Initial terminal sample |
| --- | ---: |
| Usable RAM | 7.3 GiB |
| Used | 4.7 GiB |
| Available | 2.6 GiB |
| Swap used | 873 MiB |
| Total swap reported | 14 GiB |
| ZRAM device capacity | 7.3 GiB |
| ZRAM original pages | 854.9 MiB |
| Compressed payload | 207.6 MiB |
| ZRAM actual RAM including overhead | 247.1 MiB |

Effective ZRAM ratio: 854.9 / 247.1 ≈ 3.46:1, about 608 MiB saved relative to uncompressed storage. The total swap reported exceeded this ZRAM device's capacity; the full swap inventory was not captured. Do not assume all swap is ZRAM.

Memory PSI `some` and `full` averages for 10, 60 and 300 seconds all rounded to 0.00 in an earlier sample. Historical stall totals were nonzero; this does not establish zero pressure at all times.

## Interactive workload observations

| Metric | Sample A | Sample B |
| --- | ---: | ---: |
| Used RAM | 4.82 GiB | 4.73 GiB |
| Available RAM | 2.51 GiB | 2.60 GiB |
| Swap used | 876 MiB | 881 MiB |
| CPU utilization | 1% | 2% |
| CPU temperature | 43 °C | 44 °C |
| Root disk used / capacity | 18 / 236 GiB | 18 / 236 GiB |
| Omaroll process visible | Not established | 225 MiB RSS, 0.0% sampled CPU |

Omaroll was installed during the interval, but these are not controlled before/after samples. The apparent decrease in total RAM usage cannot be attributed to the application. The battery appeared to be charging during the recorded battery observations; no battery-runtime inference is made.

Individual process RSS in sample B: Chromium (largest visible process) 695 MiB; ChatGPT (largest visible process) 512 MiB; Quickshell 335 MiB; Omaroll 225 MiB; gazed 201 MiB; Hyprland 67 MiB; foot 25 MiB; btop 7.4 MiB. These are not aggregate application totals and can include shared memory.

## Repeatable diagnostics

```bash
free -h
swapon --show
zramctl
cat /proc/pressure/memory
ps -eo comm,rss --sort=-rss | head -20
```

Use `btop` for interactive measurements. Compare equivalent workloads, power state, observation intervals and display brightness. For application comparisons use proportional memory (PSS) when available and include child processes. Watch `vmstat 1` for paging over time.

## Decision

No evidence in these samples justified kernel tuning or service removal. Available memory and sustained pressure are more useful than an arbitrary free-RAM target. Close redundant heavyweight applications when needed; retain useful tooling.
