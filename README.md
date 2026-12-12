# uiddup

Duplicate numeric user IDs make ownership audits ambiguous. uiddup reports every UID shared by multiple passwd rows.

```
perl uiddup.pl passwd.txt
```

```
duplicate uid 1000: alice,bob
```

It reads colon-separated passwd-style rows and exits 1 when a UID has more than one name.

```
perl test_uiddup.pl
```

Core Perl modules only.

What is not built yet is in [ROADMAP.md](ROADMAP.md): Directory-service exports, malformed-row diagnostics, and system-user policy.
