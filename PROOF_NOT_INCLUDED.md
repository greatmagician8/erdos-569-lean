# Full local proof is not redistributed here

The local single-file port has:

- size: **416,149 bytes**
- SHA-256: `4c01acbef5a974eae4348960b1fc11508a18cdebd148ce1a6dab01a02f12c46b`
- Lean: 4.36.0
- local compile: exit 0, 0 errors
- static guard: `GUARD PASS`
- axioms: `[propext, Classical.choice, Quot.sound]`

It is **not uploaded** in this repository.

Reason: the upstream `plby/lean-proofs` entry point says Apache-2.0, but the
54 other transitive modules have no per-file license headers, the repository
root has no LICENSE, and `src/latest/LICENSE` only says "some files" are from
external sources and Apache-2.0. The exact redistribution scope is therefore
not confirmed.

Instead, this archive provides:

- the independently written SimpleGraph bridge excerpt;
- precise upstream URL/commit;
- per-file upstream SHA-256 values in `upstream/UPSTREAM_HASHES.md`;
- the local full-proof hash and verification logs.

If upstream clarifies the license, the full port can be added here with the
required notice.
