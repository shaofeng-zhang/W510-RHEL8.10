#!/bin/bash
#install fingerprint device patch
#Copyright Huawei Technologies Co., Ltd. 2010-2018. All rights reserved.
set -e

dpkg -r hw-p-syfingerprint
sleep 2
dpkg -i *.deb