# riscv-verilog-cpu
Individual Project: Designing and verifying a 32-bit RISC-V processor in Verilog to explore digital logic, computer architecture, RTL design and hardware simulation. 


How our CPU works
Program counter -> Instruction Memory -> Instruction Decoder -> Register File -> ALU
                                                             -> Control unit    

Program Counter: determines where to look (32 bit address)
Instruction Memory: determines what instruction is stored (32 bit instruction)
Instruction Decoder: extracts relevant information from the instruction 
