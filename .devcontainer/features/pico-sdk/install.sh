#!/usr/bin/env sh
set -eu

SDK_VERSION="${VERSION:-2.1.1}"
SDK_PATH=/opt/pico-sdk

if [ -f "${SDK_PATH}/external/pico_sdk_import.cmake" ]; then
    echo "Pico SDK is already installed at ${SDK_PATH}."
    exit 0
fi

git clone \
    --branch "${SDK_VERSION}" \
    --depth 1 \
    --recurse-submodules \
    --shallow-submodules \
    https://github.com/raspberrypi/pico-sdk.git \
    "${SDK_PATH}"
