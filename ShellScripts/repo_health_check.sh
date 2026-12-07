#!/usr/bin/env bash
# Q2 - CO2: Automated Portfolio Structure & File Audit Script

TARGET_DIR="${1:-$HOME/DeveloperPortfolio}"
LOG_FILE="$TARGET_DIR/ShellScripts/audit.log"

echo "[$(date '+%Y-%m-%d %H:%M:%S')] Starting audit on $TARGET_DIR" | tee "$LOG_FILE"

if [ ! -d "$TARGET_DIR" ]; then
    echo "ERROR: Directory $TARGET_DIR not found." | tee -a "$LOG_FILE"
    exit 1
fi

REQUIRED_DIRS=("Linux" "ShellScripts" "API" "Portfolio" "Screenshots")

for dir in "${REQUIRED_DIRS[@]}"; do
    if [ -d "$TARGET_DIR/$dir" ]; then
        file_count=$(find "$TARGET_DIR/$dir" -maxdepth 1 -type f | wc -l | tr -d ' ')
        echo "[PASS] $dir/ exists ($file_count file(s))" | tee -a "$LOG_FILE"
    else
        echo "[FAIL] $dir/ is missing!" | tee -a "$LOG_FILE"
    fi
done

echo "Audit completed successfully." | tee -a "$LOG_FILE"
