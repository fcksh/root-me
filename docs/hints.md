# Root-Me — Hints

Stuck? Use these hints progressively.

## Hint 1 — Enumeration

Start by understanding your current identity and privileges.

```bash
id
```

## Hint 2 — Permissions

Look for files with unusual permission bits.

What does the SUID bit do?

## Hint 3 — Interesting binaries

Search for SUID executables and pay attention to custom binaries outside standard system directories.

## Hint 4 — Binary analysis

Inspect `/usr/local/bin/root-me`.

What external command does it execute?

## Hint 5 — Command execution

Look into the difference between `execv()` and `execvp()`.

How does Linux locate an executable when only its name is provided?

## Hint 6 — Environment

Which environment variable controls executable lookup?

Can an unprivileged user influence its value?

## Hint 7 — Final direction

The vulnerable binary executes `date` without specifying its absolute path.

Investigate whether you can influence which executable gets selected.