# uiddup

Duplicate numeric user IDs make ownership audits ambiguous. uiddup reports every UID shared by multiple passwd rows.

```
perl uiddup.pl passwd.txt
```

```
duplicate uid 1000: alice,bob
```

## How it works

uiddup reads the name and numeric UID fields from colon-separated passwd-style rows, groups names by UID, and prints every group with more than one name. It exits 1 when a duplicate UID appears.

```
perl test_uiddup.pl
```

Core Perl modules only.

Further work is tracked in [ROADMAP.md](ROADMAP.md).
