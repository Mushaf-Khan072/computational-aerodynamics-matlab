# Computational Aerodynamics & Vibration — MATLAB

MATLAB scripts for computational aerodynamics and mechanical vibration analysis, developed across undergraduate coursework in Aerospace Engineering at NUST.

**Author:** M. Mushaf Khan — BE Aerospace Engineering, NUST

---

## Scripts

### Streamline_Visualization.m
Simulates and visualizes potential flow fields by superimposing elementary flows (uniform flow, source/sink, doublet). Computes stream functions and velocity fields across a 2D grid and plots streamlines with velocity vectors using `contour` and `quiver`.

**Concepts:** Potential flow theory, stream function superposition, velocity field visualization.

### Torque_Fourier_Approximation.m
Models a periodic gear tooth excitation torque on a rotating shaft and approximates it using Fourier series (1, 2, 5, 10, and 20 harmonic terms). Plots convergence of the Fourier approximation toward the actual torque profile and computes the torsional vibration response θ(t).

**Concepts:** Fourier series, torsional vibration, frequency response, shaft dynamics.

### SDOF_Square_Wave_Response.m
Computes the steady-state response of a single degree-of-freedom (SDOF) mass-spring-damper system under square wave excitation, using Fourier series decomposition of the forcing function. Plots both the excitation approximation and system response for increasing harmonic terms.

**Concepts:** SDOF dynamics, Fourier series, damped harmonic response, aeroelasticity.

---

## Software

MATLAB (Signal Processing, Symbolic Math) — Scripts use core MATLAB alongwith additional toolboxes (as listed).