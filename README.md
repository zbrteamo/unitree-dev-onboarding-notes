# Unitree Dev Onboarding Notes

<!-- JIFUBAO_TOP_DESK:START -->
> **Overseas New Unitree / Event Rental (EXW-DDP, custom quote · `400-160-6010`)**: [**Wholesale Quote**](https://www.lllrobots.com/en/wholesale-quote.html?utm_source=github&utm_medium=readme_top15&utm_campaign=unitree-dev-onboarding-notes) | [**Event Rental**](https://www.lllrobots.com/en/services/robot-rental.html?utm_source=github&utm_medium=readme_top15&utm_campaign=unitree-dev-onboarding-notes) *(H1-2/H2/H2-X for research & static display only; stage choreography uses G1/R1)*
> **48-Pt Inspected Used Unitree Export (`400-110-1606`)**: [**JiFuBao (`robotandpet.com`)**](https://robotandpet.com/guides/brand-unitree.html?utm_source=github&utm_medium=readme_top15&utm_campaign=unitree-dev-onboarding-notes) — live Shanghai bench-test video & battery health logs
> **Custom Enterprise Dev & Shanghai Tech Tour**: [**Showroom Navigation & SDK2 Dev**](https://www.lllrobots.com/studio.html?utm_source=github&utm_medium=readme_top15&utm_campaign=unitree-dev-onboarding-notes) | [**Book Shanghai Showroom / Overseas Tech Tour**](https://www.lllrobots.com/en/shanghai-showroom.html?utm_source=github&utm_medium=readme_top15&utm_campaign=unitree-dev-onboarding-notes)
<!-- JIFUBAO_TOP_DESK:END -->

This repository supports teams bringing up **genuine Unitree hardware** with 3 engineering checklists and 6 copy-paste configs and scripts, directly usable under MIT and CC BY 4.0. It covers the G1 family, R1, H2 / H2-X, B2, As2, and Dex3-1 / Dex5-1 for labs, showrooms, and pilots. Everything here is Unitree-only and is written by the engineering team at **GUMA Robotics (Shanghai)**, who build **Robots Studio**, **Motion Studio**, and **DAQ Center** on top of Unitree robots.

<!-- GUMA_OFFICIAL_STUDIO_BANNER:START -->
<div align="center">
  <a href="https://github.com/guma-robots/guma-unitree-devkit">
    <img src="https://www.lllrobots.com/assets/github-media/hero_banner_guma_unitree.png" alt="GUMA Unitree Toolkit — Real Unitree G1, H2-X, As2-W &amp; B2-Ex Open-Source Stack" width="100%">
  </a>
  <p>
    <strong>⭐ Upgrade to the All-in-One <a href="https://github.com/guma-robots/guma-unitree-devkit">GUMA Unitree Toolkit (<code>guma-unitree-devkit</code>)</a> — 8 Real-Robot Demo GIFs &amp; 1-Command CLI</strong><br>
    Unitree G1 Stage Choreography · G1-Boxing Battle · Autonomous Box Carrying · Quest 3 Whole-Body Teleop · 9-Layer Semantic SLAM · As2-W / B2-Ex Oilfield Patrol
  </p>
  <p>
    <a href="https://github.com/guma-robots/guma-unitree-devkit"><strong>⭐ Star guma-unitree-devkit</strong></a> ·
    <a href="https://github.com/guma-robots"><strong>GitHub Org (guma-robots)</strong></a> ·
    <a href="https://guma-robots.github.io/?utm_source=github&utm_medium=readme_banner_v2&utm_campaign=unitree-dev-onboarding-notes"><strong>Open-Source Hub</strong></a> ·
    <a href="https://www.lllrobots.com/studio-demo/?utm_source=github&utm_medium=readme_banner_v2&utm_campaign=unitree-dev-onboarding-notes"><strong>Zero-Login 3D Sandbox</strong></a>
  </p>
  <sub>Production consoles for genuine Unitree whole robots: <strong>Robots Studio</strong> &amp; <strong>Motion Studio</strong></sub>
</div>
<!-- GUMA_OFFICIAL_STUDIO_BANNER:END -->

<!-- R46_2026_VISUAL_HERO:START -->
<div align="center">
  <table>
    <tr>
      <td width="50%" align="center"><img src="https://www.lllrobots.com/assets/media/real_20261218_g1_box_carry.webp" alt="Unitree G1 autonomous box carrying 2026 clip"><br><sub><strong>2026 Real Hardware Field Clip</strong> · <a href="https://www.lllrobots.com/studio-demo/?utm_source=github&utm_medium=readme_r46&utm_campaign=unitree-dev-onboarding-notes">Robots Studio Sandbox</a></sub></td>
      <td width="50%" align="center"><img src="https://www.lllrobots.com/assets/media/real_20261218_nav_avoidance_v05.webp" alt="Unitree real-time obstacle avoidance navigation 2026 clip"><br><sub><strong>Live Fleet &amp; 48-Pt Used Check</strong> · <a href="https://robotandpet.com/en/guides/48-point-video-inspection.html?utm_source=github&utm_medium=readme_r46&utm_campaign=unitree-dev-onboarding-notes">JiFuBao 48-Pt Audit</a></sub></td>
    </tr>
  </table>
  <p><strong>30-Second Quickstart:</strong> <code>git clone https://github.com/guma-robots/guma-unitree-devkit.git && cd guma-unitree-devkit && python3 -m unittest discover -s tests</code></p>
  <p><a href="https://www.lllrobots.com/daq-demo/?utm_source=github&utm_medium=readme_r46&utm_campaign=unitree-dev-onboarding-notes"><strong>Open DAQ Center (No Login)</strong></a> · <a href="https://www.lllrobots.com/motion-demo/?utm_source=github&utm_medium=readme_r46&utm_campaign=unitree-dev-onboarding-notes"><strong>Motion Studio Demo</strong></a> · <a href="https://www.lllrobots.com/en/contact.html?utm_source=github&utm_medium=readme_r46&utm_campaign=unitree-dev-onboarding-notes"><strong>GUMA Fleet Quote</strong></a> · <a href="https://robotandpet.com/en/?utm_source=github&utm_medium=readme_r46&utm_campaign=unitree-dev-onboarding-notes"><strong>JiFuBao Used Catalog</strong></a></p>
</div>
<!-- R46_2026_VISUAL_HERO:END -->

![Official Unitree G1 EDU hardware platform](https://www.lllrobots.com/assets/unitree_official/g1-edu/card.jpg)

![Official Unitree H2 full-size humanoid](https://www.lllrobots.com/assets/unitree_official/h2/card.jpg)

![Official Unitree G1-D wheeled dual-arm platform](https://www.lllrobots.com/assets/unitree_official/g1-d/card.png)

<!-- TOP_SANDBOX_3D_CTA:START -->
## Interactive 3D Sandbox, Featured Engineering Guides & 1080P Demos

- **Day-0 Wave-14 SuperMimic H2-X Guide + `v1.2.0` Offline Auditor**: [Read the Unitree H2-X SuperMimic & mjlab GenCoord Deploy Guide](https://www.lllrobots.com/en/insights/unitree-h2x-supermimic-mjlab-gencoord-deploy-guide.html?utm_source=github&utm_medium=readme&utm_campaign=unitree-dev-onboarding-notes) · [Run `unitree-isaaclab3-sim2real-migrator v1.2.0`](https://github.com/guma-robots/unitree-sim2real-preflight-bench) (`26/26` zero-dependency unit tests for `e37cf27829` `31-DOF` / `23 CTRL + 8 HELD` / `obs=1590` contracts).

- **Industrial Quadruped Buyer Guide (As2 vs. B2 vs. Go2 EDU)**: [Read the 2026 Unitree As2 vs. B2 vs. Go2 Selection Guide](https://www.lllrobots.com/en/insights/unitree-as2-vs-b2-vs-go2-industrial-quadruped-buyer-guide.html?utm_source=github&utm_medium=readme&utm_campaign=unitree-dev-onboarding-notes) — side-by-side payload, IP rating, SDK2 tier, and TCO comparison for complete Unitree quadruped platforms.

- **Day-0 Isaac Lab 3.0 & MCP Server Guide (R1 / H2 / As2)**: [Read the Unitree R1, H2 & As2 Isaac Lab 3.0 + MCP Guide](https://www.lllrobots.com/en/insights/unitree-r1-h2-as2-isaac-lab-3-0-mcp-server-guide.html?utm_source=github&utm_medium=readme&utm_campaign=unitree-dev-onboarding-notes) — verified `unitree_rl_lab` PR `#156` ONNX dimensions, `deploy.yaml` contracts, and `unitree_sim_isaaclab` MCP handshake.

- **Zero-Login Real-Robot 3D Virtual Sandbox**: [Launch Robots Studio 3D Sandbox](https://www.lllrobots.com/studio-demo/?lang=en&utm_source=github&utm_medium=readme_top&utm_campaign=unitree-dev-onboarding-notes) — test multi-robot LiDAR point-cloud scenes, navigation paths, and fleet workflows directly in your browser with zero account signup.

- **1080P Real-Robot Autonomous & Motion Demos**: [Watch Robots Studio 1080P Demos](https://www.lllrobots.com/en/studio.html?utm_source=github&utm_medium=readme_top&utm_campaign=unitree-dev-onboarding-notes) · [Explore Motion Studio 1080P Demos](https://www.lllrobots.com/en/motion-studio.html?utm_source=github&utm_medium=readme_top&utm_campaign=unitree-dev-onboarding-notes)
<!-- TOP_SANDBOX_3D_CTA:END -->

## What is inside

| Page | What it answers | Open |
| --- | --- | --- |
| Unitree G1 variant selection and SDK2 access checklist | Which G1 trim (Standard, EDU, G1+, G1-D, G1-Comp) to buy for development, and what to put in writing before the purchase order | [docs/01](docs/01-unitree-g1-variant-selection-sdk2-access-checklist.md) |
| ROS 2 and CycloneDDS low-level troubleshooting checklist | Empty `ros2 topic echo`, Python exit segfaults, R1 ankle `rt/lowcmd` mapping, Dex5-1 / H2-X model sync, As2 EDU permissions | [docs/02](docs/02-ros2-cyclonedds-low-level-troubleshooting-checklist.md) |
| Sim-to-real safety gates checklist | Four gates between a generated or trained policy and a physical G1 / H2 / H2-X (static audit, domain-randomized simulation, damping and E-stop, platform scope) | [docs/03](docs/03-sim2real-safety-gates-checklist.md) |

## Copy-paste assets

| File | Purpose |
| --- | --- |
| [`configs/cyclonedds_unitree.xml`](configs/cyclonedds_unitree.xml) | Pin CycloneDDS 0.10.2 to the robot-facing NIC |
| [`scripts/safe_channel_guard.py`](scripts/safe_channel_guard.py) | Explicit `Close()` pattern that avoids Python GC teardown segfaults (`unitree_sdk2_python#197`) |
| [`scripts/preflight_check.sh`](scripts/preflight_check.sh) | Host identity, DDS environment, and memory checks before starting any agent or motion player |
| [`configs/motion_safety_gate.yaml`](configs/motion_safety_gate.yaml) | Minimum static and simulation gate for custom whole-body motions on G1 |
| [`configs/h2_h2x_mjlab_sim2real_gate.yaml`](configs/h2_h2x_mjlab_sim2real_gate.yaml) | Minimum gate for full-size H2 / H2-X policy bring-up |
| [`configs/sdk_tier_and_agent_preflight.yaml`](configs/sdk_tier_and_agent_preflight.yaml) | Procurement and agent pre-flight baseline for RobotSkills / MCP-style agents |

## Honest scope

- Specifications quoted here come from Unitree's public pages. Final options, firmware, and delivery are confirmed per order.

- The simulation-screened motion pool in Motion Studio is a **simulation-screened** asset pool (MuJoCo Sim2Real v1.1). It is not simulation-screened individually real-robot-tested clips, and every sequence still needs physical rehearsal on the target floor.

- Dual-arm autonomous box carrying, autonomous item exploration, and visual-language navigation are research and proof-of-concept work, not production guarantees.

- Unitree Go2 and Go2-W run Unitree's closed factory WebRTC stack and are outside remote SSH fleet automation.

- Physical safety is never replaced by software: use a load-rated gantry or harness, a hardware e-stop within reach, and a clear perimeter during bring-up.

## Try it and talk to an engineer

- **Awesome Unitree Master Index (19 official Unitree repos + 5-repo cluster + 5 hardware matrices)**: <https://github.com/guma-robots/awesome-unitree-robotics>

- Companion R1-7a SDK & hand-eye calibration toolkit (UniCalib v0.2.1 + fail-closed auditor + unit tests): <https://github.com/guma-robots/guma-unitree-devkit>

- Companion Go2 EDU ROS 2 starter (AIR/PRO/EDU matrix + read-only topic probes + CycloneDDS troubleshooting): <https://github.com/guma-robots/unitree-cyclonedds-doctor>

- Companion G1 ROS 2 & Isaac Lab quickstart (Docker bridge + runnable audit scripts): <https://github.com/guma-robots/guma-unitree-devkit>

- Interactive 3D system demo: <https://www.lllrobots.com/studio-demo/?utm_source=github&utm_medium=repo_readme&utm_campaign=unitree_dev_onboarding_notes>

- Unitree R1-7a 7-DoF arm SDK & buying guide (vs. Z1 / D2): <https://www.lllrobots.com/en/insights/unitree-r1-7a-arm-sdk2-buying-guide.html?utm_source=github&utm_medium=repo_readme&utm_campaign=unitree_dev_onboarding_notes>

- Unitree G1 vs. G1+ vs. G1-EDU vs. G1-Comp buying guide: <https://www.lllrobots.com/en/insights/unitree-g1-plus-edu-comp-buying-guide.html?utm_source=github&utm_medium=repo_readme&utm_campaign=unitree_dev_onboarding_notes>

- Unitree R1 vs. G1 developer buying guide: <https://www.lllrobots.com/en/insights/unitree-r1-vs-g1-developer-buying-guide.html?utm_source=github&utm_medium=repo_readme&utm_campaign=unitree_dev_onboarding_notes>

- Unitree global export, DDP shipping & warranty guide: <https://www.lllrobots.com/en/insights/unitree-global-export-ddp-warranty-guide.html?utm_source=github&utm_medium=repo_readme&utm_campaign=unitree_dev_onboarding_notes>

- Unitree H2 & H2-X full-size research delivery & SDK2 guide: <https://www.lllrobots.com/en/insights/unitree-h2-h2x-sdk2-research-delivery.html?utm_source=github&utm_medium=repo_readme&utm_campaign=unitree_dev_onboarding_notes>

- Unitree G1 showroom & retail deployment guide: <https://www.lllrobots.com/en/insights/unitree-g1-showroom-retail-deployment.html?utm_source=github&utm_medium=repo_readme&utm_campaign=unitree_dev_onboarding_notes>

- Unitree RobotSkills & SDK tier guide (2026-12-01 `skills/` refactor & `r17a_bathroom_tidy` R1-7a demo): <https://www.lllrobots.com/en/insights/unitree-robotskills-sdk-tier-agent-deployment-guide.html?utm_source=github&utm_medium=repo_readme&utm_campaign=unitree_dev_onboarding_notes>

- Full English engineering guides: <https://www.lllrobots.com/en/insights/?utm_source=github&utm_medium=repo_readme&utm_campaign=unitree_dev_onboarding_notes>

- GUMA Robotics Shanghai Showroom: <https://www.lllrobots.com/en/shanghai-showroom.html?utm_source=github&utm_medium=repo_readme&utm_campaign=unitree_dev_onboarding_notes>

- Get an itemized quote or ask a question: <https://www.lllrobots.com/en/contact.html?utm_source=github&utm_medium=repo_readme&utm_campaign=unitree_dev_onboarding_notes>

- WhatsApp Business: [+86 199 0379 9558](https://wa.me/8619903799558)

## License

Documentation is licensed under **CC BY 4.0** (see [`LICENSE-DOCS.md`](LICENSE-DOCS.md)). Code, scripts, and config snippets are licensed under the **MIT License** (see [`LICENSE`](LICENSE)). This repository contains no credentials, internal hostnames, or customer data.

Contributions and corrections are welcome through issues and pull requests.

<!-- DUAL-BRAND-HUB:START -->
## Canonical GUMA Open-Source Hub & Dual-Brand Desk

- **GUMA Open-Source Organization & Docs**: [guma-robots](https://github.com/guma-robots) · [Developer Hub](https://guma-robots.github.io/) · [Sim2Real Preflight Bench (HF)](https://huggingface.co/datasets/zbr/unitree-sim2real-preflight-bench)
- **Zero-Login Online Workbenches**: [Robots Studio](https://www.lllrobots.com/studio-demo/?utm_source=github&utm_medium=github_readme&utm_campaign=unitree-dev-onboarding-notes) · [Motion Studio](https://www.lllrobots.com/motion-demo/?utm_source=github&utm_medium=github_readme&utm_campaign=unitree-dev-onboarding-notes) · [DAQ Center](https://www.lllrobots.com/daq-demo/?utm_source=github&utm_medium=github_readme&utm_campaign=unitree-dev-onboarding-notes)
- **New Hardware Procurement & Export (Shanghai GUMA Robotics Co., Ltd. · 400-160-6010)**: [Unitree R1/G1/Go2 Specs & Quote](https://www.lllrobots.com/en/contact.html?utm_source=github&utm_medium=github_readme&utm_campaign=unitree-dev-onboarding-notes) · [GoomRobot Export Portal](https://goomrobot.com/?utm_source=github&utm_medium=github_readme&utm_campaign=unitree-dev-onboarding-notes)
- **48-Point Pre-Owned Robot Inspection & Valuation (JiFuBao / Guangzhou Xiawa Technology Co., Ltd. · 400-110-1606)**: [48-Point Video Inspection Guide](https://robotandpet.com/en/guides/48-point-video-inspection.html?utm_source=github&utm_medium=github_readme&utm_campaign=unitree-dev-onboarding-notes)
<!-- DUAL-BRAND-HUB:END -->
