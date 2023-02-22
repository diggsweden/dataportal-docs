#!/bin/bash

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

docker run --platform linux/amd64 --rm -v "$SOURCEDIR":/mkdocs/ --expose 8000 -p 127.0.0.1:8000:8000 metasolutions/mkdocs mkdocs serve --livereload -a 0.0.0.0:8000
