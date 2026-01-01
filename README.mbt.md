# SQL Parser

一个使用 [MoonBit 语言](https://www.moonbitlang.com/) 实现的 SQL 解析器，包含完整的词法分析器（Lexer）和语法分析器（Parser）。

[![License](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](LICENSE)
[![MoonBit](https://img.shields.io/badge/MoonBit-0.1.0-orange.svg)](https://www.moonbitlang.com/)

## ✨ 特性

- 🚀 **完整的 SQL 解析** - 支持 SELECT、INSERT、UPDATE、DELETE、CREATE TABLE 等语句
- 🔧 **递归下降解析器** - 使用递归下降算法实现语法分析
- ⚡ **高效词法分析** - 手写词法分析器，支持 SQL 关键字、运算符、字面量
- 🌳 **AST 生成** - 将 SQL 解析为抽象语法树（Abstract Syntax Tree）
- ✅ **全面测试** - 包含多个测试用例，覆盖各种 SQL 语句
- 📦 **模块化设计** - 清晰的分层架构（AST、Lexer、Parser）

## 📋 支持的 SQL 特性

### SELECT 语句
- ✅ 列选择：`SELECT id, name FROM users`
- ✅ 通配符：`SELECT * FROM users`
- ✅ WHERE 子句：`SELECT * FROM users WHERE age > 18`
- ✅ ORDER BY 子句：`SELECT * FROM users ORDER BY name ASC`
- ✅ LIMIT 子句：`SELECT * FROM users LIMIT 10`
- ✅ 表达式：支持比较运算符（=, !=, <, >, <=, >=）、逻辑运算符（AND, OR, NOT）、算术运算符（+, -, *, /）
- ✅ 值类型：整数、浮点数、字符串、布尔值、NULL

### 其他语句（AST 已定义，解析器待实现）
- 🔜 INSERT 语句
- 🔜 UPDATE 语句
- 🔜 DELETE 语句
- 🔜 CREATE TABLE 语句

## 🏗️ 项目结构

```
sql_parser/
├── src/
│   ├── lib/
│   │   ├── ast/              # 抽象语法树定义
│   │   │   ├── ast.mbt       # AST 数据结构
│   │   │   └── moon.pkg.json
│   │   ├── lexer/            # 词法分析器
│   │   │   ├── lexer.mbt     # 词法分析器实现
│   │   │   └── moon.pkg.json
│   │   └── parser/           # 语法分析器
│   │       ├── parser.mbt     # 递归下降解析器实现
│   │       └── moon.pkg.json
│   ├── main/                 # 主程序
│   │   ├── main.mbt
│   │   └── moon.pkg.json
│   └── test/                 # 测试文件
│       ├── parser_test.mbt   # 解析器测试
│       └── moon.pkg.json
├── moon.mod.json             # MoonBit 项目配置
├── LICENSE                   # Apache-2.0 许可证
└── README.md                 # 本文档
```

## 🚀 快速开始

### 前置要求

- [MoonBit CLI](https://www.moonbitlang.com/download/) - 安装 MoonBit 工具链

### 安装

```bash
# 克隆仓库
git clone <repository-url>
cd sql_parser

# 构建项目
moon build
```

### 基本使用

```moonbit

fn main {
  // 准备 SQL 字符串
  let sql = "SELECT id, name FROM users WHERE age > 18"
  
  // 第一步：词法分析
  let tokens = @lexer.tokenize(sql)
  
  // 第二步：语法分析
  match @parser.parse_sql_from_tokens(tokens) {
    Ok(stmt) => {
      match stmt {
        @ast.Statement::Select(select_stmt) => {
          println("解析成功！")
          println("列数: " + select_stmt.columns.length().to_string())
          match select_stmt.from {
            Some(table) => println("表名: " + table)
            None => ()
          }
        }
        _ => println("其他语句类型")
      }
    }
    Err(err) => println("解析错误: " + err.show())
  }
}
```

### 运行测试

```bash
# 运行所有测试
moon test

# 更新测试快照
moon test --update
```

### 运行主程序

```bash
moon run
```

## 📖 API 文档

### 词法分析器 (Lexer)

#### `tokenize(input: String) -> Array[Token]`

将 SQL 字符串转换为 token 列表。

```moonbit
let tokens = @lexer.tokenize("SELECT * FROM users")
```

### 语法分析器 (Parser)

#### `parse_sql_from_tokens(tokens: Array[Token]) -> Result[Statement, ParseError]`

从 token 列表解析 SQL 语句。

```moonbit
let tokens = @lexer.tokenize("SELECT id FROM users")
match @parser.parse_sql_from_tokens(tokens) {
  Ok(stmt) => println("解析成功")
  Err(err) => println("解析失败: " + err.show())
}
```

#### `parse_select(tokens: Array[Token]) -> Result[SelectStmt, ParseError]`

解析 SELECT 语句。

```moonbit
let tokens = @lexer.tokenize("SELECT id, name FROM users WHERE age > 18")
match @parser.parse_select(tokens) {
  Ok(stmt) => {
    // 使用 stmt.columns, stmt.from, stmt.where_clause 等
  }
  Err(err) => println("解析失败")
}
```

## 🧪 测试

项目包含多个测试用例：

```bash
# 运行测试
moon test

# 查看测试覆盖率
moon coverage analyze > uncovered.log
```

## 📝 开发

### 代码格式化

```bash
moon fmt
```

### 类型检查

```bash
moon check
```

### 更新接口文件

```bash
moon info
```

## 📄 许可证

本项目采用 [Apache-2.0](LICENSE) 许可证。

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📚 参考

- [MoonBit 官方文档](https://docs.moonbitlang.com/)
- [SQL 语法参考](https://www.w3schools.com/sql/)
