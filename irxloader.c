#include <kernel.h>
#include <loadfile.h>

int main(int argc, const char *argv[]) {
	SifLoadModule(argv[1], 0, NULL);
	SleepThread();
}
