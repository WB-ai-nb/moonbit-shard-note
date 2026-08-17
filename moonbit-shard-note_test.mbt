///|
test "weave creates data cards plus one parity card" {
  let cards = @moonbit-shard-note.weave(
    "demo-2026",
    @moonbit-shard-note.demo_payload(),
    3,
  )
  @test.assert_eq(cards.length(), 4)
  @test.assert_eq(cards[0].deck, "demo-2026")
  @test.assert_eq(cards[3].index, 3)
  @test.assert_eq(cards[3].data_count, 3)
}

///|
test "recover restores a complete deck" {
  let payload = @moonbit-shard-note.demo_payload()
  let cards = @moonbit-shard-note.weave("full-deck", payload, 3)
  match @moonbit-shard-note.recover(cards) {
    @moonbit-shard-note.Restored(restored) => @test.assert_eq(restored, payload)
    _ => @test.assert_eq(false, true)
  }
}

///|
test "recover repairs one missing data card with parity" {
  let payload = [12, 34, 56, 78, 90, 123, 250, 1, 2, 3]
  let cards = @moonbit-shard-note.weave("lost-one", payload, 4)
  let partial = [cards[0], cards[2], cards[3], cards[4]]
  match @moonbit-shard-note.recover(partial) {
    @moonbit-shard-note.Restored(restored) => @test.assert_eq(restored, payload)
    _ => @test.assert_eq(false, true)
  }
}

///|
test "recover reports missing cards when parity is absent" {
  let cards = @moonbit-shard-note.weave("missing-parity", [1, 2, 3, 4, 5, 6], 3)
  let partial = [cards[0], cards[2]]
  match @moonbit-shard-note.recover(partial) {
    @moonbit-shard-note.NeedCards(missing) => @test.assert_eq(missing, [1, 3])
    _ => @test.assert_eq(false, true)
  }
}

///|
test "validate_card detects copied number mistakes" {
  let cards = @moonbit-shard-note.weave("damaged", [7, 8, 9, 10], 2)
  let source = cards[0]
  let broken : @moonbit-shard-note.ShardCard = {
    deck: source.deck,
    index: source.index,
    data_count: source.data_count,
    width: source.width,
    original_len: source.original_len,
    checksum: source.checksum,
    cells: [99, source.cells[1]],
  }
  @test.assert_eq(@moonbit-shard-note.validate_card(cards[0]), true)
  @test.assert_eq(@moonbit-shard-note.validate_card(broken), false)
}

///|
test "rendered cards include deck id checksum and hex payload" {
  let cards = @moonbit-shard-note.weave("paper-copy", [77, 79, 79, 78], 2)
  let line = @moonbit-shard-note.render_card(cards[0])
  @test.assert_eq(line.contains("SN1|paper-copy|data|"), true)
  @test.assert_eq(line.contains("|c="), true)
  @test.assert_eq(line.contains("|x=4D4F"), true)
}

///|
test "validation command list matches reviewer flow" {
  let commands = @moonbit-shard-note.validation_commands()
  @test.assert_eq(commands.contains("moon check"), true)
  @test.assert_eq(commands.contains("moon build"), true)
  @test.assert_eq(commands.contains("moon test"), true)
  @test.assert_eq(commands.contains("moon run cmd/main"), true)
}
