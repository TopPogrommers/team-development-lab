CC ?= cc
CFLAGS ?= -std=c11 -Wall -Wextra -Werror -O2
TARGET := hello
SRCS := src/main.c src/hello.c

.PHONY: all test clean

all: $(TARGET)

$(TARGET): $(SRCS)
	$(CC) $(CFLAGS) -o $@ $(SRCS)

test: $(TARGET)
	./tests/run_tests.sh

clean:
	rm -f $(TARGET)
