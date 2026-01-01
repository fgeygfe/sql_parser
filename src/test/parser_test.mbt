///|
test "tokenize basic select" {
  let sql = "SELECT id, name FROM users"
  let tokens = @lexer.tokenize(sql)
  inspect(tokens.length(), content="7")
}

///|
test "tokenize with where clause" {
  let sql = "SELECT * FROM users WHERE age > 18"
  let tokens = @lexer.tokenize(sql)
  inspect(tokens.length(), content="9")
}

///|
test "tokenize string literal" {
  let sql = "SELECT name FROM users WHERE name = \"John\""
  let tokens = @lexer.tokenize(sql)
  inspect(tokens.length(), content="9")
}
