
#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>

int main() {
    int source, destination;
    char buffer[100];
    int bytes;

    // Open source file
    source = open("input.txt", O_RDONLY);
    if (source < 0) {
        perror("Error opening source file");
        return 1;
    }

    // Create destination file
    destination = open("output.txt",
                       O_WRONLY | O_CREAT | O_TRUNC, 0644);

    if (destination < 0) {
        perror("Error opening destination file");
        close(source);
        return 1;
    }

    // Read and write contents
    while ((bytes = read(source, buffer, sizeof(buffer))) > 0) {
        int total = 0;

        while (total < bytes) {
            int written = write(destination, buffer + total,
                                bytes - total);

            if (written < 0) {
                perror("Error writing file");
                close(source);
                close(destination);
                return 1;
            }

            total += written;
        }
    }

    if (bytes < 0) {
        perror("Error reading file");
        close(source);
        close(destination);
        return 1;
    }

    // Close source file
    if (close(source) < 0) {
        perror("Error closing source file");
        close(destination);
        return 1;
    }

    // Close destination file
    if (close(destination) < 0) {
        perror("Error closing destination file");
        return 1;
    }

    printf("File copied successfully!\n");

    return 0;
}
