<!--no-pdf-->
# Worked Examples

This folder holds the worked examples for three Unit 1 subtopics: Paging and
Page Tables, Translation Lookaside Buffers, and Memory Replacement. Each
subtopic has its own folder. Each folder holds its own `make` and `make check`.

These examples aren't graded. They aren't part of the work you submit. They
cover three later subtopics, so you don't need them for this problem set.

| Folder | Subtopic |
|:--|:--|
| `paging-and-page-tables` | "Paging and Page Tables" |
| `translation-lookaside-buffers` | "Translation Lookaside Buffers" |
| `memory-replacement` | "Memory Replacement" |

Build and check one folder:

```bash
cd examples/paging-and-page-tables
make
make check
make clean
```

`make` builds the examples. `make check` builds them and compares the output
with the recorded output. `make clean` removes the build output. Read the
`README.md` in each folder for the model and the cases.

The programs use only the C standard library. They run on Linux, on macOS, and
in WSL2 Ubuntu. The recorded output comes from Ubuntu 24.04.
