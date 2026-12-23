#!/bin/sh

TAG=ARM64
VERSION="26.7"
MINOR=".11"

TAG_DEFAULT="${VERSION}${MINOR}"
TAG_SRC="${VERSION}${MINOR}"
#TAG_CORE="${VERSION}${MINOR}-local"
TAG_CORE="stable/26.7"
TAG_PLUGINS="${VERSION}${MINOR}"
TAG_PORTS="${VERSION}${MINOR}"

SRC_DIR=opnsense-confs

ROOTDIR=/usr
DATE="+%Y-%m-%d_%H:%M:%S"
DEVICE=ARM64
HOST=`hostname`
IMAGE_SIZE=4G
LOGDIR=/root/opnsense-dev/
LOG=$LOGDIR/log.$HOST.$TAG

# Functions used

log_print () {
 SCRIPT=$0
 TAG_SRC_FUNC=$1
 LOG_FILE=$2
 DATE_FUNC=$3
 STATE=$4

 echo -n "$SCRIPT $TAG_SRC_FUNC $DEVICE $IMAGE_SIZE $STATE: $(printf ' \t')" >> $LOG_FILE
 date  $DATE_FUNC >> $LOG_FILE
}
