#!/bin/sh
echo "********* ENV ********"
env
echo "*****************"

if [ -n "${GOOGLE_CREDS+set}" ];  then
    echo $GOOGLE_CREDS > $GOOGLE_APPLICATION_CREDENTIALS
else
    echo "\$GOOGLE_CREDS was not passed in" > /dev/stderr
    exit 1
fi

if [ -n "${OCTODNS_FILE+set}" ]; then
    CMD_CONFIG=$OCTODNS_FILE
else
    echo "\$OCTODNS_FILE is not set." > /dev/stderr
    exit 1
fi

if [ -n "${OCTODNS_DOIT+set}"]; then
    CMD_DOIT=""
else
    CMD_DOIT="--doit"
fi

if [ -n "${OCTODNS_FORCE+set}"]; then
    CMD_FORCE=""
else
    CMD_FORCE="--force"
fi

if [ -n "${OCTODNS_ZONE+set}" ]; then
    CMD_ZONE=""
else
    CMD_ZONE=$OCTODNS_ZONE
fi

cd /octodns
octodns-sync --config-file $CMD_CONFIG $CMD_DOIT $CMD_FORCE $CMD_ZONE
