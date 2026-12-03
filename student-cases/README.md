<!--no-pdf-->
# Your Own Case

This folder holds the one boundary or failure case your group writes for the
rubric's implementation row. The published corpus lives in `cases/`. Keep it unchanged.

The three files named `example` form one case. Replace them with your own case.
A case you write earns marks.

## One Case, Three Files

A case is a `.script` file with two neighbours.

- `name.script` holds the machine rows and the requests.
- `name.args` holds the command line, such as `--policy best`.
- `name.expect` holds the expected exit code and the expected output.

The manual's "The Script File", "The Allocator", "The Translator", "Ownership",
"The Report", and "The Run Contract" sections state every rule. The runner
reads the same three files for the published corpus, so write a case here the
same way.

An `.expect` file holds one directive on a line.

| Directive | Meaning |
|---|---|
| `exit <code>` | the exit code the run must return |
| `stderr <text>` | a substring stderr must hold, repeatable |
| `stdout <line>` | the next line of standard output, in order |
| `path <relative>` | pass this script path in place of the case file |
| `argv <arguments>` | run this command line instead of the case's own |

Test a boundary that the published corpus misses. A handle name of exactly 15
characters is a good choice. So is a script line of exactly 511 bytes, or a base
plus bound of exactly 1048576 bytes. The corpus tests each one only on the
invalid side.

## Run Your Case

```bash
make
./check.sh student-cases
```

`./check.sh` with no argument runs the published corpus in `cases/`. With
`student-cases` it runs the cases in this folder instead.

## Show It Detects a Defect

The rubric asks for the failing record, not only a green case. Break one
mechanism in `src/`, run `./check.sh student-cases`, and keep the output that
names your case. Revert the break. Paste the record into `ANALYSIS.md`.

A case that stays green with the defect present proves nothing.
