# WB-ai-nb/moonbit-shard-note

MoonBit package for printable short-message shard cards.

///|
test {
  let payload = [77, 79, 79, 78, 66, 73, 84]
  let cards = @moonbit-shard-note.weave("readme-demo", payload, 3)
  let partial = [cards[0], cards[2], cards[3]]
  match @moonbit-shard-note.recover(partial) {
    @moonbit-shard-note.Restored(restored) => inspect(restored, content="[77, 79, 79, 78, 66, 73, 84]")
    _ => inspect("not restored", content="not restored")
  }
}
