# DPTE-FDCogNOMA

MATLAB code for the paper "Deadline-Constrained Packet Transmission in Energy-Limited Full-Duplex Cognitive NOMA Networks" by T. N. Nguyen, T.-H. Vu, T. Hoang, and M. Voznak for possible publication in IEEE Internet of Things Journal.

The code computes the outage probabilities of the primary, secondary, and joint transmissions by the exact expressions, the high-SNR approximation, and Monte Carlo simulation.

## Usage

Open the folder in MATLAB and run a single script. No toolbox is required.

- `Figure2.m` to `Figure10.m`: Figs. 2 to 10
- `Table3_OptimalPower.m`, `Table4_ThermalModel.m`, `Table5_Sensitivity.m`: Tables III to V
- `functions/`: analytical, approximate, and simulation functions; the default parameters (Table II) are in `default_params.m`

If you use this code or find the paper useful for your research, please cite our paper in recognition of our efforts
