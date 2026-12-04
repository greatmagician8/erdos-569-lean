# Erdős Problem 569 — Lean 4.36 formalization port, SimpleGraph bridge and research archive

[中文](#中文) · [English](#english)

## 中文

### 这是什么

本仓库是 **Erdős Problem 569** 的个人研究存档，不是官方 Goldbach 仓库，也不是
正式 ACCEPTED 证明。它记录：

- 数学答案 \(c_k = 2k+1\)；
- 本人于北京时间 **2026-12-02 23:58:07** 提交的答案提案 **Issue #7491**；
- 本人完成的 **416,149 字节** Lean 4.36 单文件移植；
- 本地编译、静态守卫和公理检查结果；
- 官方最终采用 Issue #7504 冻结命题，并由 `kingsznhone` 完成正式 ACCEPTED；
- 本人随后获得管理员人工补发的 **233 分**，计入 Erdős 研究台；
- 未直接上传完整合并证明，原因是上游 55 个传递模块的再分发授权范围尚未完全确认。

**本仓库不宣称原创数学证明，也不宣称官方 ACCEPTED。**

### 数学背景

对每个 \(k \ge 1\) 和每个无孤立点的有限图 \(H\)（\(m\) 条边），

\[
R(C_{2k+1}, H) \le (2k+1)m.
\]

取 \(H=K_2\) 可得等号，因此最优常数是

\[
c_k = 2k+1.
\]

数学结果来自 Stijn Cambie 与 Andrea Freschi,
*A general bound on \(R(C_k,H)\)*, arXiv:2606.11174v1。

### 本地成果

本地单文件证明：

- 文件：`port569_full.lean`（未在本仓库上传）
- 大小：**416,149 bytes**
- SHA-256：`4c01acbef5a974eae4348960b1fc11508a18cdebd148ce1a6dab01a02f12c46b`
- Lean：**4.36.0**
- Mathlib pin：`fc4f59e577feb1a4956671bc04ac18aaaf8cd842`
- 本地编译：**exit 0，0 errors**
- 静态守卫：**GUARD PASS**
- 公理：`[propext, Classical.choice, Quot.sound]`

详细日志见 `verification/`。

### SimpleGraph 桥接

`bridge/Erdos569Bridge.lean` 是本人独立编写的 GraphCode → `SimpleGraph`
桥接片段，包含：

- `codeOf`
- `codeOfIso`
- `codeOf_noIsolated`
- `codeOf_edgeCount`
- `codeOf_ramseyAt_iff`
- `simpleGraph_odd_cycle_bound`
- `simpleGraph_erdos_569`

它是从 416,149 字节单文件中抽出的桥接部分，不是可独立编译的完整项目；
它依赖上游的 `GraphCode`、`NoIsolated`、`graphRamseyNumber`、
`cycleCode`、`RamseyAt` 等定义。上游源码因授权范围未确认而未在本仓库重发。

### 官方流程

- 本人答案提案：Issue **#7491**，创建于北京时间 2026-12-02 23:58:07。
- 官方任务 source：Issue **#7504**，由 `scliubit` 创建。
- 冻结提交：`dcdb9f9e99141ea7b92e7e2a2cbb5d7a8845fb73`。
- 正式 ACCEPTED：`27feef56bf4d9f38a41ad397f87e476f2cd613aa`，
  由 `kingsznhone` 完成，run `1796265417189756`。
- 本账号的 233 分是管理员人工补分，不是 Lean ACCEPTED，也不是 adopted cut。

由于 answer-review 流程限制，本人未能正式提交这份证明；这不等同于证明被
拒绝，也不等同于本人获得官方 ACCEPTED。

### 目录

```text
README.md                  this file
ATTRIBUTION.md             authors, upstream commit, license provenance
TIMELINE.md                event timeline
PROOF_NOT_INCLUDED.md      why the full merged file is not redistributed
LICENSE                    Apache-2.0 for this archive's original bridge excerpt
NOTICE                     attribution notice
bridge/                    independently written SimpleGraph bridge excerpt
verification/              compile, guard, axiom logs and version record
upstream/UPSTREAM_HASHES.md  per-file SHA-256 of the inspected upstream checkout
```

### 许可

本仓库的原创桥接代码按 Apache-2.0 发布。上游 `plby/lean-proofs` 的完整
合并证明不在本仓库中；其授权范围仍待上游确认。详见 `ATTRIBUTION.md` 和
`PROOF_NOT_INCLUDED.md`。

---

## English

### What this is

This is a personal research archive for **Erdős Problem 569**. It is not the
official Goldbach repository and it is **not** an official ACCEPTED proof.
It records:

- the mathematical answer \(c_k = 2k+1\);
- the answer proposal **Issue #7491**, submitted by the author at
  **2026-12-02 23:58:07 Beijing time**;
- the author's **416,149-byte** Lean 4.36 single-file port;
- local compilation, static-guard and axiom results;
- the official frozen task from Issue #7504 and the ACCEPTED submission by
  `kingsznhone`;
- a later **manual 233-point adjustment** on the Erdős desk;
- why the full merged proof is not redistributed here.

**This repository does not claim the original mathematical proof and does not
claim an official ACCEPTED.**

### Mathematics

For every \(k \ge 1\) and every finite graph \(H\) with \(m\) edges and no
isolated vertices,

\[
R(C_{2k+1}, H) \le (2k+1)m.
\]

The bound is sharp for \(H=K_2\), so the optimal coefficient is
\(c_k = 2k+1\). The result is due to Stijn Cambie and Andrea Freschi,
*A general bound on \(R(C_k,H)\)*, arXiv:2606.11174v1.

### Local artifact

- `port569_full.lean` — not included in this repository
- size: **416,149 bytes**
- SHA-256: `4c01acbef5a974eae4348960b1fc11508a18cdebd148ce1a6dab01a02f12c46b`
- Lean: **4.36.0**
- Mathlib pin: `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`
- local compile: **exit 0, 0 errors**
- static guard: **GUARD PASS**
- axioms: `[propext, Classical.choice, Quot.sound]`

See `verification/` for the saved logs.

### SimpleGraph bridge

`bridge/Erdos569Bridge.lean` is the independently written GraphCode →
`SimpleGraph` bridge excerpt. It is not a standalone project; it assumes the
upstream graph-code API. The upstream modules are not redistributed because
their license scope is not confirmed.

### Official process

- Author's proposal: Issue **#7491**, created 2026-12-02 23:58:07 Beijing time.
- Official task source: Issue **#7504**, created by `scliubit`.
- Freeze commit: `dcdb9f9e99141ea7b92e7e2a2cbb5d7a8845fb73`.
- ACCEPTED: `27feef56bf4d9f38a41ad397f87e476f2cd613aa` by `kingsznhone`,
  run `1796265417189756`.
- The author's 233 points are a manual adjustment, not a Lean ACCEPTED and not
  an adopted cut.

The answer-review process prevented a formal submission of this proof; this is
not a rejection of the proof and not an official ACCEPTED by the author.

### License

The original bridge excerpt in this archive is Apache-2.0. The upstream full
merged proof is not included; its redistribution scope remains to be clarified
with upstream. See `ATTRIBUTION.md` and `PROOF_NOT_INCLUDED.md`.
