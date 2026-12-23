#!/bin/sh
set -eu

actual=$(./hello)
expected="Hello, World!"

if [ "$actual" != "$expected" ]; then
    echo "FAIL: expected '$expected', received '$actual'" >&2
    exit 1
fi

actual=$(./hello --version)
expected="hello 1.0.0"

if [ "$actual" != "$expected" ]; then
    echo "FAIL: expected '$expected', received '$actual'" >&2
    exit 1
fi

actual=$(./hello --tt i w --version orwa)
expected="hello 1.0.0"

if [ "$actual" != "$expected" ]; then
    echo "FAIL: expected '$expected', received '$actual'" >&2
    exit 1
fi

actual=$(./hello --tt wafe ta wrwag)
expected="Hello, World!"

if [ "$actual" != "$expected" ]; then
    echo "FAIL: expected '$expected', received '$actual'" >&2
    exit 1
fi


actual=$(./hello --greet)
expected="Hello, friend, have a nice day!"

if [ "$actual" != "$expected" ]; then
    echo "FAIL: expected '$expected', received '$actual'" >&2
    exit 1
fi

actual=$(./hello --help)
expected="$(printf '%s\n%s' '--version - shows the version' '--greet - give you a friendly greet')"

if [ "$actual" != "$expected" ]; then
    echo "FAIL: expected '$expected', received '$actual'" >&2
    exit 1
fi

echo "OK, all tests passed"
