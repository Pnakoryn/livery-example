#!/bin/sh
# PreToolUse hook for Bash: refuse a force push, as the team's GitHub rules ask.
# Claude Code sends the tool call as JSON on stdin; exit 2 blocks it and shows stderr.
# It looks at the text only, so a command that merely mentions "git push" and "-f" is blocked
# too; the person can run it themselves.
input=$(cat)
case $input in
  *"git push"*" --force"* | *"git push"*" -f "* | *"git push"*" -f\""*)
    echo "Blocked: a force push. Ask the person you work for to run it, or use a normal push." >&2
    exit 2
    ;;
esac
exit 0
