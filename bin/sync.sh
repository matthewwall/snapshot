#!/bin/sh
# do a local snapshot of a typical linux host

if [ "$(id -u)" -ne 0 ]; then
    echo "you must run this as root"
    exit 1
fi

SRCDIR=/
DSTDIR=/data/snapshot
LOGDIR=/var/log/snapshot

[ -r /etc/default/snapshot ] && . /etc/default/snapshot

src=$SRCDIR
dst=$DSTDIR
log=$LOGDIR/sync.log

mkdir -p $LOGDIR

ts=`date +"%Y-%m-%dT%H:%M:%S"`
echo "${ts} snapshot $src to $dst with log at $log" | tee -a $log
echo "  etc" >> $log
rsync -arv ${src}etc $dst >> $log
echo "  home" >> $log
rsync -arv --exclude .cache/pip ${src}home $dst >> $log
echo "  opt" >> $log
rsync -arv ${src}opt $dst >> $log
echo "  var" >> $log
rsync -arv --exclude /var/log/journal --exclude /var/lib/apt --exclude /var/lib/dpkg --exclude /var/lib/systemd --exclude /var/lib/ucf --exclude /var/lib/influxdb --exclude /var/cache --exclude /var/spool ${src}var $dst >> $log
ts=`date +"%Y-%m-%dT%H:%M:%S"`
echo "${ts} snapshot complete" | tee -a $log
