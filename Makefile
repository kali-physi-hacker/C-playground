# C Playground Makefile
# Usage:
# 	make			-> build app
# 	make run		-> run app
# 	make test		-> build + run tests
# 	make clean 		-> remove build artifacts 
# 	make sanitize 	-> build with sanitizers and run 
# 	make release 	-> optimized build 


CC ?= cc

APP_NAME := app
TEST_NAME := test_runner

SRC_DIR := src
INC_DIR := include
TST_DIR := tests
BLD_DIR := build
BIN_DIR := bin

CSTD := -std=c11
WARN := -Wall -Wextra -Wpedantic -Wshadow -Wconversion 
DBG := -O0 -g3
REL := -O2 -DNDEBUG

INCS := -I$(INC_DIR)

APP_SRCS := $(SRC_DIR)/main.c $(SRC_DIR)/utils.c
TEST_SRCS := $(TST_DIR)/test_runner.c $(SRC_DIR)/utils.c

APP_OBJS := $(patsubst %.c,$(BLD_DIR)/%.o,$(APP_SRCS))
TEST_OBJS := $(patsubst %.c,$(BLD_DIR)/%.o,$(TEST_SRCS))

APP_BIN := $(BIN_DIR)/$(APP_NAME)
TEST_BIN := $(BIN_DIR)/$(TEST_NAME)

.PHONY: all run test clean sanitize release dirs 

all: dirs $(APP_BIN)
dirs:
	@mkdir -p $(BLD_DIR)/$(SRC_DIR) $(BLD_DIR)/$(TST_DIR) $(BIN_DIR)

$(BLD_DIR)/%.o: %.c
	$(CC) $(CSTD) $(WARN) $(DBG) $(INCS) -c $< -o $@

$(APP_BIN): $(APP_OBJS)
	$(CC) $(APP_OBJS) -o $@

$(TEST_BIN): $(TEST_OBJS)
	$(CC) $(TEST_OBJS) -o $@

run: all
	$(APP_BIN)

test: dirs $(TEST_BIN)
	$(TEST_BIN)

sanitize: DBG += -fsanitize=address,undefined -fno-omit-frame-pointer
sanitize: clean dirs 
	$(CC) -std=c11 $(WARN) $(DBG) $(INCS) $(APP_SRCS) -o $(APP_BIN)
	$(APP_BIN)
	$(CC) -std=c11 $(WARN) $(DBG) $(INCS) $(TEST_SRCS) -o $(TEST_BIN)
	$(TEST_BIN)

release: clean dirs
	$(CC) $(CSTD) $(WARN) $(REL) $(INCS) $(APP_SRCS) -o $(APP_BIN)

clean: 
	rm -rf $(BLD_DIR) $(BIN_DIR)

