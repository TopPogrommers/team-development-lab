#include <stdio.h>
#include <string.h>
#include "hello.h"

int main(int argc, char *argv[]) {
    for (int i = 1; i < argc; i++){
	if (strcmp(argv[i], "--version") == 0){
		printf("hello %s\n", VERSION);
		return 0;
	}
	else if (strcmp(argv[i], "--greet") == 0){
		printf("Hello, friend, have a nice day!\n");
		return 0;
	}
	else if (strcmp(argv[i], "--help") == 0){
		printf("--version - shows the version\n--greet - give you a friendly greet\n");
		return 0;
	}
    }
    puts(greet());
    return 0;
}
