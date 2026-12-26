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

test: $(BUILD)/test_telemetry $(BUILD)/mission-control
	./$(BUILD)/test_telemetry
	./$(BUILD)/mission-control --help > $(BUILD)/help.txt
	grep -Fq "Usage:" $(BUILD)/help.txt
	grep -Fq "Oxygen: percent (%)" $(BUILD)/help.txt
	grep -Fq "Reactor temperature: Celsius (C)" $(BUILD)/help.txt
	grep -Fq "Example: ./build/mission-control 22 42" $(BUILD)/help.txt

clean:
	rm -rf $(BUILD)
