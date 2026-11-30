# Sim-to-Real Safety Gates for Unitree G1, H2, and H2-X

**Direct answer:** four gates stand between a generated or trained policy and a physical Unitree robot: a static `deploy.yaml` and joint-order audit with 25% ankle and hip torque headroom, domain-randomized simulation screening (friction 0.45-1.15, 0-15 ms actuator delay), hardware auto-damping at 60 degrees tilt for 0.30 s with an independent e-stop, and a clear platform scope. This applies to open-source Movens-5M / Movens-Zero motions (`arXiv:2610.41877`) and to `unitree_rl_mjlab` or Isaac Lab policies, and mid-size G1 hyperparameters do not transfer to full-size H2 or H2-X.

![Official Unitree H2 full-size humanoid](https://www.lllrobots.com/assets/unitree_official/h2/card.jpg)

![Official Unitree H2-X full-size research humanoid](https://www.lllrobots.com/assets/unitree_official/h2-x/card.jpg)
![Official Unitree H1-2 full-size humanoid](https://www.lllrobots.com/assets/unitree_official/h1-2/card.jpg)

## 1. Why raw trajectories and policies break real hardware

1. **Joint-order and `deploy.yaml` scaling mismatch (`unitree_rl_mjlab#32`, `#68`).** Moving between `g1_23dof` and 29-DoF profiles without reconciling index order, waist action scale, and standing offsets turns a harmless simulated torso twist into a center-of-mass collapse.

2. **Ankle torque saturation on slick floors (`#68`).** Models trained on idealized friction often emit sharp pivots or single-foot taps. On marble or stage flooring, `ankle_pitch` and `ankle_roll` saturate at contact transitions.

3. **Python CycloneDDS lifecycle segfaults (`unitree_sdk2_python#197`, `#198`).** Garbage collection reclaiming a publisher handle or `LowCmd` object inside a high-frequency loop kills the command stream mid-motion. See [the ROS 2 checklist](02-ros2-cyclonedds-low-level-troubleshooting-checklist.md).

4. **Static playback with no locomotion integration.** A script that replays one sequence without a state machine bound to locomotion control forces a service restart before the robot can walk again.

5. **Full-size inertia and footstrike shock.** H2 and H2-X carry more mass at a higher center of mass; impact loads and friction sensitivity grow accordingly. Policies without mass, delay, damping, and friction randomization can resonate on real lab flooring.

## 2. The four-gate matrix

| Gate | Failure it blocks | Criteria we use | Scope note |
| --- | --- | --- | --- |
| **1. Static config and kinematics audit** | Index shifts, single-frame spikes, velocity overruns | Per-joint DoF order audit, waist action scale cap, frame-to-frame velocity and acceleration clamping, 25% ankle/hip torque headroom | G1 EDU 23/29 DoF with Dex3-1 / Dex5-1; G1-D validated against its wheeled dual-arm profile; H2 / H2-X against the model definitions in `unitree_rl_mjlab` (commit `f954f6e2`) |
| **2. Domain-randomized simulation** | Falls, self-collisions, center-of-mass excursions | Friction 0.45-1.15, actuator delay 0-15 ms, payload mass perturbation about 10%, self-collision rejection; MuJoCo plus SONIC v1.1 (and Isaac Lab for training) | A simulation-screened pool is not a real-robot-tested pool; rehearse on the target floor |
| **3. Hardware damping and e-stop** | Motor sweeps or reducer damage after a slip or network stall | Torso tilt of 60° or more for 0.30 s triggers auto-damping and a damping lock; independent high-priority e-stop; `fsync` incident log; protection runs outside upper-level Python processes | Gantry harness required for H2 / H2-X |
| **4. Platform scope and hot switching** | Reboot blackouts, cloned-image DDS storms, wrong platform for the job | Zero-reboot switching between locomotion and custom motion on G1; Ubuntu 20.04 / 22.04 (JetPack 6) provisioning with ECID binding | Multi-unit choreography targets safety-gated **G1**; **H2 / H2-X** target full-size research, static flagship display, and custom integration |

For H2 and H2-X follow a three-stage discipline: domain-randomized simulation, low-gain gantry stand-up, then progressive torque-limit release.

## 3. Copy-paste gates

- [`configs/motion_safety_gate.yaml`](../configs/motion_safety_gate.yaml): custom whole-body motions on G1.
- [`configs/h2_h2x_mjlab_sim2real_gate.yaml`](../configs/h2_h2x_mjlab_sim2real_gate.yaml): full-size H2 / H2-X policy bring-up.

```bash
# Verify the unitree_rl_mjlab commit baseline and H2/H2-X config fingerprints
git log -n 3 --oneline && sha256sum configs/*h2*.yaml

# Verify the exported ONNX policy input names match the physical robot DoF layout
python3 -c "import onnx; m=onnx.load('policy.onnx'); print([i.name for i in m.graph.input])"

# Audit real-time control isolation and memory headroom before enabling actuators
uname -a && nproc && free -h
```

## 4. Honest boundaries

- GUMA Motion Studio's 140,946-clip pool (178,736 windows) is simulation-screened with 8-machine parallel MuJoCo plus SONIC v1.1. It is **not** 140,946 individually real-robot-tested clips; every sequence still gets physical rehearsal before public use.
- Dual-arm autonomous box carrying, autonomous item exploration, and visual-language navigation are research and proof-of-concept work.
- Unitree Go2 and Go2-W stay on closed factory WebRTC, outside remote SSH fleet automation.

---

**Want to see Unitree hardware and the system running?** Visit the GUMA Robotics Shanghai Showroom or try the browser demo.
[Request a lab or pilot quote](https://www.lllrobots.com/en/contact.html?utm_source=github&utm_medium=repo_docs&utm_campaign=unitree_dev_onboarding_notes) ·
[Full G1 guide](https://www.lllrobots.com/en/insights/movens-zero-unitree-g1-safe-motion-sim2real-guide.html?utm_source=github&utm_medium=repo_docs&utm_campaign=unitree_dev_onboarding_notes) ·
[Full H2 / H2-X guide](https://www.lllrobots.com/en/insights/unitree-h2-h2x-rl-mjlab-sim2real-research-guide.html?utm_source=github&utm_medium=repo_docs&utm_campaign=unitree_dev_onboarding_notes) ·
[WhatsApp +86 199 0379 9558](https://wa.me/8619903799558)
