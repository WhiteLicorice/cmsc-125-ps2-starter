#!/usr/bin/env bash
# check.sh: run the complete public automated check.
#
# The script builds, then runs every case under the given folder. Each case
# sets its own command line, its own expected exit code, and its own expected
# output. The runner compares each output line that isn't blank, in order, and
# derives the run's own numbers from its output. It checks the alignment of
# each allocation address. It rejects a block that is too small for its
# request, and a block that had to split and did not. At each `dump` and at
# the end of a run, it checks that live blocks don't overlap. It checks each
# dump against the free space the live blocks leave, the summary against the
# printed blocks, and each translation against its segment row. A case file
# can't hide a wrong translation, or a summary that disagrees with the printed
# blocks. It can't check everything. It can pass a split that the threshold
# forbids, and a block larger than the split rule gives. It checks which block
# the policy took only when a `dump` shows the free list before the `alloc`.
#
#   ./check.sh                 run the published corpus in cases/
#   ./check.sh student-cases   run the group's own cases in student-cases/
set -u

case_folder="${1:-cases}"
case_path=$(CDPATH= cd -- "$case_folder" 2>/dev/null && pwd) || case_path="$PWD/$case_folder"
failures=0

banner() {
  printf '\n== %s ==\n' "$1"
}

if command -v python3 >/dev/null 2>&1; then
  PYTHON=python3
elif command -v python >/dev/null 2>&1; then
  PYTHON=python
else
  echo "check.sh: Python 3.9 or newer is required." >&2
  exit 1
fi

if ! "$PYTHON" -c 'import sys; exit(0 if sys.version_info >= (3, 9) else 1)'; then
  echo "check.sh: Python 3.9 or newer is required." >&2
  exit 1
fi

banner "build"
if ! make -s all; then
  echo "check.sh: the build failed, so nothing else can run." >&2
  exit 1
fi

banner "$case_folder"
if ! "$PYTHON" tools/check_cases.py "$case_folder"; then
  failures=1
fi

if [[ "$case_path" == "$PWD/cases" ]]; then
  banner "invariants"
  if ! "$PYTHON" tools/check_invariants.py .; then
    failures=1
  fi
fi

banner "result"
if [[ "$failures" -eq 0 ]]; then
  if [[ "$case_path" == "$PWD/cases" ]]; then
    echo "All published checks passed."
  else
    echo "All cases in $case_folder passed."
  fi
else
  echo "Some checks in $case_folder failed. Scroll up for the first one." >&2
fi
exit "$failures"
