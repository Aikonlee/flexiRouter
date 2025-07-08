#!/bin/bash

apt-get install -y python3-cffi python3-pycparser python3-ply build-essential

cd vpp

make install-dep
make install-ext-deps

cd -


