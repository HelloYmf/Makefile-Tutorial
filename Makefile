CC = gcc
CFLAGS = -Wall -Wextra -g
DEFS := \
    -D KH_AGENT_UUID='"$(KH_AGENT_UUID)"' \
 	-D KH_HARDWARE_BREAKPOINT_BYPASS_DOTNET=${KH_HARDWARE_BREAKPOINT_BYPASS_DOTNET} \

# Source directory
SRCDIR = src

# Output directory
BUILDDIR = build

# Find C source files recursively
SOURCES = $(shell find $(SRCDIR) -type f -name '*.c')

# Generate object file names based on source file names
OBJECTS = $(patsubst $(SRCDIR)/%.c,$(BUILDDIR)/%.o,$(SOURCES))

# Main target
TARGET = calculator

.PHONY: all clean

all: $(BUILDDIR)/$(TARGET)

$(BUILDDIR)/$(TARGET): $(OBJECTS)
	$(CC) $^ -o $@

# Compile each source file
$(BUILDDIR)/%.o : $(SRCDIR)/%.c
	@mkdir -p $(@D)
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -rf $(BUILDDIR)