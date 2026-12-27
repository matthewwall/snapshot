#!/bin/sh
# do a snapshot of a typical linux host

src=username@192.168.1.0:/
dst=.
log=sync.log

RSYNC_PATH="--rsync-path=\"sudo rsync\""

ts=`date +"%Y-%m-%dT%H:%M:%S"`
echo "${ts} snapshot $src to $dst with log at $log" | tee -a $log
echo "  etc" >> $log
rsync -arv "${RSYNC_PATH}" ${src}etc $dst >> $log
echo "  home" >> $log
rsync -arv "${RSYNC_PATH}" --exclude .cache/pip ${src}home $dst >> $log
echo "  opt" >> $log
rsync -arv "${RSYNC_PATH}" ${src}opt $dst >> $log
echo "  var" >> $log
rsync -arv "${RSYNC_PATH}" --exclude /var/log/journal --exclude /var/lib/apt --exclude /var/lib/dpkg --exclude /var/lib/systemd --exclude /var/lib/ucf --exclude /var/lib/influxdb --exclude /var/cache --exclude /var/spool ${src}var $dst >> $log

#if [ ! "$src" = "/" ]; then
#    for d in influxdb grafana eyesee weewx; do
#        mkdir -p data
#        echo "  data/$d" | tee -a $log
#        rsync -arv "${RSYNC_PATH}" ${src}data/$d ${dst}/data
#    done
#fi

ts=`date +"%Y-%m-%dT%H:%M:%S"`
echo "${ts} snapshot complete" | tee -a $log
