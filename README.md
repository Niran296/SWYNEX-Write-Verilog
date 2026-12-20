# SWYNEX VLSI Internship - Task 02: Synthesizable Verilog Module & Verification

## Original-to-Output Workflow
1. **Task 01 Specification (`input/`)**: Used the gated 2-input AND logic specification (`practice-data.csv`, `data-dictionary.csv`, and `validation-template.csv`).
2. **RTL Module (`src/digital_controller.v`)**: Implemented a synthesizable combinational controller (`always @(*)`) with active-high `reset` taking priority over `enable` and gating `input_a & input_b` into `expected_output`.
3. **Testbench (`src/tb_digital_controller.v`)**: Verified all 16 exhaustive truth-table combinations (`T01`-`T16`) plus the three validation scenarios (`T01` normal input, `T02` floating/missing `1'bz` input propagating `x`, and `T03` constraint violation where `reset=1` overrides `enable=1`).
4. **Simulation & Evidence (`outputs/`)**: Compiled with `iverilog`, executed with `vvp`, saved `outputs/simulation_log.txt`, captured `outputs/simulation_screenshot.png`, and recorded results in `outputs/validation-template.csv`.

## Tools & Setup
- **Simulator**: Icarus Verilog (`iverilog` and `vvp` from `C:\iverilog\bin`)
- **Editor & Shell**: VS Code and Windows PowerShell 5.1

## Reproduction Commands
```powershell
cd "C:\Users\NIRANJANI\Downloads\VLSI_Task02_Write_Verilog"
iverilog -o src\sim.vvp src\digital_controller.v src\tb_digital_controller.v
vvp src\sim.vvp | Tee-Object -FilePath outputs\simulation_log.txt
```

## Assumptions & Limitations
- 1-bit combinational logic only; no sequential clock domain or multi-bit bus width.
- Active-high `reset` unconditionally forces `expected_output` to `0` even when `enable=1`.
- Uses only synthetic verification vectors; no credentials or personal data are included.


