#!/bin/sh

if [ "$(id -u)" -ne 0 ]; then
    echo "you must run this as root"
    exit 1
fi

if [ ! -d /opt/snapshot ]; then
    echo "installing to /opt/snapshot"
    mkdir -p /opt/snapshot
    mkdir -p /opt/snapshot/bin
    cp bin/sync.sh /opt/snapshot/bin
fi

if [ ! -d /var/log/snapshot ]; then
    echo "creating log directory /var/log/snapshot"
    mkdir -p /var/log/snapshot
fi
if [ ! -f /etc/default/snapshot ]; then
    echo "copying defaults to /etc/default"
    cp default/snapshot /etc/default
fi
if [ ! -f /etc/cron.d/snapshot ]; then
    echo "copying crontab to /etc/cron.d"
    cp cron.d/snapshot /etc/cron.d
fi
if [ ! -f /etc/logrotate.d/snapshot ]; then
    echo "copying logrotate config to /etc/logrotate.d"
    cp logrotate.d/snapshot /etc/logrotate.d
fi
