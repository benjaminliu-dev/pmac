# top = tt_um_pmac

from cocotb.clock import Clock
from cocotb.triggers import FallingEdge, RisingEdge, Timer
import cocotb

# (A, B, C) per core -> acc = A*B + C
VECTORS = [(1, 3, 2), (2, 3, 1), (4, 5, 6), (-2, 3, 0)]

# 12 bytes out, (uo_out, uio_out) per readout cycle 8..13
EXPECTED = [
    (0x05, 0x00),
    (0x00, 0x07),
    (0x00, 0x00),
    (0x1A, 0x00),
    (0x00, 0xFA),
    (0xFF, 0xFF),
]


async def tick(dut, ui, uio):
    # set pins for this cycle, then let one clock edge happen
    dut.ui_in.value = ui
    dut.uio_in.value = uio
    await RisingEdge(dut.clk)
    await FallingEdge(dut.clk)


def word(a, b, c):
    # pack signed A, B, C into one 24-bit word
    return ((a & 0xFF) << 16) | ((b & 0xFF) << 8) | (c & 0xFF)


@cocotb.test()
async def e2e_test(dut):
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.ena.value = 1
    dut.rst_n.value = 0

    await Timer(1, unit="ns")
    cocotb.start_soon(Clock(dut.clk, period=31.25, unit="ns").start())

    # reset for one cycle, release on falling edge -> now in cycle 0
    await RisingEdge(dut.clk)
    await FallingEdge(dut.clk)
    dut.rst_n.value = 1
    assert int(dut.uio_oe.value) == 0, "uio should be input after reset"

    words = [word(a, b, c) for (a, b, c) in VECTORS]

    # ---- Frame 1: data + Compute ----
    for i in range(6):
        n = [(w >> (20 - 4 * i)) & 0xF for w in words]  # MSB nibble first
        await tick(dut, n[0] | (n[1] << 4), n[2] | (n[3] << 4))
    await tick(dut, 0b11, 0)  # cycle 6: Compute
    await tick(dut, 0, 0)     # cycle 7: MAC enabled

    # ---- Frame 2: zeros + Output ----
    for i in range(6):
        await tick(dut, 0, 0)
    await tick(dut, 0b10, 0)  # cycle 6: Output
    await tick(dut, 0, 0)     # cycle 7: TDR loads

    # ---- Readout: cycles 8..13 ----
    received = []
    for i in range(6):
        assert int(dut.uio_oe.value) == 0xFF, f"uio_oe not output at cycle {8 + i}"
        received.append((int(dut.uo_out.value), int(dut.uio_out.value)))
        await tick(dut, 0, 0)

    dut._log.info(f"received: {[(hex(a), hex(b)) for a, b in received]}")

    # cycle 14: turnaround, uio back to input
    assert int(dut.uio_oe.value) == 0, "uio should be input after readout"

    assert received == EXPECTED, f"got {received}, expected {EXPECTED}"