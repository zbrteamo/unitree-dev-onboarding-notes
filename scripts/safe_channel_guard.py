"""safe_channel_guard.py

Example pattern that avoids unitree_sdk2_python#197 (Python GC teardown segfault):
never rely on implicit garbage collection to destroy DDS handles; always Close() explicitly.

Adjust the NIC name and message type for your platform (unitree_hg for humanoids, unitree_go for quadrupeds).
"""

from unitree_sdk2py.core.channel import ChannelFactoryInitialize, ChannelSubscriber
from unitree_sdk2py.idl.unitree_hg.msg.dds_ import LowState_

NIC = "enp3s0"  # the interface facing the robot

ChannelFactoryInitialize(0, NIC)
sub = ChannelSubscriber("rt/lowstate", LowState_)
try:
    sub.Init()
    msg = sub.Read(timeout=2.0)
    print("tick:", getattr(msg, "tick", None))
finally:
    # Explicitly release the underlying DDS handles before the interpreter exits.
    sub.Close()
