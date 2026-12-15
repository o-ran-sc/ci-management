#!/bin/bash
# SPDX-License-Identifier: Apache-2.0
# SPDX-FileCopyrightText: 2026 The Linux Foundation
#
# Sigul canary, preflight: the client image needs Docker, which some agent
# images lack. Say so plainly, rather than fail deep in a signing script,
# then write the throwaway file the data stage signs.
echo "---> sigul-canary-preflight.sh"
set -eu -o pipefail

if ! command -v docker > /dev/null; then
    echo "ERROR: no docker on ${NODE_NAME} (${NODE_LABELS}); the Sigul client image needs it"
    exit 1
fi
echo "INFO: $(docker --version) on ${NODE_NAME}"
mkdir -p "${WORKSPACE}/sigul-canary-data"
echo "Sigul canary ${BUILD_TAG}: not a release" > "${WORKSPACE}/sigul-canary-data/CANARY.txt"
