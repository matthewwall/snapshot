#!/bin/sh
# do a local snapshot of a typical linux host

if [ "$(id -u)" -ne 0 ]; then
    echo "you must run this as root"
    exit 1
fi

SRCDIR=/
DSTDIR=/data/snapshot
LOGDIR=/var/log/snapshot
EXCLUDES="/var/log/journal /var/lib/apt /var/lib/dpkg /var/lib/systemd /var/lib/ucf /var/lib/influxdb /var/cache /var/spool"

[ -r /etc/default/snapshot ] && . /etc/default/snapshot

mkdir -p $LOGDIR
mkdir -p $DSTDIR

src=$SRCDIR
dst=$DSTDIR
log=$LOGDIR/sync.log

excludes=""
for d in $SNAPSHOT_EXCLUDES; do
    excludes="${excludes} --exclude ${d}"
done
echo $excludes

ts=`date +"%Y-%m-%dT%H:%M:%S"`
echo "${ts} snapshot $src to $dst with log at $log" | tee -a $log
echo "  etc" >> $log
rsync -arv ${src}etc $dst >> $log
echo "  home" >> $log
rsync -arv --exclude .cache/pip ${src}home $dst >> $log
echo "  opt" >> $log
rsync -arv ${src}opt $dst >> $log
echo "  var" >> $log
rsync -arv $excludes ${src}var $dst >> $log
ts=`date +"%Y-%m-%dT%H:%M:%S"`
echo "${ts} snapshot complete" | tee -a $log
