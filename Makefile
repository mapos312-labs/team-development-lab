CC       ?= cc
CFLAGS   ?= -std=c11 -Wall -Wextra -Werror -O2
BUILD    := build

.PHONY: all test clean

all: $(BUILD)/mission-control

$(BUILD)/mission-control: src/main.c src/telemetry.c src/telemetry.h | $(BUILD)
	$(CC) $(CFLAGS) -o $@ src/main.c src/telemetry.c

$(BUILD)/test_telemetry: tests/test_telemetry.c src/telemetry.c src/telemetry.h | $(BUILD)
	$(CC) $(CFLAGS) -o $@ tests/test_telemetry.c src/telemetry.c

$(BUILD):
	mkdir -p $@

test: $(BUILD)/test_telemetry
	./$(BUILD)/test_telemetry

clean:
	rm -rf $(BUILD)
