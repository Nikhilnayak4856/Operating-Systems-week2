
#include <stdio.h>
#include <unistd.h>
#include <stdlib.h>
#include <sys/wait.h>

int main() {
    pid_t pid;

    printf("Parent Process Started\n");
    printf("Parent PID: %d\n", getpid());

    pid = fork();

    if (pid < 0) {
        printf("Fork Failed\n");
        return 1;
    }

    else if (pid == 0) {
        printf("\nChild Process Created\n");
        printf("Child PID: %d\n", getpid());
        printf("Parent PID: %d\n", getppid());

        printf("\nExecuting ls command:\n");

        execlp("ls", "ls", "-l", NULL);

        perror("exec failed");
        exit(1);
    }

    else {
        wait(NULL);

        printf("\nParent Process Resumed\n");
        printf("Parent PID: %d\n", getpid());
        printf("Child PID: %d\n", pid);
        printf("Child Process Completed\n");
    }

    return 0;
}
