# Unitree ROS 2 and CycloneDDS 0.10.2 Low-Level Troubleshooting Checklist

**Direct answer:** four failures account for most first-day Unitree bring-up problems on Ubuntu 22.04 with ROS 2 Humble: topics visible but empty, a segfault on process exit, misaligned joint maps, and stale model files. The proven fixes use a pinned robot-facing NIC for CycloneDDS 0.10.2, Python 3.10 or 3.11 with an explicit `.Close()` guard (0 reliance on garbage collection), a verified SDK permission tier on the exact unit, and the latest model files synced before driving a new hand or humanoid.

![Official Unitree Dex5-1 five-finger dexterous hand](https://www.lllrobots.com/assets/unitree_official/dex5-1/card.png)

![Official Unitree R1 humanoid](https://www.lllrobots.com/assets/unitree_official/r1/card.jpg)
![Official Unitree As2 quadruped](https://www.lllrobots.com/assets/unitree_official/as2/card.jpg)

## 1. Five high-frequency root causes

1. **Unpinned multi-NIC routing on CycloneDDS 0.10.2 (`RMW_IMPLEMENTATION=rmw_cyclonedds_cpp`).** Workstations usually hold Wi-Fi, office LAN, and a direct `192.168.123.x` robot Ethernet link at once. Without an explicit `<NetworkInterface name="..."/>` in `CYCLONEDDS_URI` and one agreed `ROS_DOMAIN_ID`, high-rate `unitree_hg` or `unitree_go` frames drop silently: the topic shows in `ros2 topic list`, but `ros2 topic echo` stays empty. Fix: use [`configs/cyclonedds_unitree.xml`](../configs/cyclonedds_unitree.xml).

2. **Python exit segfaults and interpreter drift (`unitree_sdk2_python#197`, `#29`).** `#197` describes destructor races when Python garbage collection tears down a `ChannelPublisher` or `ChannelSubscriber` without an explicit `.Close()`; `#29` reports `cyclonedds` binding breakage on Python 3.13. Fix: pin Ubuntu 22.04, Python 3.10 or 3.11, and CycloneDDS 0.10.2, and wrap every channel in `try / finally` with `.Close()`. See [`scripts/safe_channel_guard.py`](../scripts/safe_channel_guard.py).

3. **R1 ankle `rt/lowcmd` slot confusion (`unitree_sdk2_python#196`).** Joint-space ankle pitch and roll are easy to confuse with the parallel A/B motor slots. Sending non-zero stiffness (`kp`) before verifying firmware mode and readback indices causes abnormal ankle twist or overcurrent trips. Fix: verify readback order under zero-torque suspension before publishing any target.

4. **Dex5-1 hand and H2-X model synchronization (`unitree_ros` commits `24d6307f` and `ed380388`, `unitree_sdk2` PR #44).** Late-November 2026 commits updated Dex5-S model definitions and H2-X inertia tensors, and added an H2-X low-level example. Fix: pull the latest URDF and inertia files and check firmware versions before driving Dex5-1 or H2-X.

5. **As2 EDU low-level permissions and the Go2 boundary (`unitree_rl_mjlab#70`).** Verify `LowCmd` and `LowState` availability on the real unit before committing As2 EDU scripts. Unitree Go2 and Go2-W use a closed factory WebRTC architecture and are outside remote SSH fleet management; for open ROS 2 industrial quadruped work, evaluate B2 or As2 EDU.

## 2. Cross-model integration matrix

| Unitree platform | Message package / SDK | OS, Python, network constraints | Pre-flight and scope notes |
| --- | --- | --- | --- |
| **Dex5-1** | `unitree_ros` (`24d6307f`) | Ubuntu 22.04 + ROS 2 Humble + CycloneDDS 0.10.2 | Sync latest model and grasp torque caps; zero-calibrate before closing fingers |
| **R1** | `unitree_hg` + `unitree_sdk2_python` | Python 3.10 / 3.11, pinned `CYCLONEDDS_URI` | Audit `#196` ankle `rt/lowcmd` pitch/roll versus A/B motor mapping |
| **H2-X** | `unitree_hg` + PR #44 + `ed380388` | C++ or Python 3.10; pull latest H2-X inertia files | Full-size research, static display, and custom integration; gantry and e-stop required |
| **As2 EDU** | `unitree_go` / SDK2 (firmware-verified) | Ubuntu 22.04 + Humble + isolated direct Ethernet | Confirm `#70` low-level access and damping fallback on the target unit |
| **G1-EDU / B2** | `unitree_hg` / `unitree_go` + `unitree_ros2` | Standardized Ubuntu, explicit `.Close()` | Keep perception and real-time control isolated; Go2 stays on closed WebRTC |

## 3. Copy-paste bring-up

```bash
# 1. Load CycloneDDS 0.10.2 environment and confirm the active RMW middleware
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
export CYCLONEDDS_URI="file://${PWD}/configs/cyclonedds_unitree.xml"
export ROS_DOMAIN_ID=0

# 2. Check low-level state frequency (empty output or jitter -> inspect NIC binding and MTU)
ros2 doctor --report | grep -E "rmw|middleware"
ros2 topic hz /lowstate --window 50
```

Edit the interface name in `configs/cyclonedds_unitree.xml` (`enp3s0` in the example) to match the NIC that faces the robot, then run [`scripts/preflight_check.sh`](../scripts/preflight_check.sh).

## 4. Honest boundaries

- Unitree Go2 and Go2-W stay on closed factory WebRTC and are not managed over SSH.
- Never rely on Python garbage collection to release DDS handles.
- Software checks do not replace a hardware e-stop and a load-rated gantry for first runs.

---

**Standing up several Unitree units?** GUMA Robots Studio automates JetPack 6 provisioning, CycloneDDS setup, and ECID-bound hardening for EDU-class G1 units.
[Ask an engineer](https://www.lllrobots.com/en/contact.html?utm_source=github&utm_medium=repo_docs&utm_campaign=unitree_dev_onboarding_notes) ·
[Full guide on lllrobots.com](https://www.lllrobots.com/en/insights/unitree-ros2-cyclonedds-dex5-r1-as2-lowlevel-troubleshooting-guide.html?utm_source=github&utm_medium=repo_docs&utm_campaign=unitree_dev_onboarding_notes) ·
[WhatsApp +86 199 0379 9558](https://wa.me/8619903799558)
