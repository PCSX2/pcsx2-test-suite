EE_BIN = irxloader.elf
EE_OBJS = irxloader.o
EE_LDFLAGS = -s
NEWLIB_NANO = 1

all: $(EE_BIN)

clean:
	rm -f $(EE_BIN) $(EE_OBJS)

include $(PS2SDK)/samples/Makefile.pref
include $(PS2SDK)/samples/Makefile.eeglobal
