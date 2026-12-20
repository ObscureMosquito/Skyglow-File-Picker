#!/bin/bash
set -e 

echo "==> Cleaning up previous builds..."
make clean

echo "==> Building armv6..."
make ARCHS="armv6" TARGET="iphone:clang:5.1:2.0"

echo "==> Building armv7 and armv7s..."
make ARCHS="armv7 armv7s" TARGET="iphone:clang:6.0:3.0"

echo "==> Building arm64..."
make ARCHS="arm64" TARGET="iphone:clang:7.0:7.0"

echo "==> Building arm64e..."
make ARCHS="arm64e" TARGET="iphone:clang:7.0:12.0"

echo "==> Merging architectures with lipo..."

lipo -create .theos/obj/debug/armv6/SFPFilePicker.a \
             .theos/obj/debug/armv7/SFPFilePicker.a \
             .theos/obj/debug/armv7s/SFPFilePicker.a \
             .theos/obj/debug/arm64/SFPFilePicker.a \
             .theos/obj/debug/arm64e/SFPFilePicker.a \
     -output SFPFilePicker.a

echo "==> Success! SFPFilePicker.a is ready."
lipo -info SFPFilePicker.a

echo "==> Packaging release"

mkdir -p Release/lib
mkdir -p Release/include

cp SFPFilePicker.a Release/lib/SFPFilePicker.a
cp SFPFilePicker/SFPFilePicker.h Release/include/

cd Release
zip -r SFPFilePicker-Release.zip lib include
cd ..

mv Release/SFPFilePicker-Release.zip .
rm -rf Release
rm -rf SFPFilePicker.a

echo "==> Zip Complete"
