// Written by Nishant (nishujangra.dev)
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main(void)
{
    char *args[] = {"date", NULL};

    if (setuid(0) != 0) {
        perror("setuid");
        return 1;
    }

    execvp("date", args);

    perror("execvp");
    return 1;
}