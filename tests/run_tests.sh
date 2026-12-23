#!/bin/sh
set -eu

actual=$(./hello)
expected="Hello, World!"

if [ "$actual" != "$expected" ]; then
    echo "FAIL: expected '$expected', received '$actual'" >&2
    exit 1
fi

echo "OK, all tests passed"