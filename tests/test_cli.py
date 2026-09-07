import pytest
from greetlab.cli import main
import sys

def test_blank_name_exits_with_2():
    """当 name 只含空白字符时，应以 SystemExit(2) 结束"""
    sys.argv = ["cli.py", "--name", "   "]  # 只含空格
    try:
        main()
    except SystemExit as e:
        assert e.code == 2
    else:
        assert False, "Expected SystemExit(2) but no exception was raised"
