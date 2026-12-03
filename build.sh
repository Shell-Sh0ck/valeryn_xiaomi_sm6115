export PATH="$(pwd)/toolchain/platform.prebuilts.clang.host.linux-x86-master/clang-r547379/bin:$PATH"

ARGS="ARCH=arm64 SUBARCH=arm64 O=out CC=clang LLVM=1 LLVM_IAS=1 CLANG_TRIPLE=aarch64-linux-gnu- CROSS_COMPILE=aarch64-linux-android-"
WNO="KCFLAGS=-Wno-error=incompatible-function-pointer-types"

rm -r ./out
echo "\033[34mDirectory :out: success deleted.------------------------------------------------------\033[0m"
make $ARGS mrproper
echo "\033[34m------------------------------------------------------\033[0m"
make $ARGS "vendor/fullnethunter-chime-stock_defconfig"
#make $ARGS "vendor/chime-stock_defconfig"
echo "\033[34m------------------------------------------------------\033[0m"
make $ARGS menuconfig
make $ARGS $WNO -j$(nproc)
