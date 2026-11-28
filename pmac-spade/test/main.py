# top = tt_um_pmac

import cocotb
from cocotb.clock import Clock
from cocotb.handle import Force
from cocotb.triggers import FallingEdge, RisingEdge, Timer


@cocotb.test()
async def test_four_macs_compute_in_parallel(dut):
    """Drive the four MAC instances in parallel and check their accumulators."""
    cores = [dut.mac_0, dut.mac_1, dut.mac_2, dut.mac_3]
    cases = [
        (2, 3, 1),    # term = 7
        (-2, 4, 3),   # term = -5
        (7, -5, -2),  # term = -37
        (-8, -9, 5),  # term = 77
    ]

    # The TinyTapeout top uses #[no_mangle(all)], so its port is `clk`.
    clk = dut.clk
    cocotb.start_soon(Clock(clk, period=10, unit="ns").start())

    # Main currently ties each MAC's inputs to internal registers. Force the
    # instance ports so this test can exercise the four cores independently
    # without changing the chip-level pin mapping.
    for core, (di_a, di_b, bias) in zip(cores, cases):
        core.rst_n_i.value = Force(0)
        core.en_n_i.value = Force(1)
        core.oe_i.value = Force(1)
        core.di_a_i.value = Force(di_a & 0xFF)
        core.di_b_i.value = Force(di_b & 0xFF)
        core.bias_i.value = Force(bias & 0xFF)

    await Timer(1, unit="ns")
    await RisingEdge(clk)
    await FallingEdge(clk)

    # Release reset and enable all four accumulators on the same cycle.
    for core in cores:
        core.rst_n_i.value = Force(1)
        core.en_n_i.value = Force(0)

    # One edge captures the operands and delayed enable. Accumulation starts
    # on the following edge.
    await RisingEdge(clk)
    await FallingEdge(clk)

    expected_terms = [a * b + bias for a, b, bias in cases]
    for accumulated_terms in range(1, 5):
        await RisingEdge(clk)
        await FallingEdge(clk)
        for index, (core, term) in enumerate(zip(cores, expected_terms)):
            actual = core.out_o.value.to_signed()
            expected = accumulated_terms * term
            assert actual == expected, (
                f"mac_{index}: expected {expected} after "
                f"{accumulated_terms} terms, got {actual}"
            )
