#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: sehaj_jain
# Course: Open Source Software

echo "--------------------------------------------------"
echo "Answer three questions to generate your manifesto."
echo "--------------------------------------------------"

# read for user input [cite: 188, 193]
read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

DATE=$(date +'%d %B %Y')
USER=$(whoami)
OUTPUT="manifesto_${USER}.txt"

# Compose paragraph and write to file using > [cite: 186, 188, 200]
{
    echo "OPEN SOURCE MANIFESTO"
    echo "Created by: $USER on $DATE"
    echo "------------------------------------------"
    echo "I believe in the power of $TOOL. To me, software freedom "
    echo "is defined by $FREEDOM. Because of these values, I commit "
    echo "to building $BUILD and sharing it with the global community."
} > "$OUTPUT"

echo "--------------------------------------------------"
echo "Manifesto saved to $OUTPUT"
echo "Reading your manifesto contents below:"
echo "--------------------------------------------------"
cat "$OUTPUT"
