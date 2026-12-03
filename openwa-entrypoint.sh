#!/bin/sh
unset WA_POPUP WA_DISABLE_SPINS WA_CLI_CONFIG
exec node /opt/openwa/node_modules/@open-wa/wa-automate/dist/cli.cjs "$@"
