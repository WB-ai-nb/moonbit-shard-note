# Design Notes

## Goal

`moonbit-shard-note` makes short payloads safer to copy, screenshot, print, or
store offline. The package focuses on deterministic recovery behavior rather
than repository review, form validation, or project scoring.

## Card Layout

Rendered cards use this shape:

```text
SN1|<deck>|<role>|i=<index>/<data_count>|w=<width>|n=<original_len>|c=<checksum>|x=<hex-cells>
```

The layout intentionally keeps metadata visible. A human can see the deck id,
card role, order, width, original length, checksum, and data cells without
opening a binary file.

## Recovery Model

The first release uses XOR parity:

1. Split the payload into fixed-width data cards.
2. Pad the final data card with zero cells.
3. XOR every cell position across data cards.
4. Store that XOR row as the parity card.
5. If one data card is missing, XOR the parity card with all remaining data
   cards to reconstruct the missing card.
6. Trim padding by `original_len`.

This deliberately solves one clear case instead of pretending to be a full
erasure-code system.

## Checksum Model

Every card has a deterministic checksum over:

- card index;
- data count;
- width;
- original payload length;
- normalized cell values.

The checksum is not cryptographic. It is meant to catch manual copy mistakes and
mixed-card accidents before recovery.

## Maintenance Boundary

Future versions can add:

- text-to-byte helpers;
- parsed card input;
- two-card recovery with stronger erasure coding;
- QR payload export;
- browser/Web IDE demo.

The package should not grow into a general hackathon checker, private repository
auditor, or identity validation tool. That boundary keeps it clearly separate
from the previous rejected direction.
