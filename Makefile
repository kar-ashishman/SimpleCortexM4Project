CC := arm-none-eabi-gcc
CPU = cortex-m4
STD = gnu11
OPT = 0
CFLAGS := -mcpu=$(CPU) -std=$(STD) -mthumb -std=gnu11 -Wall -Wextra -O$(OPT)
LDFLAGS := -nostdlib -T stm32f446re.ld -Wl,-Map=stm32f446re.map
OBJCOPY := arm-none-eabi-objcopy

SRCDIR := app hal
SRC := $(foreach dir,$(SRCDIR),$(wildcard $(dir)/source/*.c))
BUILTOBJ = $(foreach dir,$(SRCDIR),$(wildcard $(dir)/source/*.o))
OBJ := $(patsubst %.c,%.o,$(SRC))
INCLUDES := $(patsubst %,-I%/public/,$(SRCDIR))
CLEANCMD = $(foreach dir,$(SRCDIR),$(dir)\source\*.o, ) 

all: stm32f446re.elf
	$(OBJCOPY) -O ihex stm32f446re.elf stm32f446re.hex
	@echo "Build complete."

stm32f446re.elf: $(OBJ)
	$(CC) $(LDFLAGS) -o $@ $^

%.o : %.c
	$(CC) $(CFLAGS) $(INCLUDES) -o $@ -c $<

.PHONY : clean
clean:
	-del *.elf *.map *.hex
	-del $(CLEANCMD)
