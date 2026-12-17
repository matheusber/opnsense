#!/bin/sh

# Edit the plugin and port config files to add the 1.98 version for Realtek kmod driver. Then copies the files to this repo folders

. env.sh

#cd /usr/tools/config/$VERSION

pwd

# sed time
echo "==> plugins.conf"
sed -i -e '/realtek-re/{p;s/realtek-re/realtek-re198/;}' /usr/tools/config/$VERSION/plugins.conf

echo "==> ports.conf"
sed -i -e '/realtek-re-kmod/{p;s/realtek-re-kmod/realtek-re-kmod198/;}' /usr/tools/config/$VERSION/ports.conf

# Copy extras.conf file
echo "cp $SRC_DIR/extras.conf /usr/tools/config/$VERSION/"
cp $SRC_DIR/extras.conf /usr/tools/config/$VERSION/

cp /usr/tools/config/$VERSION/plugins.conf  /usr/tools/config/$VERSION/ports.conf $SRC_DIR/

exit 0
