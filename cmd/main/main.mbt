///|
fn main {
  let payload = @note.demo_payload()
  let cards = @note.weave("moonbit-demo", payload, 3)
  println("MoonBit Shard Note")
  println("purpose: printable short-message cards with one-card recovery")
  println("")
  println(@note.render_sheet(cards))
  println("")
  println("simulate: card 1 is missing, parity card is still available")
  let partial = [cards[0], cards[2], cards[3]]
  match @note.recover(partial) {
    @note.Restored(restored) =>
      println("recover: ok, payload cells = " + render_ints(restored))
    @note.NeedCards(missing) =>
      println("recover: need cards " + render_ints(missing))
    @note.Damaged(message) => println("recover: damaged deck: " + message)
  }
}

///|
fn render_ints(values : Array[Int]) -> String {
  let parts : Array[String] = []
  for value in values {
    parts.push(value.to_string())
  }
  "[" + parts.join(", ") + "]"
}
