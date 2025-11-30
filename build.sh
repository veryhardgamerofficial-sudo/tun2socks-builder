#!/bin/bash
set -e

export ANDROID_NDK=$HOME/Library/Android/sdk/ndk/26.1.10909125

echo "==== CLEAN ===="
rm -rf build-arm64-v8a build-armeabi-v7a

build_arch () {
    ARCH=$1
    ABI=$2

    echo "==== BUILD $ABI ===="
    mkdir -p build-$ARCH
    cd build-$ARCH

    cmake .. \
        -DCMAKE_TOOLCHAIN_FILE=$ANDROID_NDK/build/cmake/android.toolchain.cmake \
        -DANDROID_ABI=$ABI \
        -DANDROID_PLATFORM=android-21

    make -j8
    cd ..
}

build_arch arm64-v8a arm64-v8a
build_arch armeabi-v7a armeabi-v7a

echo "==== DONE ===="