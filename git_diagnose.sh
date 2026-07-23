#!/bin/bash
# ============================================
# GIT REPO DIAGNOSTIC SCRIPT
# ============================================

echo "=========================================="
echo "🗂️  REPOSITORY OVERVIEW"
echo "=========================================="
echo ""

echo "📁 Repository Path:"
pwd

echo ""
echo "📊 Git Status:"
git status

echo ""
echo "=========================================="
echo "🔀 BRANCHES"
echo "=========================================="
echo ""

echo "Local Branches:"
git branch -a

echo ""
echo "Current Branch:"
git branch --show-current

echo ""
echo "=========================================="
echo "📜 COMMIT HISTORY"
echo "=========================================="
echo ""

echo "Last 15 commits (all branches):"
git log --all --oneline --graph --decorate -15

echo ""
echo "Commits on current branch:"
git log --oneline -10

echo ""
echo "Commits on main:"
git log main --oneline -10

echo ""
echo "=========================================="
echo "🔗 REMOTES"
echo "=========================================="
echo ""

echo "Remote URLs:"
git remote -v

echo ""
echo "Remote Branches Tracking:"
git branch -vv

echo ""
echo "=========================================="
echo "⚠️  DIVERGENCE & MERGE STATUS"
echo "=========================================="
echo ""

echo "Ahead/Behind current branch vs origin:"
git rev-list --left-right --count HEAD...origin/$(git branch --show-current) 2>/dev/null || echo "No tracking set"

echo ""
echo "Unmerged branches (not in main):"
git branch --no-merged main 2>/dev/null || echo "Could not check"

echo ""
echo "Merged branches (already in main):"
git branch --merged main 2>/dev/null || echo "Could not check"

echo ""
echo "=========================================="
echo "📝 STASHES & WORK IN PROGRESS"
echo "=========================================="
echo ""

echo "Stashes:"
git stash list

echo ""
echo "Untracked files:"
git ls-files --others --exclude-standard

echo ""
echo "Modified files (not staged):"
git diff --name-only

echo ""
echo "Staged files (ready to commit):"
git diff --cached --name-only

echo ""
echo "=========================================="
echo "🔍 POTENTIAL ISSUES"
echo "=========================================="
echo ""

echo "1. Merge conflicts (if any):"
git diff --check

echo ""
echo "2. Config issues:"
echo "   User name:  $(git config user.name || echo 'NOT SET ❌')"
echo "   User email: $(git config user.email || echo 'NOT SET ❌')"
echo "   Editor:     $(git config core.editor || echo 'NOT SET ❌')"
echo "   Merge:      $(git config pull.rebase || echo 'NOT SET')"

echo ""
echo "=========================================="
echo "🌳 BRANCH GRAPH"
echo "=========================================="
echo ""

git log --all --oneline --graph --decorate --simplify-by-decoration -20

echo ""
echo "=========================================="
echo "✅ DIAGNOSTIC COMPLETE"
echo "=========================================="
