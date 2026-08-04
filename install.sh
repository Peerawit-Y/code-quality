#!/usr/bin/env bash
# Installation script for Antigravity Custom Skills (unit-testing & security-audit)

set -e

SKILLS_DIR="$HOME/.gemini/config/skills"

echo "🚀 Installing Antigravity Custom Skills to $SKILLS_DIR..."

mkdir -p "$SKILLS_DIR/unit-testing"
mkdir -p "$SKILLS_DIR/security-audit"

cp -rf skills/unit-testing/* "$SKILLS_DIR/unit-testing/" 2>/dev/null || true
cp -rf skills/security-audit/* "$SKILLS_DIR/security-audit/" 2>/dev/null || true

echo "✅ Custom skills installed successfully!"
echo "💡 You can now use /test or /unit-testing for testing, and /audit or /security-audit for security scanning."
