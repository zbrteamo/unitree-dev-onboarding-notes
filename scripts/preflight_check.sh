#!/usr/bin/env bash
# preflight_check.sh - host identity, DDS environment, and memory checks before starting
# an agent, motion player, or ROS 2 bring-up against a Unitree robot.
set -u

echo "== Host identity and OS =="
cat /etc/machine-id 2>/dev/null || echo "machine-id: unavailable"
lsb_release -rs 2>/dev/null || echo "lsb_release: unavailable"
head -n 1 /etc/nv_tegra_release 2>/dev/null || echo "nv_tegra_release: not a Jetson host"

echo "== DDS environment =="
echo "ROS_DOMAIN_ID=${ROS_DOMAIN_ID:-unset}"
echo "RMW_IMPLEMENTATION=${RMW_IMPLEMENTATION:-unset}"
echo "CYCLONEDDS_URI=${CYCLONEDDS_URI:-unset}"
ip -br addr show 2>/dev/null || true

echo "== Python and GC state =="
python3 --version
python3 -c "import gc; print('gc_enabled:', gc.isenabled())"

echo "== Memory and load =="
free -h
uptime
if command -v tegrastats >/dev/null 2>&1; then
  timeout 3 tegrastats --interval 1000 | head -n 3
fi

echo "== Reminder =="
echo "Confirm: independent hardware e-stop within reach, load-rated gantry/harness for first runs, clear perimeter."
echo "Unitree Go2 / Go2-W use a closed factory WebRTC stack and are not managed over SSH."
