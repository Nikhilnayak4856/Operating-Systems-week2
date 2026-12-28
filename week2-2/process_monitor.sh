
#!/bin/bash

echo "PROCESS MONITORING"

echo "1. Running Processes:"
ps -ef | head -10

echo "2. Top Processes:"
top -b -n 1 | head -10

echo "3. Starting Background Process:"
sleep 300 &
PID=$!

echo "Process ID: $PID"

echo "4. Checking Process:"
ps -p $PID

echo "5. Killing Process:"
kill $PID

echo "Process Terminated"

echo "PROCESS COMPLETED"
