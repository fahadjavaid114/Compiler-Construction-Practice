FLEX ?= flex
CC ?= cc
CFLAGS ?= -O2 -Wall -Wextra
PYTHON ?= python3
BUILD := build
TARGETS := $(addprefix $(BUILD)/,q2 q3 q4 token-categories basic-lexer)

.PHONY: all test clean
all: $(TARGETS)

$(BUILD):
	mkdir -p $@

$(BUILD)/q2.c: assignment-01/Q2/q2.l | $(BUILD)
	$(FLEX) -o $@ $<
$(BUILD)/q3.c: assignment-01/Q3/q3.l | $(BUILD)
	$(FLEX) -o $@ $<
$(BUILD)/q4.c: assignment-01/Q4/q4.l | $(BUILD)
	$(FLEX) -o $@ $<
$(BUILD)/token-categories.c: assignment-03/token-categories.l | $(BUILD)
	$(FLEX) -o $@ $<
$(BUILD)/basic-lexer.c: class-participation/basic-lexer.l | $(BUILD)
	$(FLEX) -o $@ $<

$(BUILD)/%: $(BUILD)/%.c
	$(CC) $(CFLAGS) -o $@ $<

test: all
	$(PYTHON) tests/test_lexers.py

clean:
	rm -f $(TARGETS) $(addsuffix .c,$(TARGETS))
