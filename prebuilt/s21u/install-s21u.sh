#!/system/bin/sh
# Install patched Galaxy S21 Ultra (SM8350) OneiOS runtime binaries on-device.
# Run as root (e.g. `su -c "sh /path/to/install-s21u.sh"`).
set -eu

SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
STAGE="/data/local/tmp/oneios"
BIN_DIR="$STAGE/runtime/bin"
SHA_FILE="$STAGE/runtime.sha256"

if [ "$(id -u)" -ne 0 ]; then
    echo "Error: run as root (su -c \"sh $0\")" >&2
    exit 1
fi

if [ ! -d "$BIN_DIR" ] || [ ! -f "$SHA_FILE" ]; then
    echo "Error: $STAGE/runtime not found. Stage OneiOS runtime first." >&2
    exit 1
fi

if pidof xnuhost >/dev/null 2>&1; then
    echo "Error: xnuhost is running. Return to One UI first before installing." >&2
    exit 1
fi

install_bin() {
    src="$SCRIPT_DIR/$1"
    name="$2"
    dst="$BIN_DIR/$name"
    if [ ! -f "$src" ]; then
        echo "Error: missing $src" >&2
        exit 1
    fi
    cp "$src" "$dst"
    chown 0:0 "$dst"
    chmod 755 "$dst"
    hash="$(sha256sum "$dst" | awk '{print $1}')"
    sed -i "s|^[0-9a-f]*  bin/$name\$|$hash  bin/$name|" "$SHA_FILE"
    echo "Installed bin/$name ($hash)"
}

install_bin xnuhost-s21u xnuhost
install_bin oneios-camera-s21u oneios-camera
install_bin camctl-s21u camctl

cd "$STAGE/runtime"
sha256sum -c "$SHA_FILE" >/dev/null
echo "Verified runtime.sha256: OK"

echo ""
echo "Boot OneiOS directly (do not use the OneiOS app button or it will overwrite runtime):"
echo "  su -c \"runcon u:r:ksu:s0 /system/bin/sh $STAGE/oneios_switch.sh\""
