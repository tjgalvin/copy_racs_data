#!/bin/bash

echo "Will copy data"

module load rclone

DATA="sbids_to_copy.txt"
echo "Will copy $(wc -l $DATA) sbids"


cat $DATA | xargs -P 4 -I{} rclone copy -P setonix:/askapbuffer/scott/askap-scheduling-blocks/{} ./{}/


