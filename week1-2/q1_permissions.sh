
#!/bin/bash

echo "===== FILE PERMISSIONS AND OWNERSHIP ====="

# Create a sample file
touch sample.txt
echo "Welcome to Linux permissions" > sample.txt

# 1. ls -l - Display file permissions
echo "1. Original file permissions:"
ls -l sample.txt

# 2. chmod symbolic method
echo "2. Changing permissions using symbolic method:"
chmod u+x sample.txt
ls -l sample.txt

# Give group read and write permissions
chmod g+rw sample.txt
ls -l sample.txt

# 3. chmod octal method
echo "3. Changing permissions using octal method:"
chmod 754 sample.txt
ls -l sample.txt

# 4. umask - Display default permission mask
echo "4. Current umask:"
umask

# Set umask
echo "5. Setting umask:"
umask 022
echo "New umask:"
umask

# Create another file to check default permissions
touch newfile.txt
echo "6. New file permissions:"
ls -l newfile.txt

# 5. chown - Change file ownership
echo "7. Changing file ownership:"
sudo chown "$USER":"$(id -gn)" sample.txt
ls -l sample.txt

echo "===== Q1 COMPLETED ====="
