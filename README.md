# Digital Controller Using Verilog HDL

## 1. Project Overview

This project implements a small synthesizable digital controller using Verilog HDL as part of the SWYNEX VLSI Design Internship – Task 2.

The controller generates a digital output based on four input signals: Reset, Enable, Input A and Input B.

The project uses synthetic practice data supplied with the assignment.

## 2. Objective

- Implement a combinational digital logic module.
- Develop the design using synthesizable Verilog.
- Verify the functionality through simulation.
- Validate the design against all 16 supplied input combinations.
- Document the design, assumptions and validation results.

## 3. Boolean Logic

The output equation is:

Y = NOT(Reset) AND Enable AND Input_A AND Input_B

The output becomes HIGH only when:
- Reset = 0
- Enable = 1
- Input A = 1
- Input B = 1

For all other binary input combinations, the output is LOW.

## 4. Design Implementation

The design is implemented using Verilog HDL.

**Source file:** `digital_controller.v`

The module uses continuous assignment to implement combinational logic. No clock or sequential storage elements are required.

## 5. Tools Used

- Verilog HDL
- AMD Xilinx Vivado 2026.1
- XSim Simulator
- Visual Studio Code
- Python (CSV file generation)
- Git and GitHub

## 6. Verification and Testing

Two simulation testbenches were developed:

1. `digital_controller_tb.v` – Tests normal, unknown and high-impedance simulation inputs.
2. `csv_validation_tb.v` – Tests all 16 binary input combinations from the supplied practice dataset.

### Validation Summary

| Metric | Result |
|---|---:|
| Total records | 16 |
| Passed | 16 |
| Failed | 0 |
| Final result | PASS |

The first testbench also successfully passed all three simulation cases.

## 7. Validation Evidence

Simulation evidence is stored in the `05_Evidence` directory.

- `stage_2_three_test_cases.png`
- `csv_validation.png`

Detailed validation results are stored in `04_Validation/validation_results.csv`.



## 8. Assumptions and Limitations

- The project uses synthetic practice data.
- Reset is treated as active HIGH.
- The design is combinational and does not use a clock.
- X and Z are used only for simulation-based unknown and high-impedance input testing.
- The design has been simulated in Vivado XSim; physical FPGA implementation and hardware testing are outside the current project scope.

## 9. Conclusion

The digital controller was successfully implemented using synthesizable Verilog HDL.

The simulation verified all 16 supplied binary input combinations, with 16 successful comparisons and zero failures.

This project demonstrates basic digital logic design, Verilog implementation, simulation and functional verification.