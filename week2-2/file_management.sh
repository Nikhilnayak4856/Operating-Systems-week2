
#!/bin/bash

SOURCE="files"
BACKUP="backup"
COUNT=0

echo "FILE MANAGEMENT"

if [ -d "$SOURCE" ]; then

    mkdir -p "$BACKUP"

    for FILE in "$SOURCE"/*.txt
    do
        if [ -f "$FILE" ]; then
            cp "$FILE" "$BACKUP/"
            echo "Copied: $FILE"
            COUNT=$((COUNT + 1))
        fi
    done

    echo "Total files copied: $COUNT"

else
    echo "Source folder does not exist."
fi

echo "FILE MANAGEMENT COMPLETED"
