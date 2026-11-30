# top = tt_um_pmac

from cocotb.clock import Clock
from cocotb.triggers import FallingEdge, RisingEdge, Timer
import cocotb

VECTORS = [(1,3,2), (2,3,1), (-2, 3, 0), (-4, -9, -7)] # 5 = 0x000005, -6 = 0xFFFFFA, 7 = 0x000007, 29 = 0x00001D

EXPECTED = [(0x05, 0x00), 
            (0x00, 0x07),
            (0x00, 0x00),
            (0xFA, 0xFF),
            (0xFF, 0x1D),
            (0x00, 0x00)]

async def tick(dut, ui, uio):
    dut.ui_in.value = ui
    dut.uio_in.value = uio
    await Timer(1, unit="ns")
    await RisingEdge(dut.clk)
    await FallingEdge(dut.clk)

def word(a, b, c):
    return (((a & 0xFF) << 16) |((b & 0xFF) << 8) | (c & 0xFF))

@cocotb.test()
async def e2e_test(dut):
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.ena.value = 1
    dut.rst_n.value = 0
    await Timer(1, unit="ns")
    cocotb.start_soon(Clock(dut.clk, period=31.25, unit="ns").start())
    await RisingEdge(dut.clk)
    await FallingEdge(dut.clk)
    dut.rst_n.value = 1

    words = []

    for (a, b, c) in VECTORS:
        words.append(word(a,b,c))

    for i in range (6):
        n = [(w >> (20-4*i) & 0xF) for w in words]
        await tick(dut, n[0] | (n[1] << 4), n[2] | (n[3] << 4))
    await tick(dut, 0b11, 0)
    await tick(dut, 0, 0)

    for i in range(6):
        await tick(dut, 0, 0)
    await tick(dut, 0b10, 0)
    await tick(dut, 0, 0)

    received = []
    for i in range(6):
        assert int(dut.uio_oe.value) == 0xFF
        received.append((int(dut.uo_out.value), int(dut.uio_out.value)))
        await tick(dut, 0, 0)

    assert int(dut.uio_oe.value) == 0

    dut._log.info(f"received: {received}")

    assert received == EXPECTED


