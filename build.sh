#!/bin/bash
set -e

if [ -z "$1" ]; then
  echo "Parameter missing: directory to deploy to"
  exit 1
fi

readlink --version >/dev/null 2>&1 && RLCMD=readlink
if [ -z "$RLCMD" ];
then
  greadlink --version >/dev/null 2>&1 && RLCMD=greadlink
fi

if [ -z "$RLCMD" ];
then
  echo "If you are a MacOS user you need to install coreutils. Exiting."
  exit 1
fi

SOURCEDIR=`$RLCMD -f .`
DEPLOYDIR=`$RLCMD -f $1`

echo -e "Building ... "
docker run --platform linux/amd64 --rm -v "$SOURCEDIR":/mkdocs/ -v "$DEPLOYDIR":/mkdocs/site/ metasolutions/mkdocs mkdocs build

echo "done"
