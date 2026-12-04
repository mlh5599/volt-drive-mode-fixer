"""Test helper: give a VehicleState a settled, non-advancing 0x3F9 counter.

The ICE gate fails closed on an unknown engine state, and an engine reading
is only known once the 0x3F9 run counter has been watched for
``ENGINE_COUNTER_IDLE_S``. Tests about something other than the engine use
this to put the car in the ordinary "engine confirmed off" state, without
having to fake a clock. An explicit ``EngineState.RUNNING`` still wins.
"""
import time

from voltdmf.state import ENGINE_COUNTER_IDLE_S, VehicleState


def settle_engine_counter(st: VehicleState, value: int = 0) -> VehicleState:
    st.engine_run_counter = value
    st.engine_counter_seen_monotonic = time.monotonic() - ENGINE_COUNTER_IDLE_S - 1.0
    st.engine_counter_moved_monotonic = None
    return st
