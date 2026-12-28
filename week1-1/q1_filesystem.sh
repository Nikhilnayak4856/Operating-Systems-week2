
#!/bin/bash

echo "===== LINUX FILE SYSTEM COMMANDS ====="

# 1. pwd - Display current directory
echo "1. Current Directory:"
pwd

# 2. ls - List files and directories
echo "2. List Files:"
ls

# 3. mkdir - Create directory
echo "3. Creating directory:"
mkdir -p demo

# 4. cd - Change directory
echo "4. Changing directory:"
cd demo
pwd

# 5. touch - Create files
echo "5. Creating files:"
touch file1.txt file2.txt

# 6. cat - Write and display file contents
echo "Hello Linux Commands" > file1.txt
echo "This is a second file" > file2.txt

echo "6. Display file:"
cat file1.txt

# 7. cp - Copy a file
echo "7. Copying file:"
cp file1.txt copy.txt
ls

# 8. mv - Rename or move a file
echo "8. Renaming file:"
mv copy.txt renamed.txt
ls

# 9. head - Display first lines
echo "9. First lines:"
head -n 5 file1.txt

# 10. tail - Display last lines
echo "10. Last lines:"
tail -n 5 file1.txt

# 11. more - Display file page by page
echo "11. More command:"
more file2.txt

# 12. rmdir - Remove empty directory
echo "12. Removing empty directory:"
mkdir emptydir
rmdir emptydir

# 13. rm - Delete files
echo "13. Deleting files:"
rm file2.txt renamed.txt

# 14. cd - Return to parent directory
cd ..

# 15. ls - List final directory
echo "15. Final directory contents:"
ls demo

# 16. man - Display command manual
echo "16. Manual for ls:"
man ls | head -n 10

echo "===== Q1 COMPLETED ====="
