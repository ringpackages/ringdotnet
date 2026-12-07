# Make the RingDotNet extension library ready for use directly: link it into the folder of the system libraries,
# like install.sh of Ring does for the libraries of Ring (run it once after buildgcc.sh or buildclang.sh)
#
#     sh install.sh

# The ring/lib folder, where buildgcc.sh and buildclang.sh write the library
cd "$(dirname "$0")/../../lib" || exit 1

if [ -f libring_dotnet.dylib ];
then
BREW_PREFIX=$(brew --prefix)
ln -sf "`pwd`/libring_dotnet.dylib" $BREW_PREFIX/lib
xattr -d com.apple.quarantine $BREW_PREFIX/lib/libring_dotnet.dylib 2>/dev/null
echo "libring_dotnet.dylib is linked in $BREW_PREFIX/lib"
elif [ -f libring_dotnet.so ];
then
sudo ln -sf "`pwd`/libring_dotnet.so" /usr/lib
if [ -d /usr/lib64 ];
then
sudo ln -sf "`pwd`/libring_dotnet.so" /usr/lib64
fi
echo "libring_dotnet.so is linked in /usr/lib"
else
echo "The extension library is not built: run buildgcc.sh (Linux) or buildclang.sh (macOS) first"
exit 1
fi
