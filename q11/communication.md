# Issue: CLI 工具对空字符串 --name 参数未正确处理

**环境:**

- OS: Windows 10/11（待确认 Linux/macOS）
- 分支: 当前主分支 HEAD
- Python: 3.14.5

**复现命令:**

```bash
sdt-greet --name " "
```

**期望结果:**

- 输出错误提示 "Error: name cannot be empty"
- 退出码为 1（表示失败）

**实际结果:**

- 输出 "Hello, !"
- 退出码为 0（表示成功）

**影响:**

用户无法区分有效输入和空输入，可能导致下游脚本误判执行状态。

---

# Commit Message

```
fix: validate --name argument to reject empty strings

The CLI tool currently accepts whitespace-only strings as valid names,
outputting "Hello, !" and exiting with code 0.

Add a validation check: strip whitespace, reject empty input,
print error message, and exit with code 1.

Affected: src/cli.py
```

---

# Review Comment

**File:** `src/cli.py: L42-L45`

**Problem:**

Empty string `" "` is treated as truthy and passed through:

```python
name = args.name or "World"  # " " is truthy, bypasses check
```

**Risk:**

Silent failure + exit code 0 may cause CI/CD pipelines to misinterpret
successful execution.

**Suggestion:**

Use `.strip()` before validation:

```python
name = args.name.strip()
if not name:
    print("Error: name cannot be empty")
    sys.exit(1)
```

**Priority:** `Blocking` — must fix before merge.

