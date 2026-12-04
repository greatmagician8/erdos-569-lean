# SimpleGraph bridge excerpt

`Erdos569Bridge.lean` is the independently written bridge portion of the local
416,149-byte port, extracted from lines 10413–10488 of that file (before the
header comment was added).

It is **not** a standalone project. It assumes the upstream graph-code API from
`plby/lean-proofs` commit `8822f7ddef30fadbd92e1c6ab4ed897af356af5e`:
`GraphCode`, `NoIsolated`, `graphRamseyNumber`, `cycleCode`, `RamseyAt`,
`completeCode`, `completeTwo_edgeCount`, `cycle_completeTwo`.

The upstream modules are not redistributed here because their license scope is
not confirmed. The excerpt is published under Apache-2.0 as part of this
archive's original contribution.

SHA-256 of the excerpt file: see `Erdos569Bridge.lean.sha256`.
