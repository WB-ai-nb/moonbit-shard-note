# moonbit-shard-note

`moonbit-shard-note` is a MoonBit library for making printable short-message
shard cards. It turns a small byte payload into numbered data cards plus one
parity card. The cards are designed for offline transfer, paper backup, manual
copying, or screenshots where one card may be lost or one copied card may be
mistyped.

This project is not a repository checker, registration checker, README auditor,
or hackathon submission guard. Its boundary is short-message resilience: split,
label, checksum, render, validate, and recover.

## Why It Is Different

Most small examples stop at parsing text or printing a demo. This package does
something narrower and more practical:

- generates human-readable shard cards;
- keeps a checksum on every card;
- uses one parity card to recover one missing data card;
- reports missing cards instead of guessing;
- exposes a small library API and a runnable CLI example;
- has blackbox and whitebox tests for recovery and checksum invariants.

## Install

```bash
moon add JJ-ai-nb/moonbit-shard-note
```

## Usage

Run the included example:

```bash
moon run cmd/main
```

Expected output shape:

```text
MoonBit Shard Note
purpose: printable short-message cards with one-card recovery

# shard-note
SN1|moonbit-demo|data|i=0/3|w=3|n=7|c=63453|x=4D4F4F
SN1|moonbit-demo|data|i=1/3|w=3|n=7|c=28936|x=4E4249
SN1|moonbit-demo|data|i=2/3|w=3|n=7|c=7693|x=540000
SN1|moonbit-demo|parity|i=3/3|w=3|n=7|c=10916|x=570D06

simulate: card 1 is missing, parity card is still available
recover: ok, payload cells = [77, 79, 79, 78, 66, 73, 84]
```

Library example:

```moonbit
let payload = [77, 79, 79, 78, 66, 73, 84]
let cards = @moonbit-shard-note.weave("demo", payload, 3)
let partial = [cards[0], cards[2], cards[3]]
let result = @moonbit-shard-note.recover(partial)
```

## Main Features

- `weave(deck, payload, data_count)` creates data cards and one parity card.
- `recover(cards)` restores the original payload if enough evidence exists.
- `validate_card(card)` detects copied number mistakes.
- `render_card(card)` creates one copy-friendly card line.
- `render_sheet(cards)` renders a full printable sheet.
- `validation_commands()` lists the local commands reviewers can run.

## Validation

```bash
moon check
moon build
moon test
moon run cmd/main
moon check --deny-warn
moon fmt --check
```

The project has both blackbox tests and whitebox tests. Current local test
coverage exercises normal recovery, one-card loss recovery, missing-card
reporting, checksum mismatch detection, hex rendering, byte normalization, and
parity invariants.

## Functional Boundary

Supported:

- byte payloads represented as `Array[Int]`;
- 2 to 12 data cards, plus one parity card;
- one missing data card recovery when parity is present;
- checksum validation for copied cards;
- deterministic rendering without network access.

Not supported in `0.1.0`:

- recovery of two or more missing data cards;
- cryptographic secrecy;
- compression or encryption;
- automatic OCR or QR-code parsing;
- arbitrary file-system scanning.

## License

Apache-2.0. The package uses only MoonBit core functionality and does not bundle
third-party media, generated art, or copied external code.
