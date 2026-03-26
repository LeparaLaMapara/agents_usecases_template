#!/bin/bash
# Claude Autonomous Development Template — Setup Script
#
# Usage:
#   1. Copy this template folder into your project root
#   2. Run: bash setup.sh
#   3. Fill in problem_statement.md
#   4. Customize CLAUDE.md for your stack
#   5. Run Claude Code and type: /lets-go

set -e

echo "=== Claude Autonomous Development Template ==="
echo ""

# Step 1: Copy hook settings
if [ ! -f ".claude/settings.local.json" ]; then
  if [ -f ".claude/settings.local.json.example" ]; then
    cp ".claude/settings.local.json.example" ".claude/settings.local.json"
    echo "✓ Created .claude/settings.local.json (pre-commit security hook enabled)"
  fi
else
  echo "⊘ .claude/settings.local.json already exists (skipped)"
fi

# Step 2: Ensure .gitignore excludes settings.local.json
if [ -f ".gitignore" ]; then
  if ! grep -q "settings.local.json" .gitignore; then
    echo "" >> .gitignore
    echo "# Claude Code local settings (contains personal config)" >> .gitignore
    echo ".claude/settings.local.json" >> .gitignore
    echo "✓ Added .claude/settings.local.json to .gitignore"
  fi
else
  echo ".claude/settings.local.json" > .gitignore
  echo "✓ Created .gitignore"
fi

# Step 3: Check required files
echo ""
echo "=== Checklist ==="

check_file() {
  if [ -f "$1" ]; then
    echo "  ✓ $1"
  else
    echo "  ✗ $1 (MISSING — create this file)"
  fi
}

check_file "problem_statement.md"
check_file "CLAUDE.md"
check_file "docs/strategy.md"
check_file "docs/security.md"
check_file "MEMORY.md"
check_file ".claude/commands/lets-go.md"
check_file ".claude/commands/security-review.md"

echo ""
echo "=== Next Steps ==="
echo "1. Fill in problem_statement.md with your project description"
echo "2. Customize CLAUDE.md with your architecture rules"
echo "3. Customize docs/strategy.md with your roadmap levels"
echo "4. Create process docs in docs/processes/ for major features"
echo "5. Create tasks in docs/tasks/todo/ for known work items"
echo "6. Open Claude Code and run: /lets-go"
echo ""
echo "Done! 🚀"
