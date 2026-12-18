# Copyright 2026 The yngest Authors
# SPDX-License-Identifier: Apache-2.0
#
# The balenaHub block is the same image that runs on Docker and Portainer, not a second build.
# ghcr.io/yngest-hq/yngest-edge is a multi-arch image (amd64, arm64, armv7); the balena builder
# pulls the variant that matches the block's device type. Entrypoint, /data volume, nonroot
# user and HEALTHCHECK come with it.
FROM ghcr.io/yngest-hq/yngest-edge:v0.1.0
