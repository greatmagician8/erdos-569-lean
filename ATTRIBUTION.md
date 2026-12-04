# Attribution and provenance

## Mathematical result

**Erdős Problem 569** asks for the optimal linear Ramsey coefficient for odd
cycles versus graphs with no isolated vertices. The answer recorded here is

\[
c_k = 2k+1 \qquad (k \ge 1).
\]

The mathematical result is due to:

- **Stijn Cambie**
- **Andrea Freschi**

Paper: *A general bound on \(R(C_k,H)\)*, arXiv:2606.11174v1.

This archive does **not** claim authorship of the mathematical theorem.

## Upstream formalization

- Repository: <https://github.com/plby/lean-proofs>
- Inspected commit: `8822f7ddef30fadbd92e1c6ab4ed897af356af5e`
  (2026-09-15, `minor`)
- Relevant upstream paths:
  - `src/latest/ErdosProblems/Erdos569.lean`
  - `src/latest/ErdosProblems/Erdos569/`
  - `src/latest/ErdosProblems/Erdos570.lean`
  - `src/latest/ErdosProblems/Erdos570/`
  - `src/latest/ErdosProblems/Erdos79/Core.lean`
  - `src/latest/Util/Ramsey.lean`

The upstream entry point `Erdos569.lean` says it is released under Apache 2.0
as described in `LICENSE`. However:

- there is no `LICENSE`/`NOTICE` file in the `Erdos569`, `Erdos570`,
  `Erdos79`, or `Util` directories;
- the repository root has no `LICENSE`;
- the only nearby file is `src/latest/LICENSE`, which states that **some**
  files are external and Apache-2.0, without enumerating them;
- 54 of the 55 transitive modules inspected have no per-file license header.

Therefore the full local merged port is **not redistributed** in this
repository. See `PROOF_NOT_INCLUDED.md`.

## Original formal contribution in this archive

The `bridge/Erdos569Bridge.lean` excerpt contains independently written
Lean definitions and theorems:

- `codeOf`
- `codeOfIso`
- `codeOf_noIsolated`
- `codeOf_edgeCount`
- `codeOf_ramseyAt_iff`
- `simpleGraph_odd_cycle_bound`
- `simpleGraph_erdos_569`

This bridge is published under Apache-2.0 (see `LICENSE`/`NOTICE`). It is an
excerpt, not a standalone build: it assumes the upstream graph-code API.

## Official platform record

- Official frozen task: `L-erdos-p569`
- Task source: Issue **#7504** (not the author's Issue #7491)
- Freeze commit: `dcdb9f9e99141ea7b92e7e2a2cbb5d7a8845fb73`
- ACCEPTED submission: `27feef56bf4d9f38a41ad397f87e476f2cd613aa`
  by **kingsznhone**, run `1796265417189756`
- The author's account received a **manual 233-point adjustment** on the
  Erdős desk; this is not a Lean ACCEPTED and not an adopted cut.

## File hashes

- Local full port: `4c01acbef5a974eae4348960b1fc11508a18cdebd148ce1a6dab01a02f12c46b`
- Upstream per-file hashes: `upstream/UPSTREAM_HASHES.md`
- Bridge excerpt hash: `bridge/Erdos569Bridge.lean.sha256`
