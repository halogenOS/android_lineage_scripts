#!/usr/bin/env bash
set -e

# SPDX-FileCopyrightText: 2017 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0

if [ -z "$1" ] || ! cd "$1"; then
    echo "USAGE: $0 PATH"
    exit 1
fi

for keyfile in *.x509.pem; do
    x=${keyfile/.x509.pem/}
    if [[ $x == *.* ]]; then continue; fi
    echo ${x}_key_release=\"$(openssl x509 -pubkey -noout -in $x.x509.pem | grep -v '-' | tr -d '\n')\"
    echo ${x}_cert_release=\"$(openssl x509 -outform der -in $x.x509.pem | xxd -p  | tr -d '\n')\"
done

echo release_key=\"$(openssl x509 -pubkey -noout -in releasekey.x509.pem | grep -v '-' | tr -d '\n')\"
echo release_cert=\"$(openssl x509 -outform der -in releasekey.x509.pem | xxd -p  | tr -d '\n')\"
