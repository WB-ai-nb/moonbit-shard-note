///|
test "xor_byte matches hand checked values" {
  @test.assert_eq(xor_byte(0, 0), 0)
  @test.assert_eq(xor_byte(255, 0), 255)
  @test.assert_eq(xor_byte(15, 240), 255)
  @test.assert_eq(xor_byte(170, 85), 255)
}

///|
test "padded slices preserve width" {
  @test.assert_eq(padded_slice([1, 2, 3], 0, 2), [1, 2])
  @test.assert_eq(padded_slice([1, 2, 3], 2, 2), [3, 0])
}

///|
test "hex renderer emits uppercase pairs" {
  @test.assert_eq(hex_cells([0, 15, 16, 255]), "000F10FF")
}

///|
test "input bytes are normalized" {
  @test.assert_eq(normalize_byte(-1), 0)
  @test.assert_eq(normalize_byte(256), 0)
  @test.assert_eq(normalize_byte(511), 255)
}

///|
test "data count is clamped into supported range" {
  @test.assert_eq(weave("small", [1], 1).length(), 3)
  @test.assert_eq(weave("large", [1], 40).length(), 13)
}
