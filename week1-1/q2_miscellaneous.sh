
#!/bin/bash

echo "===== MISCELLANEOUS LINUX COMMANDS ====="

# 1. date - Display current date and time
echo "1. Current Date and Time:"
date

# 2. cal - Display calendar
echo "2. Calendar:"
cal

# 3. who - Display logged-in users
echo "3. Logged-in Users:"
who

# 4. whoami - Display current username
echo "4. Current User:"
whoami

# 5. echo - Display message
echo "5. Echo Command:"
echo "Welcome to Linux Operating System"

# 6. wc - Count lines, words and characters
echo "6. Word Count:"
echo "Linux is easy to learn" > sample.txt
wc sample.txt

# 7. sort - Sort file contents
echo "7. Sort Command:"
printf "Mango\nApple\nBanana\n" > fruits.txt
sort fruits.txt

# 8. grep - Search text
echo "8. Grep Command:"
grep "Linux" sample.txt

# 9. find - Search for files
echo "9. Find Command:"
find . -name "*.txt"

# 10. Output redirection using >
echo "10. Redirection using >:"
date > date.txt
cat date.txt

# 11. Append using >>
echo "11. Append using >>:"
echo "Second line added" >> date.txt
cat date.txt

# 12. Pipe using |
echo "12. Pipe Command:"
cat fruits.txt | sort

# 13. Combining commands using pipe
echo "13. Grep with pipe:"
cat sample.txt | grep "Linux"

echo "===== Q2 COMPLETED ====="
