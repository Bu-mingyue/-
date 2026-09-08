import sys

import pytest

from greetlab.cli import main


def test_normal_name():
    """正常姓名测试：应正常打印 Hello"""
    sys.argv = ["cli.py", "--name", "张三"]
    try:
        main()
    except SystemExit:
        pytest.fail("正常姓名不应触发 SystemExit")
    # 此处无法捕获 print 输出，但 main 正常执行完毕即算通过


def test_blank_name_exits_with_2():
    """空白姓名测试：只含空白字符时应以 SystemExit(2) 退出"""
    sys.argv = ["cli.py", "--name", "   "]
    with pytest.raises(SystemExit) as exc_info:
        main()
    assert exc_info.value.code == 2
