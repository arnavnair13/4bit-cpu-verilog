
🚀 4-bit CPU Design using Verilog (Vivado)

 📌 Overview
Designed and implemented a 4-bit CPU using Verilog HDL. The system integrates an ALU, accumulator register, and flag register to perform basic arithmetic and logical operations.

🧠 Architecture
The CPU consists of the following modules:
- **ALU (Arithmetic Logic Unit)** – Performs arithmetic and logical operations  
- **Accumulator Register (ACC)** – Stores intermediate and final results  
- **Flag Register** – Maintains status flags:
  - Zero (Z)
  - Carry (C)
  - Negative (N)
  - Overflow (V)  
- **Top Module** – Integrates all components into a working system  

⚙️ Features
- Supports arithmetic operations (addition, subtraction)  
- Supports logical operations (AND, OR, XOR, XNOR)  
- Implements flag-based computation (Z, C, N, V)  
- Modular RTL design for scalability  
- Verified using Verilog testbenches  

 🛠 Tools & Technologies
- Verilog HDL  
- Xilinx Vivado (RTL Design & Simulation)  

📊 What I Learned
- RTL design and modular hardware design  
- CPU architecture fundamentals  
- Integration of multiple digital components  
- Debugging synthesis and simulation errors

📁 Project Structure
rtl/ → Design files  
tb/ → Testbench files  

🚀 Future Improvements
- Add instruction memory and control unit  
- Expand to 8-bit or 16-bit CPU  
- Implement pipelining

SCHEMATIC

  <img width="1074" height="583" alt="Screenshot 2026-03-23 112434" src="https://github.com/user-attachments/assets/fe00554e-b675-45c9-b64a-53c1ee28670f" />

WAVEFORM

<img width="1064" height="523" alt="Screenshot 2026-03-23 112058" src="https://github.com/user-attachments/assets/fc80bf04-c2ea-48db-a1f8-628767766649" />


