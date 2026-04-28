#!/bin/bash
# Hook: Stop — Reminds agent to run /reflexion before finishing
# Non-blocking reminder (exit 0)

echo "REMINDER: Did you run /reflexion before finishing?"
echo "REMINDER: Visual changes? Include screenshots (mobile + desktop)."
echo "REMINDER: Quality gates passed? (security, lighthouse, links)"
exit 0
