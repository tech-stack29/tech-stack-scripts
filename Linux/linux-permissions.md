# Linux Permissions 🐧

Tech Stack — Simplifying IT. Blog: https://techstack-it.blogspot.com/

> ⚠️ Test in a lab first. Never use `chmod 777` to "fix" a problem —
> it lets everyone read, write and execute the file. Use the smallest
> permission that works, and check who owns the file first with `ls -l`.

## The basics

```bash
ls -l file.txt        # Show permissions, owner and group
id                    # Show your user and groups
whoami                # Show your username
```

Example output:

```text
-rw-r--r-- 1 jdoe staff 1234 Jan  1 10:00 file.txt
```

| Part | Meaning |
| --- | --- |
| `-` | Regular file (`d` = directory, `l` = symbolic link) |
| `rw-` | Owner: read + write |
| `r--` | Group: read only |
| `r--` | Others: read only |

## Permission numbers

| Number | Permission |
| --- | --- |
| 4 | Read (`r`) |
| 2 | Write (`w`) |
| 1 | Execute (`x`) |
| 0 | No permission (`-`) |

Add them together per group: `7 = 4+2+1 (rwx)`, `6 = 4+2 (rw-)`, `5 = 4+1 (r-x)`, `4 = r--`.

| Mode | Owner | Group | Others | Typical use |
| --- | --- | --- | --- | --- |
| `644` | rw- | r-- | r-- | Normal files |
| `600` | rw- | --- | --- | Private files, SSH keys |
| `755` | rwx | r-x | r-x | Scripts and folders |
| `700` | rwx | --- | --- | Private folders |

## Safe examples (run on your own test files first)

```bash
chmod 644 file.txt          # Normal file permissions
chmod 600 ~/.ssh/id_ed25519 # Private key: owner only
chmod 755 script.sh         # Make a script executable
chmod u+x script.sh         # Add execute for the owner only
chmod go-w file.txt         # Remove write from group and others

sudo chown jdoe:staff file.txt   # Change owner and group (replace names)
```

Notes:

- Directories need `x` (execute) permission to open files inside them.
- Be careful with `chmod -R` / `chown -R` (recursive) — check the path twice; a wrong path can break a system.
- Never run recursive permission changes on `/`, `/etc` or your home folder without understanding the effect.
- Check first, change second: `ls -l`, then `chmod`, then `ls -l` again.
