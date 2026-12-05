#!/data/data/com.termux/files/usr/bin/bash
# Read-only diagnostic collector for Infinix Hot 50i / Mali-G52 / Kbase.
# Does not change drivers, settings, permissions, or system files.
set -u
OUT="${1:-$HOME/hot50i-panvk-diagnostics.txt}"
{
  echo "=== HOT50i PANVK DIAGNOSTICS ==="
  echo "date_utc=$(date -u +%Y-%m-%dT%H:%M:%SZ 2>/dev/null || echo unavailable)"
  echo
  echo "[Android]"
  for key in ro.product.manufacturer ro.product.model ro.board.platform ro.hardware ro.build.version.release ro.build.version.sdk ro.build.version.security_patch; do
    printf '%s=' "$key"
    getprop "$key" 2>/dev/null || true
  done
  echo
  echo "[Kernel]"
  uname -a 2>&1
  [ -r /proc/version ] && cat /proc/version
  echo
  echo "[GPU and Kbase sysfs]"
  for root in /sys/class/misc/mali0 /sys/devices/platform /sys/module/mali_kbase /sys/module/mali; do
    [ -e "$root" ] || continue
    echo "--- $root"
    ls -la "$root" 2>&1 | head -80
  done
  for f in \
    /sys/class/misc/mali0/device/gpuinfo \
    /sys/class/misc/mali0/device/uevent \
    /sys/devices/platform/*gpu*/gpuinfo \
    /sys/devices/platform/*mali*/gpuinfo \
    /sys/devices/platform/*gpu*/uevent \
    /sys/devices/platform/*mali*/uevent \
    /sys/module/mali_kbase/version \
    /sys/module/mali_kbase/parameters/* \
    /sys/module/mali/version; do
    [ -r "$f" ] || continue
    echo "--- $f"
    cat "$f" 2>&1 | head -80
  done
  echo
  echo "[Kbase device nodes and permissions]"
  ls -lZ /dev/mali* /dev/*mali* 2>&1 || ls -l /dev/mali* /dev/*mali* 2>&1 || true
  echo
  echo "[Vulkan and Mali libraries]"
  for d in /vendor/lib64 /vendor/lib /system/lib64 /system/lib; do
    [ -d "$d" ] || continue
    find "$d" -maxdepth 1 -type f \( -iname '*vulkan*' -o -iname '*mali*' \) -print 2>/dev/null
  done
  echo
  echo "[Memory]"
  grep -E 'MemTotal|MemAvailable|SwapTotal|SwapFree' /proc/meminfo 2>/dev/null || true
  echo
  echo "[SELinux]"
  getenforce 2>/dev/null || true
  echo
  echo "=== END ==="
} > "$OUT"
echo "Relatorio salvo em: $OUT"
echo "Revise o arquivo antes de compartilhar. O script nao altera o aparelho."
