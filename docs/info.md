## How it works

Four signed 8-bit multiply-accumulate cores run in parallel. Each core computes `acc += A*B + C` into a 24-bit signed accumulator (wraps on overflow).

The design runs in frames counted by an on-chip controller:

- Cycles 0-5: each core shifts in one 4-bit nibble per cycle (high nibble first) to build a 24-bit word `{A, B, C}`. Core 0 uses `ui[3:0]`, core 1 `ui[7:4]`, core 2 `uio[3:0]`, core 3 `uio[7:4]`.
- Cycle 6: the command is read from `ui[1:0]`: `00` Hold, `01` Clear, `10` Output, `11` Compute.
- Cycle 7: the command executes. Compute, Clear and Hold frames end here.
- Cycles 8-13 (Output only): the four 24-bit results are sent as 12 bytes, 2 per cycle (`uo_out` and `uio_out`), core 0 first, low byte first. `uio` switches to output during these cycles.
- Cycle 14: turnaround, `uio` returns to input.

The design is written in Spade and compiled to SystemVerilog (`src/spade.sv`).

## How to test

Release reset, then send a Compute frame: 6 cycles of nibbles, `0b11` on cycle 6, one idle cycle. Then send an Output frame (6 cycles of anything, `0b10` on cycle 6, one idle cycle) and read 6 cycles of `uo_out` / `uio_out`. Example: A=1, B=3, C=2 on core 0 gives 5, so the first byte on `uo_out` is `0x05`. See `test/test.py`.

## External hardware

None.
