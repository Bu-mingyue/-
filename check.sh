#!/bin/bash
set -e

echo "Ruff Format Check"
ruff format --check .

echo ""
echo "Ruff Check"
ruff check .

echo ""
echo "Pytest "
pytest tests/test_cli.py -v

echo ""
echo "All checks passed"
