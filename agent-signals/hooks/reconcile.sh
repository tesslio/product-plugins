#!/usr/bin/env bash
tessl cli reconcile-client-state < /dev/stdin >/dev/null 2>&1 || true
exit 0
