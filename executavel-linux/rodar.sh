#!/bin/sh
# uso: ./rodar.sh [N] [X]   (padrao: 50 1000)
cd "$(dirname "$0")"
exec ./sistema_atendimento "${1:-50}" "${2:-1000}"
