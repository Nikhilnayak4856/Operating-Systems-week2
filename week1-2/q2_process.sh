
#!/bin/bash

echo "===== PROCESS MONITORING ====="

# 1. ps - Display running processes
echo "1. Running Processes:"
ps

# 2. top - Display process information
echo "2. Process Monitoring:"
top -b -n 1 | head -n 10

# 3. File management using variables
echo "===== FILE MANAGEMENT AUTOMATION ====="

SOURCE="files"
BACKUP="backup"

# Create directories
mkdir -p "$SOURCE"
mkdir -p "$BACKUP"

# Create sample files
touch "$SOURCE/file1.txt"
touch "$SOURCE/file2.txt"
touch "$SOURCE/file3.txt"

echo "Hello Linux" > "$SOURCE/file1.txt"
echo "Operating Systems" > "$SOURCE/file2.txt"
echo "Shell Scripting" > "$SOURCE/file3.txt"

# 4. Condition
if [ -d "$SOURCE" ]; then
    echo "Source directory exists"
else
    echo "Source directory does not exist"
    exit 1
fi

# 5. Loop - Copy all text files
echo "Copying files into backup directory:"

for file in "$SOURCE"/*.txt
do
    if [ -f "$file" ]; then
        cp "$file" "$BACKUP/"
        echo "Copied: $file"
    fi
done

# 6. Display backup files
echo "Backup files:"
ls "$BACKUP"

echo "===== FILE MANAGEMENT COMPLETED ====="
