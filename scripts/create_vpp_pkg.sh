#!/bin/bash

SCRIPT=`realpath $0`
SCRIPTPATH=`dirname $SCRIPT`

DEST_DIR="/opt/vpp_pkg/"
PKG_NAME=$(date +"%d-%m-%Y")

echo $DEST_DIR
echo $PKG_NAME

echo "Remove $DEST_DIR"
rm -rf $DEST_DIR

$SCRIPTPATH/build_vpp/vpp_build.sh ${RELEASE} ${CLEAN}
$SCRIPTPATH/build_vpp/vpp_install.sh --install-root $DEST_DIR ${RELEASE}

echo "Remove $DEST_DIR/etc"
rm -rf $DEST_DIR/etc

TAR="/opt/vpp.${PKG_NAME}.`ls  /opt/vpp.${PKG_NAME}.* | wc -l`.tgz"

tar czf $TAR $DEST_DIR

