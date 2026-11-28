# top = mac::mac

from cocotb.clock import Clock
from cocotb.triggers import FallingEdge, RisingEdge, Timer
from spade import SpadeExt
import cocotb


@cocotb.test()
async def test_mac_accumulation(dut):
    s = SpadeExt(dut)
    clk = dut.clk_i
    s.i.rst_n = "false"
    s.i.en_n = "false"
    s.i.bias = "0"
    s.i.di_a = "0"
    s.i.di_b = "0"
    s.i.oe = "false"
    await Timer(1, unit="ns")
    cocotb.start_soon(Clock(clk, period=31.25, unit="ns").start())
    await RisingEdge(clk)
    await FallingEdge(clk)
    assert int(dut.out_o.value) == 0

@cocotb.test()
async def test_mac_accumulate_and_hold(dut):
    s = SpadeExt(dut)
    clk = dut.clk_i
    s.i.rst_n = "false"
    s.i.en_n = "true"
    s.i.bias = "0"
    s.i.di_a = "0"
    s.i.di_b = "0"
    await Timer(1, unit="ns")
    cocotb.start_soon(Clock(clk, period=31.25, unit="ns").start())
    await RisingEdge(clk)
    await FallingEdge(clk)
    s.i.rst_n = "true"
    s.i.di_a = "1"
    s.i.di_b = "3"
    s.i.bias = "2"
    s.i.en_n = "false"
    s.i.oe = "true"

    test_list = [5, 10, 15]

    # The core registers its operands before adding them to the accumulator.
    await RisingEdge(clk)
    await FallingEdge(clk)

    for i in range(len(test_list)):
        await RisingEdge(clk)
        await FallingEdge(clk)
        assert int(dut.out_o.value) == test_list[i]

    s.i.en_n = "true"

    assert int(dut.out_o.value) == 15

@cocotb.test()
async def test_mac_overflow(dut):
    s = SpadeExt(dut)
    clk = dut.clk_i
    s.i.rst_n = "false"
    s.i.en_n = "true"
    s.i.bias = "0"
    s.i.di_a = "0"
    s.i.di_b = "0"
    s.i.oe = "true"
    await Timer(1, unit="ns")
    cocotb.start_soon(Clock(clk, period=31.25, unit="ns").start()) 
    await RisingEdge(clk)
    await FallingEdge(clk)  
    s.i.rst_n = "true"
    s.i.en_n = "false"
    s.i.di_a = "-128"
    s.i.di_b = "-128"
    s.i.bias = "127"

    # Capture the first operands; accumulation starts on the next edge.
    await RisingEdge(clk)
    await FallingEdge(clk)

    expected_value = 0
    # Keep the same operands enabled through the wrap. The registered enable
    # and operands then advance together without a transition bubble.
    for _ in range(509):
        expected_value += 16511
        await RisingEdge(clk)
        await FallingEdge(clk)
        expected_signed = (expected_value + (1 << 23)) % (1 << 24) - (1 << 23)
        assert dut.out_o.value.to_signed() == expected_signed



    


