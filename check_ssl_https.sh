#!/bin/bash

INPUT=$1
TIMEOUT=25
RETVAL=0

# Разделяем входную строку на хост и порт (по умолчанию 443)
HOST="${INPUT%%:*}"
if [[ "$INPUT" == *:* ]]; then
    PORT="${INPUT##*:}"
else
    PORT=443
fi

EXPIRE_DATE=$(timeout ${TIMEOUT} openssl s_client -connect "${HOST}:${PORT}" -servername "${HOST}" </dev/null 2>/dev/null | openssl x509 -noout -enddate 2>/dev/null | cut -d'=' -f2)

if [ -n "${EXPIRE_DATE}" ]; then
    EXPIRE_SECS=$(date -d "${EXPIRE_DATE}" +%s)
    EXPIRE_TIME=$(( ${EXPIRE_SECS} - $(date +%s) ))
    if [ ${EXPIRE_TIME} -lt 0 ]; then
        RETVAL=0
    else
        RETVAL=$(( ${EXPIRE_TIME} / 86400 ))
    fi
fi

echo ${RETVAL}