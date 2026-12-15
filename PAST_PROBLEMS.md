# Past problems — Kickstart 2021, Code Jam 2021, Hash Code 2022

Census of every official problem in the competitions covered by this repo,
plus the official statements and data vendored into the repo.

## Source of truth

- Official archive: [`google/coding-competitions-archive`](https://github.com/google/coding-competitions-archive) @ `87385db7dbd81b281225412b8ad496334536d016` (2023-07-12, archived, Apache-2.0).
- `codingcompetitions.withgoogle.com` no longer serves these pages (404); the GitHub archive is the surviving official mirror.
- This repo's GitHub mirror (`vincenzopalazzo/G-challenges`) is stale — the README notes migration to Codeberg (`https://codeberg.org/vincenzopalazzo/G-challenges`).
- `problem.yaml` in each vendored problem dir is authoritative for official `name` / `source` / `type`.

## Vendored archive (`past-problems/coding-competitions-archive/`)

Subset of the upstream archive preserving upstream layout, including **full official data** (`data/sample` + `data/secret` with `.in`/`.ans` and `testdata.yaml`), statements, and analyses:

- `LICENSE`, `README.md` (upstream, Apache-2.0 permits this redistribution)
- `kickstart/2021/` — Rounds A–H (32 problems)
- `codejam/2021/` — Qualification, R1A/R1B/R1C, R2, R3, World Finals (27 problems)
- `hashcode/hashcode_2022_qualification_round/` + `.pdf` — inputs a–f + statement
- `hashcode/hashcode_2022_final_round/` + `.pdf` — inputs a–f + statement

Verified after copy: 59/59 problem dirs, every `statement.pdf` present (59/59), 1,221 files, ~1.6 GB. Root `.gitignore` is `**/*.zip` only — no vendored file is ignored (there are no `.zip` files in the subset).

## Summary

| Competition | Official problems | ✅ solved/coded | ❌ missing |
|---|---|---|---|
| Kick Start 2021 | 32 | 1 | 31 |
| Google Code Jam 2021 | 27 | 0 | 27 |
| Hash Code 2022 (Qual + Practice + World Finals) | 3 | 2 | 1 |
| **Total** | **62** | **3** | **59** |

**3 coded of 62.** Only “L Shaped Plots” is fully verified against official `.ans` files. The two Hash Code solvers run end-to-end but their scores cannot be checked locally (no official checker / `.ans` — Hash Code is judged, not diffed).

> Note: `main` carries the original broken L Shaped Plots; the prefix-sum fix lives on local branch `issue-1-5-8-open-issues` (`b3c2677`), not pushed. On this report branch `main` is the baseline — treat that row as “solved once the issue branch lands”.

## Kick Start 2021 — 32 problems

| # | Problem | Source (official) | Type | Status | Solution / notes | Archive path |
|---|---|---|---|---|---|---|
| 1 | Checksum | Kick Start 2021 - Round A | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_a/checksum/` |
| 2 | K-Goodness String | Kick Start 2021 - Round A | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_a/k-goodness_string/` |
| 3 | L Shaped Plots | Kick Start 2021 - Round A | scoring | ✅ solved (verified) | `Gkikstart/go/2021/l_shaped_plots.go` — 2D prefix sums; sample + all secret `.ans` files pass (202 cases) | `past-problems/coding-competitions-archive/kickstart/2021/round_a/l_shaped_plots/` |
| 4 | Rabbit House | Kick Start 2021 - Round A | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_a/rabbit_house/` |
| 5 | Consecutive Primes | Kick Start 2021 - Round B | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_b/consecutive_primes/` |
| 6 | Increasing Substring | Kick Start 2021 - Round B | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_b/increasing_substring/` |
| 7 | Longest Progression | Kick Start 2021 - Round B | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_b/longest_progression/` |
| 8 | Truck Delivery | Kick Start 2021 - Round B | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_b/truck_delivery/` |
| 9 | Alien Generator | Kick Start 2021 - Round C | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_c/alien_generator/` |
| 10 | Binary Operator | Kick Start 2021 - Round C | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_c/binary_operator/` |
| 11 | Rock Paper Scissors | Kick Start 2021 - Round C | scoring (custom validator) | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_c/rock_paper_scissors/` |
| 12 | Smaller Strings | Kick Start 2021 - Round C | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_c/smaller_strings/` |
| 13 | Arithmetic Square | Kick Start 2021 - Round D | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_d/arithmetic_square/` |
| 14 | Cutting Intervals | Kick Start 2021 - Round D | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_d/cutting_intervals/` |
| 15 | Final Exam | Kick Start 2021 - Round D | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_d/final_exam/` |
| 16 | Primes and Queries | Kick Start 2021 - Round D | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_d/primes_and_queries/` |
| 17 | Birthday Cake | Kick Start 2021 - Round E | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_e/birthday_cake/` |
| 18 | Increasing Sequence Card Game | Kick Start 2021 - Round E | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_e/increasing_sequence_card_game/` |
| 19 | Palindromic Crossword | Kick Start 2021 - Round E | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_e/palindromic_crossword/` |
| 20 | Shuffled Anagrams | Kick Start 2021 - Round E | scoring (custom validator) | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_e/shuffled_anagrams/` |
| 21 | Festival | Kick Start 2021 - Round F | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_f/festival/` |
| 22 | Graph Travel | Kick Start 2021 - Round F | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_f/graph_travel/` |
| 23 | Star Trappers | Kick Start 2021 - Round F | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_f/star_trappers/` |
| 24 | Trash Bins | Kick Start 2021 - Round F | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_f/trash_bins/` |
| 25 | Banana Bunches | Kick Start 2021 - Round G | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_g/banana_bunches/` |
| 26 | Dogs and Cats | Kick Start 2021 - Round G | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_g/dogs_and_cats/` |
| 27 | Simple Polygon | Kick Start 2021 - Round G | scoring (custom validator) | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_g/simple_polygon/` |
| 28 | Staying Hydrated | Kick Start 2021 - Round G | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_g/staying_hydrated/` |
| 29 | Dependent Events | Kick Start 2021 - Round H | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_h/dependent_events/` |
| 30 | Painter | Kick Start 2021 - Round H | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_h/painter/` |
| 31 | Silly Substitutions | Kick Start 2021 - Round H | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_h/silly_substitutions/` |
| 32 | Transform the String | Kick Start 2021 - Round H | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/kickstart/2021/round_h/transform_the_string/` |

## Google Code Jam 2021 — 27 problems

| # | Problem | Source (official) | Type | Status | Solution / notes | Archive path |
|---|---|---|---|---|---|---|
| 1 | Cheating Detection | Code Jam 2021 - Qualification Round | scoring (custom validator) | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/qualification_round/cheating_detection/` |
| 2 | Median Sort | Code Jam 2021 - Qualification Round | interactive (no `data/` upstream) | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/qualification_round/median_sort/` |
| 3 | Moons and Umbrellas | Code Jam 2021 - Qualification Round | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/qualification_round/moons_and_umbrellas/` |
| 4 | Reversort | Code Jam 2021 - Qualification Round | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/qualification_round/reversort/` |
| 5 | Reversort Engineering | Code Jam 2021 - Qualification Round | scoring (custom validator) | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/qualification_round/reversort_engineering/` |
| 6 | Append Sort | Code Jam 2021 - Round 1A | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_1a/append_sort/` |
| 7 | Hacked Exam | Code Jam 2021 - Round 1A | scoring (custom validator) | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_1a/hacked_exam/` |
| 8 | Prime Time | Code Jam 2021 - Round 1A | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_1a/prime_time/` |
| 9 | Broken Clock | Code Jam 2021 - Round 1B | scoring (custom validator) | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_1b/broken_clock/` |
| 10 | Digit Blocks | Code Jam 2021 - Round 1B | interactive (no `data/` upstream) | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_1b/digit_blocks/` |
| 11 | Subtransmutation | Code Jam 2021 - Round 1B | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_1b/subtransmutation/` |
| 12 | Closest Pick | Code Jam 2021 - Round 1C | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_1c/closest_pick/` |
| 13 | Double or NOTing | Code Jam 2021 - Round 1C | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_1c/double_or_noting/` |
| 14 | Roaring Years | Code Jam 2021 - Round 1C | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_1c/roaring_years/` |
| 15 | Hidden Pancakes | Code Jam 2021 - Round 2 | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_2/hidden_pancakes/` |
| 16 | Matrygons | Code Jam 2021 - Round 2 | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_2/matrygons/` |
| 17 | Minimum Sort | Code Jam 2021 - Round 2 | interactive (no `data/` upstream) | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_2/minimum_sort/` |
| 18 | Retiling | Code Jam 2021 - Round 2 | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_2/retiling/` |
| 19 | Binary Search Game | Code Jam 2021 - Round 3 | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_3/binary_search_game/` |
| 20 | Build-A-Pair | Code Jam 2021 - Round 3 | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_3/build-a-pair/` |
| 21 | Fence Design | Code Jam 2021 - Round 3 | scoring (custom validator) | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_3/fence_design/` |
| 22 | Square Free | Code Jam 2021 - Round 3 | scoring (custom validator) | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/round_3/square_free/` |
| 23 | Cutting Cake | Code Jam 2021 - World Finals | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/world_finals/cutting_cake/` |
| 24 | Divisible Divisions | Code Jam 2021 - World Finals | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/world_finals/divisible_divisions/` |
| 25 | Infinitree | Code Jam 2021 - World Finals | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/world_finals/infinitree/` |
| 26 | Ropes | Code Jam 2021 - World Finals | interactive (no `data/` upstream) | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/world_finals/ropes/` |
| 27 | Slide Circuits | Code Jam 2021 - World Finals | scoring | ❌ missing | — | `past-problems/coding-competitions-archive/codejam/2021/world_finals/slide_circuits/` |

## Hash Code 2022 — 3 problems

| # | Problem | Source (official) | Type | Status | Solution / notes |
|---|---|---|---|---|---|
| 1 | Mentorship and Teamwork | Hash Code 2022 Qualification Round | scoring (judged) | ✅ coded (runs end-to-end) | `GHashCode/2022/lib/2022/solution.dart` (`SolutionProject`); inputs in `GHashCode/2022/inputs/2022/` and `past-problems/coding-competitions-archive/hashcode/hashcode_2022_qualification_round/`; statement PDF in archive. No official checker / `.ans` locally — score unverifiable here. |
| 2 | One Pizza | Hash Code 2022 Practice Round | scoring (judged) | ✅ coded (runs end-to-end) | `GHashCode/2022/lib/practice_ex/pizzeria_sol.dart` (`OnePizza`, tf-idf ranking); inputs in `GHashCode/2022/inputs/one_pizza/`. Practice round is website-only, **not in the Google archive** — the one genuine download gap; statement not vendored. No official checker locally — score unverifiable here. |
| 3 | Santa Tracker | Hash Code 2022 World Finals | scoring (judged) | ❌ missing | Statement PDF + inputs in `past-problems/coding-competitions-archive/hashcode/hashcode_2022_final_round/` (+ `hashcode_2022_final_round.pdf`). No solution in this repo. |

Hash Code 2022 had three rounds: Practice (“One Pizza”), Qualification (“Mentorship and Teamwork”), and World Finals (“Santa Tracker”). The upstream archive mirrors Qualification and World Finals inputs + statement PDFs only (no per-problem `statement.pdf`, no `.ans` — judged). The Practice Round was website-only and is **not** in the archive, so its statement could not be downloaded from the official mirror; its local inputs are in `GHashCode/2022/inputs/one_pizza/`.

## Out-of-scope code in this repo (not part of the census)

- `Gkikstart/dart/lib/practice/` — Kick Start 2022 Coding Practice (`centauri` → Centauri Prime, `citation` → H-index, `sample` → Sample Problem).
- `GHashCode/2022/lib/practice_mia/` + `inputs/cache_server/` — Hash Code 2017 Qualification “Streaming videos”.
- `GCodeJam/2021/` — Rust scaffold (`begin` + `codejamd`) only; 0 of the 27 official Code Jam 2021 problems are solved.

## Gaps & caveats

- **One Pizza statement**: website-only, absent from the official archive — the one genuine download gap.
- **Hash Code scoring unverifiable locally**: no official checker / `.ans` files anywhere; the two Hash Code solvers produce structurally valid output but cannot be scored here.
- **Interactive problems** (Median Sort, Digit Blocks, Minimum Sort, Ropes): statement-only upstream — no `data/` by design (custom interactive judge).
- Everything else above is complete: 59/59 problem dirs with `statement.pdf`, `analysis.pdf`, `problem_statement/`, full `data/sample` + `data/secret`.
