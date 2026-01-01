///|
/// SQL AST 节点定义
pub(all) enum Statement {
  Select(SelectStmt)
  Insert(InsertStmt)
  Update(UpdateStmt)
  Delete(DeleteStmt)
  CreateTable(CreateTableStmt)
} derive(Eq, Compare)

///|
/// SELECT 语句
pub(all) struct SelectStmt {
  columns : Array[Column]
  from : String?
  where_clause : Expression?
  order_by : Array[OrderBy]
  limit : Int?
} derive(Eq, Compare)

///|
/// INSERT 语句
pub(all) struct InsertStmt {
  table : String
  columns : Array[String]
  values : Array[Array[Value]]
} derive(Eq, Compare)

///|
/// UPDATE 语句
pub(all) struct UpdateStmt {
  table : String
  set : Array[Assignment]
  where_clause : Expression?
} derive(Eq, Compare)

///|
/// DELETE 语句
pub(all) struct DeleteStmt {
  table : String
  where_clause : Expression?
} derive(Eq, Compare)

///|
/// CREATE TABLE 语句
pub(all) struct CreateTableStmt {
  table : String
  columns : Array[ColumnDef]
} derive(Eq, Compare)

///|
/// 列定义
pub(all) struct Column {
  name : String
  column_alias : String?
} derive(Eq, Compare)

///|
/// 列定义（用于 CREATE TABLE）
pub(all) struct ColumnDef {
  name : String
  data_type : String
  nullable : Bool
} derive(Eq, Compare)

///|
/// 表达式
pub(all) enum Expression {
  BinaryOp(BinaryOp, Expression, Expression)
  UnaryOp(UnaryOp, Expression)
  ColumnRef(String)
  Value(Value)
  FunctionCall(String, Array[Expression])
} derive(Eq, Compare)

///|
/// 二元运算符
pub(all) enum BinaryOp {
  Eq
  Ne
  Lt
  Le
  Gt
  Ge
  And
  Or
  Add
  Sub
  Mul
  Div
} derive(Eq, Compare)

///|
/// 一元运算符
pub(all) enum UnaryOp {
  Not
  Neg
} derive(Eq, Compare)

///|
/// 值
pub(all) enum Value {
  Int(Int)
  Float(Double)
  String(String)
  Bool(Bool)
  Null
} derive(Eq, Compare)

///|
/// 赋值（用于 UPDATE SET）
pub(all) struct Assignment {
  column : String
  value : Expression
} derive(Eq, Compare)

///|
/// ORDER BY 子句
pub(all) struct OrderBy {
  column : String
  direction : OrderDirection
} derive(Eq, Compare)

///|
/// 排序方向
pub(all) enum OrderDirection {
  Asc
  Desc
} derive(Eq, Compare)
