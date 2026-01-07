#include <stdio.h>
#include <stdlib.h>

int main(int argc, char *argv[]) {
    if (argc != 3) {
        printf("Usage: %s <file1> <file2>\n", argv[0]);
        return 1;
    }

    FILE *file1 = fopen(argv[1], "rb");
    if (file1 == NULL) {
        printf("Error opening file 1: %s\n", argv[1]);
        return 1;
    }

    FILE *file2 = fopen(argv[2], "rb");
    if (file2 == NULL) {
        printf("Error opening file 2: %s\n", argv[2]);
        fclose(file1);
        return 1;
    }

    int byte_count = 0;
    while (!feof(file2) && !feof(file1)) {
        unsigned char byte1 = fgetc(file1);
        unsigned char byte2 = fgetc(file2);
        byte_count++;

        if (byte1 != byte2) {
            printf("Files differ at byte %d: 0x%02X vs 0x%02X\n", 
                   byte_count, byte1, byte2);
            fclose(file1);
            fclose(file2);
            return 1;
        }
    }

    // Check if one file is longer
    if (!feof(file1) || !feof(file2)) {
        printf("Files have different lengths\n");
        fclose(file1);
        fclose(file2);
        return 1;
    }

    printf("Files are identical with %d bytes compared\n", byte_count - 1);
    fclose(file1);
    fclose(file2);
    return 0;
}
