#!/bin/sh
# do a snapshot of a typical linux host

src=/
dst=/data/snapshot
logdir=/var/log/snapshot
log=$logdir/sync.log

if [ "$(id -u)" -ne 0 ]; then
    echo "you must run this as root"
    exit 1
fi

mkdir -p $logdir

ts=`date +"%Y-%m-%dT%H:%M:%S"`
echo "${ts} snapshot $src to $dst with log at $log" | tee -a $log
echo "  etc" >> $log
rsync -arv ${src}etc $dst >> $log
echo "  home" >> $log
rsync -arv --exclude .cache/pip ${src}home $dst >> $log
echo "  opt" >> $log
rsync -arv ${src}opt $dst >> $log
echo "  var" >> $log
rsync -arv --exclude /var/log/journal --exclude /var/lib/apt --exclude /var/lib/dpkg --exclude /var/lib/systemd --exclude /var/lib/ucf --exclude /var/cache ${src}var $dst >> $log
ts=`date +"%Y-%m-%dT%H:%M:%S"`
echo "${ts} snapshot complete" | tee -a $log
