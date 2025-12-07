#!/bin/bash
source .env
export DOCKER_CONTENT_TRUST=1
docker compose build
docker compose up -d
docker compose ps