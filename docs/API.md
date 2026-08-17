# API Reference

## `ShardCard`

Printable card structure.

- `deck`: user-supplied deck id.
- `index`: card index. `index == data_count` means the parity card.
- `data_count`: number of data cards.
- `width`: cells per card after padding.
- `original_len`: original payload length before padding.
- `checksum`: deterministic checksum of card metadata and cells.
- `cells`: normalized byte cells in the range `0..255`.

## `Recovery`

Recovery result.

- `Restored(Array[Int])`: enough cards were present and the payload was restored.
- `NeedCards(Array[Int])`: more card indices are needed.
- `Damaged(String)`: at least one card is malformed or fails checksum validation.

## `weave(deck, payload, data_count)`

Create `data_count` data cards plus one parity card. `data_count` is clamped to
`2..12`. Payload integers are normalized into byte cells.

## `recover(cards)`

Recover the original payload from a group of cards. A full data deck restores
directly. One missing data card can be reconstructed if the parity card is
present.

## `validate_card(card)`

Return whether a card checksum matches its visible fields.

## `render_card(card)` and `render_sheet(cards)`

Render one card or a card group into copy-friendly text.

## `demo_payload()`

Return a small demo payload that spells `MOONBIT` as byte values.

## `validation_commands()`

Return the local reviewer command loop.
