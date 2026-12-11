#!/bin/bash

set -e

# Output colors
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${GREEN}=== 1. Запуск Docker-контейнеров ===${NC}"

# Remove containers
docker rm -f fedora-docker 2>/dev/null || true

# Run containers
docker run -d --name fedora-docker pycontribs/fedora:latest sleep infinity

echo "Ожидание 3 секунды для инициализации контейнеров..."
sleep 3

# Function cleanup containers
cleanup() {
    echo -e "\n${GREEN}=== Остановка и удаление Docker-контейнеров ===${NC}"
    docker rm -f fedora-docker 2>/dev/null || true
    echo "Готово."
}

trap cleanup EXIT

echo -e "${GREEN}=== 2. Запуск Ansible Playbook ===${NC}"

# Run playbook and use ansible vault pass
ansible-playbook site.yml --ask-vault-pass

echo -e "${GREEN}=== 3. Скрипт успешно завершен ===${NC}"