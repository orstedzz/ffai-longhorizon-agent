#!/bin/bash
# FFAI Long-Horizon Tasks Agent Runner
# Launches ccxiex (Claude Code + Codex) on pending tasks

set -e

TASKS_DIR="./tasks"
LOGS_DIR="./logs"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

mkdir -p "$LOGS_DIR"

echo "=== FFAI Long-Horizon Agent Started at $TIMESTAMP ==="

for task in "$TASKS_DIR"/pending/*.md; do
    [ -f "$task" ] || continue
    task_name=$(basename "$task" .md)
    
    echo "[$TIMESTAMP] Processing task: $task_name"
    
    # Move to active
    cp "$task" "$TASKS_DIR/active/${task_name}_${TIMESTAMP}.md"
    
    # Run Claude Code / Codex on the task
    # claude --agent "$task" 2>&1 | tee "$LOGS_DIR/${task_name}_${TIMESTAMP}.log"
    
    echo "[$TIMESTAMP] Task $task_name completed"
    
    # Move to completed
    mv "$TASKS_DIR/active/${task_name}_${TIMESTAMP}.md" "$TASKS_DIR/completed/"
    mv "$task" "$TASKS_DIR/completed/${task_name}.orig.md"
done

echo "=== All tasks processed ==="
