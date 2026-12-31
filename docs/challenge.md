# Root-Me — Challenge

## Objective

You have gained access to a Linux machine as an unprivileged user named `player`.

Your goal is to investigate the system, identify a privilege escalation path, and obtain root access.

The final objective is to retrieve the flag:

```text
/root/root.txt
```

## Environment

| Property | Value |
|---|---|
| OS | Debian 13 |
| Starting user | `player` |
| Target user | `root` |
| Access | Local shell |
| Difficulty | Easy |
| Category | Linux Privilege Escalation |

## Your tasks

1. Enumerate the system.
2. Inspect users, groups, permissions, and running processes.
3. Identify interesting binaries and configurations.
4. Find a privilege escalation vulnerability.
5. Obtain root access.
6. Retrieve the flag.

## Learning outcomes

By completing this challenge, you should understand:

- Linux user and group permissions.
- SUID executables.
- Environment variables.
- PATH resolution.
- Privileged process execution.
- Basic privilege escalation enumeration.

## Completion criteria

The challenge is complete when you can:

- Obtain an effective UID of `0`.
- Read `/root/root.txt`.
- Explain the vulnerability and how to remediate it.

## Rules

- The challenge is intended to run locally in an isolated Docker environment.
- Do not attack systems outside your authorized lab.
- Do not attempt to escape the container or compromise the Docker host as part of this challenge.