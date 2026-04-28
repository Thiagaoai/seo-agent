#!/bin/bash
# Hook: Pre-deploy — Quality gates check
# This is a reminder. The agent MUST verify gates before deploy.

echo "=== PRE-DEPLOY GATES ==="
echo "[ ] Security check (/security)"
echo "[ ] Lighthouse >= 90 (Performance + Accessibility)"
echo "[ ] Zero broken links"
echo "[ ] Tests passing (if exist)"
echo "[ ] /reflexion complete"
echo "=========================="
echo "ALL GATES MUST PASS BEFORE DEPLOY."
exit 0
