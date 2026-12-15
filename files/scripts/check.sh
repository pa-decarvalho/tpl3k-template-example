#!/bin/sh
# tpl3k replaces this file at each update: put your own checks in another one.
set -eu
ruff check
PYTHONPATH=src python -m unittest discover tests
