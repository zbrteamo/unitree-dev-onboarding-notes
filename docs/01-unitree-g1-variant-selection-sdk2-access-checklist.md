# Which Unitree G1 Should You Buy for Development? Variant Selection and SDK2 Access Checklist

**Direct answer:** buy an unlocked EDU-class trim (G1 EDU, G1+, G1-D, or G1-Comp) if you need low-level control, because only these trims support SDK2, DDS, and ROS 2 access, while the standard 23-DoF Unitree G1 uses a closed low-level interface. G1 EDU (23-43 DoF) is the research default, G1+ adds 2 neck DoF and continuous external power, G1-D is the wheeled dual-arm platform, and G1-Comp adds a Jetson Orin NX (100 TOPS) with the RoboCup SDK. Getting SDK2 access confirmed in writing before the purchase order avoids the most expensive mistake.

![Official Unitree G1 EDU](https://www.lllrobots.com/assets/unitree_official/g1-edu/card.jpg)

![Official Unitree G1-D wheeled dual-arm platform](https://www.lllrobots.com/assets/unitree_official/g1-d/card.png)
![Official Unitree Dex3-1 three-finger hand](https://www.lllrobots.com/assets/unitree_official/dex3-1/card.png)

## 1. Selection matrix for the five G1 trims

Figures come from Unitree's official public specifications. Options such as waist DoF, wrists, and hands change the final configuration and are confirmed per order.

| Trim | Body and DoF | Torque and payload | Compute and SDK | Power and warranty | Pick it when |
| --- | --- | --- | --- | --- | --- |
| **G1 Standard** | 1320 x 450 x 200 mm, ~35 kg, 23 DoF | 90 N·m knee, ~2 kg arm payload | 8-core CPU, depth camera, 3D LiDAR, 4-mic array. Low-level SDK not exposed. | 9000 mAh quick-swap battery, ~2 h; 8-month warranty | Showcases, interaction demos, and first-contact pilots where nobody writes controllers |
| **G1 EDU** | Same envelope, ~35 kg+, 23-43 DoF (optional 3-DoF waist, 2-DoF wrists, Dex3-1 hands) | 120 N·m knee, ~3 kg arm payload | 8-core CPU + optional NVIDIA Jetson Orin. Full secondary-development interfaces: high- and low-level control, DDS, ROS 2 ecosystem. | 9000 mAh quick-swap, ~2 h with spare-pack swapping; 18-month warranty | University labs, RL and teleoperation research, multi-unit fleets |
| **G1+** | 1340 x 450 x 200 mm, 25 DoF standard / 25-45 DoF EDU (adds 2 neck DoF) | Shoulder and waist peak torque +110%; arm torque +43%; ~3 kg standard / ~4 kg EDU payload | Binocular camera, wide-angle mono camera, 6-mic array with DOA localisation | Supports continuous external power for long-duty benches | Teams running multi-hour desk-side experiments that need stronger shoulders and a neck |
| **G1-D** | Wheeled dual-arm platform, 19-21 DoF excluding end-effectors; 0-2 m vertical workspace | Up to ~4 kg per arm; chassis up to 1.5 m/s with in-place 360° rotation | Head stereo camera + chest wide-angle camera; flagship chassis adds LiDAR, depth camera, and bump sensors | 9 Ah upper battery (~2 h, external supply possible); 30 Ah chassis battery (~6 h); 12-month warranty | Manipulation research and data collection at counter, bench, and shelf height |
| **G1-Comp** | Same envelope, ~35 kg+, 25-45 DoF | 120 N·m knee, ~3 kg arm payload | NVIDIA Jetson Orin NX (100 TOPS); RoboCup SDK with YOLO11 vision, localisation, and motion-control APIs; `unitree_rl_gym` with Isaac Gym and MuJoCo | ~2 h runtime, quick-swap and fast charge | University competition teams and multi-agent athletics research |

## 2. A five-question selection flow

1. **Will anyone write a controller?** If the robot only walks, waves, and answers visitors, Standard can be enough. The moment a student, postdoc, or contractor must send joint commands or run a trained policy, choose an EDU-class trim: the low-level interface is simply not there on Standard.

2. **How long does the robot run per session?** A 9000 mAh pack gives roughly two hours. For all-afternoon fixed-station experiments, G1+ and the G1-D upper body support continuous external supply, which removes battery swapping from your protocol and from your results variance.

3. **Locomotion or manipulation?** For walking, balance, or whole-body policies, stay on a legged trim. For reaching shelves and counters with two arms across a 0-2 m vertical workspace, G1-D's lift column and wheeled base remove locomotion from the problem.

4. **Is there a competition or a fleet?** RoboCup-style events call for G1-Comp. For three or more units, budget spare battery packs and a repeatable provisioning flow (JetPack 6 provisioning, CycloneDDS 0.10.2 setup, and ECID-bound hardening can be automated with GUMA Robots Studio on EDU-class units).

5. **Who supports you after delivery?** The first weeks go to network discovery, Python and DDS version pinning, joint-index tables, and safe power-up. See [the ROS 2 and CycloneDDS checklist](02-ros2-cyclonedds-low-level-troubleshooting-checklist.md).

## 3. Pre-purchase checklist: prove SDK2 access before the purchase order

| Check | What to put in writing | What goes wrong if you skip it |
| --- | --- | --- |
| 1. Trim name on the quote | The quote and invoice name the exact trim (for example G1 EDU, not just "G1") and list optional modules | A Standard unit arrives for a project that needs low-level control |
| 2. SDK2 and DDS access statement | Written confirmation that high- and low-level control, DDS topics, and ROS 2 interfaces are enabled on the delivered unit | Weeks lost discovering that the interface you planned around is locked |
| 3. Compute option | Whether the Jetson Orin module is included, which JetPack release ships, and who provisions it | Your perception stack does not fit the onboard budget, or the OS image drifts |
| 4. Power plan | Number of spare packs, charger count, and whether external power is supported on your trim | Experiments are interrupted every two hours and results become hard to compare |
| 5. Safety and handling | A load-rated gantry or harness, a hardware e-stop within reach, and a floor that tolerates falls during first runs | First-run falls damage hands, covers, or the floor of a shared lab |
| 6. Delivery and warranty terms | Delivery schedule, firmware version at hand-over, and the warranty period for your trim (18 months for EDU per official specifications) | Support disputes about what was promised at order time |

## 4. Honest engineering boundaries

- Standard is not a research trim: it cannot host custom controllers or trained locomotion policies.
- Do not plan around upgrading a Standard unit to EDU later; specify EDU on the first quote and get any upgrade path confirmed in writing.
- Dual-arm picking on G1-D and G1 EDU is scoped as milestone-based research proof-of-concept work, not a production guarantee.
- Physical safety is never replaced by software: use a gantry or harness, a hardware e-stop, and a clear perimeter during bring-up on every trim.

---

**Choosing a trim for a lab or pilot?** Tell GUMA Robotics your country, team size, and target workload and an engineer replies in writing within one business day.
[Get an itemized quote](https://www.lllrobots.com/en/contact.html?utm_source=github&utm_medium=repo_docs&utm_campaign=unitree_dev_onboarding_notes) ·
[Full guide on lllrobots.com](https://www.lllrobots.com/en/insights/unitree-g1-variant-selection-sdk2-access-lab-checklist.html?utm_source=github&utm_medium=repo_docs&utm_campaign=unitree_dev_onboarding_notes) ·
[WhatsApp +86 199 0379 9558](https://wa.me/8619903799558)
