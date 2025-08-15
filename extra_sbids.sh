#!/bin/bash

DATA="fields_mid2.csv"
OUT="sbids.txt"

cat "$DATA" | cut -d ',' -f4 > "$OUT".tmp
cat "$DATA" | cut -d ',' -f6 >> "$OUT".tmp

cat "$OUT".tmp | sort | uniq > "$OUT"
rm "$OUT".tmp

echo "Hace written $(wc -l $OUT) lines"

ARCHIVE="/datastore/gal16b/racs_mid2/tim_copy"
COPY="sbids_to_copy.txt"

echo "" >> "$COPY"
for i in $(cat $OUT)
do
    if [[ ! -e "$ARCHIVE/${i}.tar" ]]
    then
        echo "Adding $i"
	echo $i >> $COPY
    fi
done




