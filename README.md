# Sequential Circuits: Latches

In this lab, you learned about the basic building block of sequential circuits: the latch.

## Rubric

|Item|Description|Value|
|-|-|-|
|Summary Answers|Your writings about what you learned in this lab.|25%|
|Question 1|Your answers to the question|25%|
|Question 2|Your answers to the question|25%|
|Question 3|Your answers to the question|25%|

## Names

Teresa Vu

## Summary

In this lab, I learned how sequential circuits work by using latches to store values. A latch can hold a value even after the input changes, which is different from combinational circuits. I implemented a D-latch and then used that idea to build a small memory system that stores 8-bit values at different addresses. This lab helped me understand how data can be written, stored, and read in digital systems.

## Lab Questions

### Why can we not just use structural Verilog to implement latches?

We cannot use structural Verilog because latches require feedback loops, which create combinational loops that Vivado flags as errors. Even if it simulates, it will not synthesize correctly. Behavioral Verilog is used instead so the tool understands it as a memory element.

### What is the meaning of always @(\*) in a sensitivity block?

always @(\*) means the block runs whenever any input changes. It automatically includes all signals used in the block, so it is mainly used for combinational logic like muxes and demuxes.

### What importance is memory to digital circuits?

Memory is important because it allows circuits to store and retain values over time instead of only reacting to current inputs. This makes it possible to build more complex systems like registers, memory units, and processors.

