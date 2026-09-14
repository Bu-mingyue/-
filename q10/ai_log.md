## 核心提示词
修改 greetlab.cli.main 函数，当 --name 参数只包含空白字符（空格、制表符等）时，以 SystemExit(2) 退出。

## 智能体改动
在 cli.py 的 main 函数中添加了空白字符检测：使用 a.name.strip() == "" 判断，如果是则调用 sys.exit(2) 退出。同时导入了 sys 模块。

## 人工验证
1. 运行测试：pytest tests/test_cli.py -v ✅ 通过
2. 手动测试：sdt-greet --name "   " 无输出，退出码为 2 ✅S

## 测试命令
pytest tests/test_cli.py -v
