#!/bin/bash

. $(pwd)/config

# copy debian(.deb) files repository folder

rsync -v /var/cache/apt/archives/*.deb $apache_path/$repo_path/


# update package index for repo
cd "$apache_path/$repo_path"
dpkg-scanpackages . /dev/null | gzip -9c > Packages.gz

