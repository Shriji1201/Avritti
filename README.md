The rapid growth of IoT and embedded devices has made it important to identify genuine
devices and block cloned or counterfeit ones. Most devices use an ID or secret key stored
in non-volatile memory such as Flash or EEPROM, which can be probed, copied or
extracted. Small IoT devices also lack the power and area for heavy security hardware.
This project presents the design and FPGA implementation of a Ring Oscillator Physical
Unclonable Function (RO-PUF) based device fingerprinting engine. A PUF does not store
an identity; it measures one from tiny, random manufacturing differences that make every
chip slightly different. In a ring oscillator, these differences change gate delay, so identical
oscillators run at slightly different frequencies on each chip.
The engine has sixteen five-stage ring oscillators with enable inputs. Two 16:1 multiplexers
select a pair, and two 16-bit counters count the cycles of the selected oscillators over the
same fixed time window. A comparator outputs 1 if oscillator A counted more cycles than
B, otherwise 0. A finite state machine (FSM) controls pair selection, counter clearing,
counting, comparing and storing the bit. Repeated 64 times at 54 clock cycles per bit, this
builds a 64-bit fingerprint. The design is written in Verilog as separate modules connected
by one testbench.
In simulation, each oscillator is given a different gate delay to imitate different chips, and
random jitter imitates noise. Four illustrative fingerprints differed in 51.6% of their bits on
average, and with jitter one fingerprint changed in 3 of 64 bits (95.3% reliability). These
are preliminary figures, not final hardware statistics.
The design was synthesized with Intel Quartus Prime and implemented on a Terasic DE2i-
150 board with an Altera Cyclone IV GX FPGA, allowing tests on real silicon. The work
also addresses ties, layout bias, noise, aging and the limited randomness of bits from
overlapping pairs. The fingerprint supports identification, authentication and key
generation without storing any secret in memory, contributing to SDG 9, SDG 16 and SDG
12.
