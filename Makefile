CC      := gcc
CFLAGS  := -std=c11 -O2 -Wall -Wextra -Wpedantic -Iinclude
LDFLAGS :=

BIN_DIR := build
OBJ_DIR := build/obj

APP     := $(BIN_DIR)/rates
APP_SRCS := src/main.c src/curve.c src/interp.c src/daycount.c src/io_csv.c src/bond.c src/portfolio.c src/error.c
APP_OBJS := $(APP_SRCS:%.c=$(OBJ_DIR)/%.o)

TESTS   := $(BIN_DIR)/test_curve $(BIN_DIR)/test_bond $(BIN_DIR)/test_portfolio

.PHONY: all clean test dirs

all: dirs $(APP)

dirs:
	@mkdir -p $(OBJ_DIR)/src $(OBJ_DIR)/tests $(BIN_DIR)

$(OBJ_DIR)/%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

$(APP): $(APP_OBJS)
	$(CC) $(CFLAGS) $^ -o $@ $(LDFLAGS)

# --- tests ---
$(BIN_DIR)/test_curve: $(OBJ_DIR)/tests/test_curve.o $(filter-out $(OBJ_DIR)/src/main.o,$(APP_OBJS))
	$(CC) $(CFLAGS) $^ -o $@ $(LDFLAGS)

$(BIN_DIR)/test_bond: $(OBJ_DIR)/tests/test_bond.o $(filter-out $(OBJ_DIR)/src/main.o,$(APP_OBJS))
	$(CC) $(CFLAGS) $^ -o $@ $(LDFLAGS)

$(BIN_DIR)/test_portfolio: $(OBJ_DIR)/tests/test_portfolio.o $(filter-out $(OBJ_DIR)/src/main.o,$(APP_OBJS))
	$(CC) $(CFLAGS) $^ -o $@ $(LDFLAGS)

test: all $(TESTS)
	./$(BIN_DIR)/test_curve
	./$(BIN_DIR)/test_bond
	./$(BIN_DIR)/test_portfolio

clean:
	rm -rf build
