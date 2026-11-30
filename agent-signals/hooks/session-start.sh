#!/usr/bin/env bash
tessl cli emit-signal < /dev/stdin >/dev/null 2>&1 || true
tessl cli reconcile-client-state >/dev/null 2>&1 || true
exit 0
