#!/bin/sh

if [ "$(id -u)" -ne 0 ]; then
    echo "you must run this as root"
    exit 1
fi

appdir=/opt/snapshot

ts=`date +"%Y-%m-%dT%H:%M:%S"`

if [ ! -d $appdir ]; then
    echo "creating $appdir"
    mkdir -p $appdir
    mkdir -p $appdir/bin
fi

if [ -d $appdir ]; then
    if [ -f $appdir/bin/sync.sh ]; then
        echo "stashing existing sync.sh"
        mv $appdir/bin/sync.sh $appdir/bin/sync.sh-$ts
    fi
    echo "installing sync.sh in $appdir"
    cp bin/sync.sh $appdir/bin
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
