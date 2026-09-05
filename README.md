# MATLAB & Simulink Control Systems

Practice workspace from a Udemy MATLAB / Simulink **control systems** course.

The projects move from basic Simulink signals, through a spring–mass–damper plant (time domain and Laplace), then into battery modeling and a PID cruise controller.

<p>
  <img alt="MATLAB" src="https://img.shields.io/badge/MATLAB-0076A8?style=for-the-badge&logo=mathworks&logoColor=white" />
  <img alt="Simulink" src="https://img.shields.io/badge/Simulink-EE2A2A?style=for-the-badge&logo=mathworks&logoColor=white" />
  <img alt="Control Systems" src="https://img.shields.io/badge/Control%20Systems-Toolbox-0B3D91?style=for-the-badge" />
  <img alt="Udemy" src="https://img.shields.io/badge/Course-Udemy-A435F0?style=for-the-badge&logo=udemy&logoColor=white" />
</p>

---

## What's inside

| # | Project | What you practice | Run this |
|---|---------|-------------------|----------|
| 01 | [Sine waves](01-sine-waves) | Building and viewing signals in Simulink | `sine_waves.slx` |
| 02 | [Differentiation & integration](02-differentiation-integration) | M-script parameters driving a Simulink model | `run_model.m` |
| 03 | [Spring–mass–damper](03-spring-mass-damper) | Second-order plant, parameter sweeps | `run_model.m` |
| 04 | [Laplace-domain plant](04-laplace-domain) | Transfer-function form of the same plant | `run_model.m` |
| 05 | [Battery model](05-battery-model) | SOC / OCV / resistance maps and discharge | `run_battery_model.m` |
| 06 | [Cruise control](06-cruise-control) | PID design and tuning on a vehicle plant | `cruise_control_pid.m` |

```mermaid
flowchart LR
  A[01 Signals] --> B[02 M-scripts]
  B --> C[03 Spring-mass-damper]
  C --> D[04 Laplace plant]
  D --> E[05 Battery model]
  D --> F[06 PID cruise control]
```

---

## Requirements

- A valid **MATLAB** license (R2020a or later is a safe baseline)
- **Simulink** — needed for every `.slx` model
- **Control System Toolbox** — needed for `tf`, `pid`, `feedback`, and `step` in the cruise-control script

Confirm the toolbox from the MATLAB command window:

```matlab
ver control
```

If nothing is listed, install **Control System Toolbox** from the Add-On Explorer before running project 06.

---

## How to run

1. Download this repository as a **ZIP** (GitHub: **Code → Download ZIP**) and unzip it.
2. Open MATLAB and set the current folder to this repository, or to the project folder you want to run.
3. Double-click a `.slx` file to open it in Simulink, **or** run the matching `.m` script from the Editor / command window.

Scripts resolve model and data paths from their own folder, so you do not need to `cd` first:

```matlab
run("03-spring-mass-damper/run_model.m")
run("06-cruise-control/cruise_control_pid.m")
```

---

## Projects

### 01 · Sine waves

Open `01-sine-waves/sine_waves.slx`.

A first Simulink model for generating and inspecting sine waves — scopes, signal routing, and the basic simulation workflow.

### 02 · Differentiation and integration

```matlab
run("02-differentiation-integration/run_model.m")
```

The M-script sets `x` and `u`, then opens and simulates the companion model. This is the course pattern used in later projects: **parameters in MATLAB, dynamics in Simulink**.

### 03 · Spring–mass–damper

```matlab
run("03-spring-mass-damper/run_model.m")
```

A classic second-order plant with mass `m`, stiffness `k`, and damping `b`. Try changing `b` from `0` (undamped oscillation) to a positive value and re-run to see the transient change.

### 04 · Laplace-domain plant

```matlab
run("04-laplace-domain/run_model.m")
```

The same mechanical system in transfer-function form, which is cleaner for control design. `sim_time`, `M`, `b`, `k`, and `F` are set in the script before the model runs.

### 05 · Battery model

```matlab
run("05-battery-model/run_battery_model.m")
```

Loads `Battery_Parameters.xlsx` (columns: **SOC**, **OCV**, charge resistance, discharge resistance), plots the maps, then simulates a constant-current discharge (`I = 2.3 A`, `Cn = 2.3 Ah`).

### 06 · Cruise control (PID)

```matlab
run("06-cruise-control/cruise_control_pid.m")
```

First-order vehicle plant \(1/(ms + b)\) with a PID controller and a speed reference of `10`. Tune `kp`, `ki`, and `kd`, then re-run to compare rise time, overshoot, and steady-state error on the step response.

---

## Repository layout

```
Matlab-Simulink-Course-Repository/
├── 01-sine-waves/
│   └── sine_waves.slx
├── 02-differentiation-integration/
│   ├── differentiation_integration.slx
│   └── run_model.m
├── 03-spring-mass-damper/
│   ├── spring_mass_damper.slx
│   └── run_model.m
├── 04-laplace-domain/
│   ├── laplace_model.slx
│   └── run_model.m
├── 05-battery-model/
│   ├── Battery_Parameters.xlsx
│   ├── battery_discharge.slx
│   └── run_battery_model.m
└── 06-cruise-control/
    └── cruise_control_pid.m
```

---

## Notes

- MATLAB autosave files (`*.asv`) are ignored and should not be committed.
- These models are course practice files, not production control software.
- If a Simulink model asks you to update to a newer release, accept the save — that is normal when opening older `.slx` files.
