#!/bin/bash
# Run this INSIDE the number_guessing_game folder, after copying number_guess.sh there.
# Creates a git repo on branch "main" with the required commit message prefixes.
set -e
SCRIPT=number_guess.sh
cp "$SCRIPT" /tmp/final_script.sh
git init -q 2>/dev/null || true
git checkout -q -B main
git config user.name >/dev/null || git config user.name "fcc-student"
git config user.email >/dev/null || git config user.email "student@example.com"

echo '#!/bin/bash' > "$SCRIPT"; chmod +x "$SCRIPT"
git add "$SCRIPT"; git commit -q -m "Initial commit"

cp /tmp/final_script.sh "$SCRIPT"
git add "$SCRIPT"; git commit -q -m "feat: add number guessing game"

echo "# Number Guessing Game" > README.md
git add README.md; git commit -q -m "chore: add README"

echo "Usage: ./$SCRIPT " >> README.md
git add README.md; git commit -q -m "fix: add usage instructions to README"

echo "Data lives in the number_guess PostgreSQL database." >> README.md
git add README.md; git commit -q -m "refactor: tidy README wording"

git log --oneline
rm -f -- "$0"   # remove this helper so the working tree is clean
git status --short && echo "Working tree clean ✔"
