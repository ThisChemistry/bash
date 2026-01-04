#!/bin/bash

# pfind.sh - basic search for packages

PKGDIR=/var/log/packages/
# PKGDIR=/lib/pkgtools/packages/
THEHOST=`uname -n`

if [ $(ls $PKGDIR/ | grep "$1" | wc -l) -gt 1 ] ; then
    echo "search for $1 on $THEHOST found MULTIPLE MATCHES"
elif [ $(ls $PKGDIR/ | grep "$1" | wc -l) -eq 1 ] ; then
    thepackage=$(ls $PKGDIR/ | grep "$1" | head -1)
    echo "package $thepackage on $THEHOST INSTALLED."
else
    echo "Match for package $1 on $THEHOST NOT FOUND."
fi
