///|
fn main {
  println("=== SQL Parser Demo ===")
  let sql = "SELECT id, name FROM users WHERE age > 18"
  println("Input: " + sql)
  println("")
  let tokens = @lexer.tokenize(sql)
  println("Tokens count: " + tokens.length().to_string())
  // 使用 inspect 来显示 token（在测试中）

  println("")
  println("Run `moon test` to see comprehensive test examples!")
}
