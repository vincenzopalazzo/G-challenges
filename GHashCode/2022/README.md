# hashd — Hash Code 2022 runner

Command-line daemon that runs the Hash Code 2022 solutions in `lib/`.

## Problems

| `--problem` | Solution | Round |
|---|---|---|
| `one_pizza` | `lib/practice_ex/pizzeria_sol.dart` (`OnePizza`) | Practice Round — "One Pizza" |
| `2022` | `lib/2022/solution.dart` (`SolutionProject`) | Qualification Round — "Mentorship and Teamwork" |
| `practice_mia` | `lib/practice_mia/solution.dart` (`PracticeMia`) | Mia exercise (Hash Code 2017 Qualification — "Streaming videos") |

Input files live in `inputs/<problem>/`, outputs are written to
`output/<problem>/`.

## Usage

### Single file

```sh
dart pub get
dart run bin/hashd.dart --problem one_pizza \
  --input inputs/one_pizza/a_an_example.in.txt \
  --output output/one_pizza/a_an_example.out.txt -s
# or, after `make build`:
./hashd --problem one_pizza --input <path> --output <path> -s
```

### Directory mode (issue #1)

Solve every `*.in` / `*.in.txt` file in an input directory and write the
matching `*.out` / `*.out.txt` files to the output directory. Files are
processed one at a time (fresh solution state per file); a failure in one
file is reported and does not hang the batch.

```sh
./hashd --problem one_pizza \
  --input_path inputs/one_pizza \
  --output_path output/one_pizza -s
```

Via make (variables: `PROBLEM`, `FAST=off|on`):

```sh
make compete_pizza PROBLEM=one_pizza   # practice round, all 5 inputs
make compete_2022  PROBLEM=2022        # qualification round, all 6 inputs
make compete_mia   PROBLEM=practice_mia
make compete PROBLEM=one_pizza         # directory mode on inputs/$(PROBLEM)
make compete PROBLEM=one_pizza FAST=on # directory mode, reuse existing ./hashd
```

## One Pizza ranking (issue #5)

`OnePizza` ranks clients with a **tf-idf** score: each liked/disliked
ingredient is weighted by `idf = ln(totalClients / df)` (rare ingredients
carry more information), normalised by the number of distinct
liked/disliked ingredients. Clients are then processed in descending
rank order; a client is satisfied when none of their dislikes is already
on the pizza.

## Build

```sh
make            # pub get + format/analyze + compile ./hashd
make build      # compile ./hashd only (needs pub get first)
make clean      # remove ./hashd, *.zip, output/**/*.out
```
