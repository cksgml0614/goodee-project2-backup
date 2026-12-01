set -e
[ -f /data/.serverversion ] || devpi-init --serverdir /data --root-passwd "$DEVPI_ROOT_PASSWORD"
exec devpi-server --serverdir /data --host 0.0.0.0 --port 3141
