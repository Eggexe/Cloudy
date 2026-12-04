CC       := gcc
TARGET   := cloudy
BUILD    := build

CFLAGS   := -std=c99 -Wall -Wextra -Wfloat-equal -Wundef -Wshadow -Wpointer-arith \
            -Wcast-align -Wstrict-prototypes -Wstrict-overflow=4 -Wwrite-strings \
            -Waggregate-return -Wcast-qual -Wswitch-default -Wswitch-enum \
            -Wconversion -Wunreachable-code \
            -I. -Iinclude -I/usr/include/SDL2 -D_GNU_SOURCE=1 -D_REENTRANT \
            -g -fsanitize=address -fsanitize=undefined
LIBFLAGS := -L/usr/lib -lSDL2 -lSDL2_ttf -fsanitize=address -fsanitize=undefined

SRCS     := $(wildcard *.c) $(wildcard Cloudy/*/*.c)
OBJS     := $(SRCS:%.c=$(BUILD)/%.o)
DEPS     := $(OBJS:.o=.d)

.PHONY: all clean

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(OBJS) -o $@ $(LIBFLAGS)

$(BUILD)/%.o: %.c
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -MMD -MP -c $< -o $@

clean:
	rm -rf $(BUILD) $(TARGET)

-include $(DEPS)
