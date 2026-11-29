# Verification checklist

- [ ] Add rtl/*.v as Vivado Design Sources.
- [ ] Add sim/*_tb.v as Simulation Sources.
- [ ] Set alu_tb as simulation top and run Behavioral Simulation.
- [ ] Confirm the ALU testbench prints PASS.
- [ ] Run logic_gates_tb and full_adder_tb.
- [ ] Inspect the synthesized RTL schematic.
- [ ] Complete and verify official Arty A7-100T XDC pin mappings.
- [ ] Run synthesis and implementation.
- [ ] Generate bitstream and test on the physical FPGA board.
