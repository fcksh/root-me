# Root-Me

A Linux privilege escalation playground.

Root-Me is an intentionally vulnerable Docker-based environment built to practice Linux privilege escalation in a controlled lab.

### Objective

Start with a low-privileged shell and investigate the system to find a path to the intended privileged objective.

### What you'll learn

- Linux enumeration
- File permissions and ownership
- SUID binaries
- Sudo misconfigurations
- Scheduled tasks and cron
- Linux capabilities
- Privilege escalation techniques

### Getting started

```bash
docker compose up -d --build
docker compose exec root-me bash
```

When you're done:

```bash
docker compose down
```

### Rules

- Run the environment locally or in an isolated lab.
- Do not expose the vulnerable container to public networks.
- Do not use these techniques against systems without authorization.

### Project

Part of [fcksh](https://github.com/fcksh) — intentionally vulnerable environments for hands-on security learning.