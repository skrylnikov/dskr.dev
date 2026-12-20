#!/bin/sh
# Check daemon access from the same session that runs docker build .
set -eu
docker version --format '{{.Server.Version}}'
