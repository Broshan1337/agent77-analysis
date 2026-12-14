# agent77-analysis

Static analysis of **agent77**, a Go-based Windows RAT that spreads through fake Minecraft clients (trojanized copies of cheat clients like Anubis and Kuzi). It's sold as malware-as-a-service out of `agent77.cc`.

Everything here is static. The sample was never executed, and no runnable malware is included in this repo; just the analysis, the IOCs, and disassembly excerpts.

## Contents

- `REPORT.md`: the full write-up on capabilities, C2, persistence, and IOCs.
- `HOW_TO_REPORT.md`: where and how to report agent77.
- `analysis/`: disassembly excerpts of key functions, plus `WARNING.md`.
- `evidence/`: hashes, strings, IOCs, function inventory, call graph, YARA rule.

## The sample

- SHA-256 `55c9a263ab0dc4587552ec6aa6f895db2e12324c91fa86883b38157a5f3a87f7`
- MD5 `ff4282a46634fe2878fc9c376fe676e0`

Read `analysis/WARNING.md` before opening anything in `analysis/`.