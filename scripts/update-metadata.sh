#!/bin/bash

UPTIME_RAW=$(uptime -p | sed 's/up //')

WEEKS=$(echo "$UPTIME_RAW" | grep -oE '[0-9]+ week' | awk '{print $1}')
DAYS=$(echo "$UPTIME_RAW" | grep -oE '[0-9]+ day' | awk '{print $1}')
HOURS=$(echo "$UPTIME_RAW" | grep -oE '[0-9]+ hour' | awk '{print $1}')
MINUTES=$(echo "$UPTIME_RAW" | grep -oE '[0-9]+ minute' | awk '{print $1}')

UPTIME=""

[ -n "$WEEKS" ] && UPTIME="${UPTIME}${WEEKS}w "
[ -n "$DAYS" ] && UPTIME="${UPTIME}${DAYS}d "
[ -n "$HOURS" ] && UPTIME="${UPTIME}${HOURS}h "
[ -n "$MINUTES" ] && UPTIME="${UPTIME}${MINUTES}m"

UPTIME=$(echo "$UPTIME" | xargs)

cat > /usr/share/nginx/html/metadata.json <<EOF
{
  "site": "mouratecdigital.com.br",
  "proprietario": "Luan Moura",
  "ambiente": "Produção",
  "regiao": "sa-east-1",
  "status": "ONLINE",
  "uptime": "$UPTIME",
  "ultima_atualizacao": "$(date '+%d/%m/%Y %H:%M')"
}
EOF
