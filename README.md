<!--no-pdf-->
# CMSC 125 Problem Set 2 Starter

This C17 project is the starter for the CMSC 125 Problem Set 2 allocator and
address translator. One program holds two machines. The allocator serves a
fixed arena with a free list, splits blocks, coalesces neighbors, and follows
one placement policy. The translator turns an offset inside a segment into a
physical address, or reports the fault the access raises. A script drives both.

This project runs on Linux, on macOS, and on Windows through WSL2 Ubuntu. It
maps memory with the Portable Operating System Interface (POSIX) `mmap` call.
The C standard library serves the rest of the program. You can split script
fields with the POSIX call `strtok_r`.

## Pair

Enter two names below. A group of three adds one entry.

- Full Name (`@github-username`)
- Full Name (`@github-username`)

## Files You May Change

You may change only these files and folders:

- `src/script.c`
- `src/alloc.c`
- `src/translate.c`
- `src/report.c`
- `ANALYSIS.md`, which you create
- The Pair section of `README.md`
- `student-cases/`, which holds the one case of your own

Everything else is fixed. The starter gives you `include/ps2.h`, `src/main.c`,
and `src/arena.c` complete. `cases/`, `tools/check_cases.py`,
`tools/check_invariants.py`, and the workflow are the grading corpus and its
runner. The manual states every rule these files follow.

## Layout

```
include/ps2.h         fixed interface: constants, codes, structures, prototypes
src/main.c            complete: the command line, the request loop, the exit codes
src/arena.c           complete: the arena, the header accessors, the rounding
src/script.c          yours: read and validate the script file
src/alloc.c           yours: the free list, the policies, splitting, coalescing
src/translate.c       yours: the segment table and the translations
src/report.c          yours: every line the program writes
cases/                the complete public corpus
student-cases/        the one boundary or failure case of your own
examples/             the worked examples, named by subtopic
tools/check_cases.py  the runner that grades the corpus
tools/check_invariants.py  the checker for claims the cases cannot state
ANALYSIS.md           the joint analysis that you create
Makefile run check.sh  the run contract
```

## Commands

```bash
make                      # build build/cmsc-125-ps2
make clean                # remove the build directory
./run --policy first cases/arena/first_block.script
./check.sh                # build, then run every published case in cases/
./check.sh student-cases  # build, then run the cases in student-cases/
```

`./run` passes its arguments to the binary.

`check.sh` is the complete public automated check. No hidden suite exists. Read
`tools/check_cases.py` before you trust a green run. The checks set the
Implementation Correctness band. The other three rubric rows are graded by
reading. Your own case, its failing record, and the protected files can also
change that band, as the manual's rubric states.

## Exit Codes

| Code | Meaning |
|---|---|
| 0 | Every request ran. |
| 65 | The program refused the command line or the script file. |
| 70 | An ownership error, an allocation failure, an arena-mapping failure, or a report write failure. |

## The First Run

A fresh clone builds without warnings. It reports `6/113 cases passed` and
exits 1. The same run reports 0 of the 4 invariant checks passed.
The 6 passing cases test nothing you wrote. They check command-line refusals.
`src/main.c` is complete, so it refuses a bad option before your code runs.

The other 107 cases need `src/script.c`, `src/alloc.c`, `src/translate.c`, and
`src/report.c`. The workflow in the Actions tab is red for the same reason. That
state is correct for a starter. Your fork passes after you implement the four
files.

Enable workflows in the Actions tab after you fork the repository. GitHub
disables them on forks. The workflow run is part of the submission.

## Hosts

### Linux

These commands are for Ubuntu and Debian. `sudo` runs the next command with
administrator rights, and `-y` answers the confirmation prompts automatically.

```bash
sudo apt update
sudo apt install -y build-essential make git python3
```

On another Linux distribution, install a C compiler, `make`, `git`, and Python
3.9 or newer.

### macOS

The Xcode command line tools carry the compiler, `make`, and Git.

```bash
xcode-select --install
```

Check the Python 3 version. The checks need Python 3.9 or newer. macOS ships
Python 3 with the command line tools.

```bash
python3 --version
```

Below 3.9, install a newer Python with Homebrew. The manual's Setup section
gives the Homebrew commands.

### Windows Through WSL2 Ubuntu

Check the Windows version first. Run this line in PowerShell.

```powershell
winver
```

The window it opens shows your Windows version and build. Windows 10 version 2004
or later, and Windows 11, both work.

Confirm that **Virtual Machine Platform** and **Windows Subsystem for Linux** are
both enabled under **Windows Features**. The search box gets you there fastest.
If a box is empty, select it. Restart when Windows asks.
Both features need virtualization enabled in your PC's firmware. When that setting
is off, the install line fails with an error about virtualization.

Open PowerShell as an administrator, then install the Ubuntu 24.04 release.

```powershell
wsl --install -d Ubuntu-24.04
```

Restart Windows when the installer asks. After restart, **Ubuntu 24.04 LTS**
opens from the Start menu for the first launch. Create the Linux account and
password it asks for. On later days, start the same distribution from
PowerShell.

```powershell
wsl -d Ubuntu-24.04
```

`sudo` runs the next command with administrator rights. The `-y` flag
answers the confirmation prompts automatically.
Install the tools inside the Ubuntu terminal.

```bash
sudo apt update
sudo apt install -y build-essential make git python3
```

Work in the Ubuntu file system under your home directory. A checkout
under `/mnt/c` works but it's slower.

### Check

```bash
cc --version
make --version
git --version
python3 --version
```

## The Corpus

The 113 cases under `cases/` are the cases the instructor grades with. Each
`.script` file holds a machine description and a list of requests. Each `.args`
file holds the command line. Each `.expect` file holds the expected exit code,
the expected diagnostic, and every expected output line.

The one case your group writes lives under `student-cases/`. That folder holds a
short README and an example in the same three-file form. Run it with
`./check.sh student-cases`.

The runner compares every output line exactly. It also derives the run's own
numbers from its own output.

It checks the alignment of each address and the size of each block against the
split rule. It checks each allocation for overlap and for a block past the arena
end. At every dump line and at the end of the run, it checks that the live and
free blocks cover the arena with no gap or overlap. It checks every dump against
the free space the live blocks leave. It checks the summary against those blocks
and every translation against its segment row. The derived numbers must agree. A
case file that agrees with a wrong program still fails.

`check.sh` runs the four invariant checks after the public cases. They cover
byte-identical runs, arena stress, translation independence, and arena reuse.
The checks are part of the same command, so no hidden suite exists.
