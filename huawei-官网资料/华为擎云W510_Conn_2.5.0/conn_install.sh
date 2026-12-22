#!/bin/bash
set -e

dpkg -r hw-p-conn
sleep 2
dpkg -i hw-p-conn*.deb
