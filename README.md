
# Autonomous Emergency Braking (AEB) System

![MATLAB](https://img.shields.io/badge/MATLAB-R2025b-orange)
![Simulink](https://img.shields.io/badge/Simulink-Modeling-blue)
![Domain](https://img.shields.io/badge/Domain-Autonomous%20Vehicles-green)
![Type](https://img.shields.io/badge/Type-Academic%20Engineering%20Project-lightgrey)

## 1. Project Overview

This project presents the design, modeling, and simulation of a closed-loop Autonomous Emergency Braking (AEB) system based on the longitudinal vehicle dynamics of a 2019 Toyota Corolla.

The system was developed using MATLAB and Simulink to investigate emergency braking performance under different vehicle, environmental, and actuator conditions.

The main objectives are:

- Develop a physics-based longitudinal vehicle dynamics model.
- Implement a distance-based emergency braking controller.
- Incorporate dynamic load transfer and axle-specific adhesion limits.
- Model braking system delay and actuator response.
- Evaluate system performance through sensitivity analysis.
- Perform analytical and numerical model verification.

This project was developed as part of the MSc program in Autonomous Vehicle Control Engineering at Budapest University of Technology and Economics (BME).

## 2. System Architecture

![Final AEB Architecture](Figures/Architecture/Final_AEB_Architecture.png)

The closed-loop system consists of four main subsystems:

| Subsystem | Function |
|---|---|
| Vehicle Dynamics | Computes vehicle acceleration, velocity, position, and braking forces |
| Virtual Distance Sensor | Calculates the remaining distance to a stationary obstacle |
| AEB Controller | Determines when emergency braking should be activated |
| Brake Actuator | Represents braking system delay and force buildup dynamics |

Additional monitoring subsystems measure stopping time, peak deceleration, collision status, and collision velocity.

## 3. Longitudinal Vehicle Dynamics

![Vehicle Dynamics](Figures/Architecture/Vehicle_Dynamics.png)

The longitudinal vehicle model incorporates:

- Aerodynamic drag
- Rolling resistance
- Static axle loads
- Longitudinal dynamic load transfer
- Front/rear brake force distribution
- Axle-specific tire-road adhesion limits
- Numerical iterative brake force calculation

The longitudinal equation of motion is:

$$
m\dot{v}=-F_b-F_d-F_r
$$

Aerodynamic drag:

$$
F_d=\frac{1}{2}\rho C_d A_f v^2
$$

Rolling resistance:

$$
F_r=fmg
$$

Dynamic longitudinal load transfer:

$$
\Delta Z=-\frac{mah}{L}
$$

The front and rear axle loads are:

$$
Z_f=Z_{f,0}+\Delta Z
$$

$$
Z_r=Z_{r,0}-\Delta Z
$$

The actual braking force is limited by the available tire-road adhesion at each axle:

$$
F_b=\min(\beta F_{req},\mu Z_f)
+\min((1-\beta)F_{req},\mu Z_r)
$$

An iterative MATLAB solver resolves the coupling between vehicle acceleration, dynamic axle loads, and available braking force.

## 4. AEB Controller

![AEB Controller](Figures/Architecture/AEB_Controller.png)

The controller calculates a dynamic braking activation threshold based on vehicle velocity, assumed braking delay, design deceleration, and a safety margin.

$$
d_{required}=vt_d+\frac{v^2}{2a_d}+d_s
$$

Emergency braking is activated when the actual obstacle distance becomes equal to or smaller than the required stopping distance while the vehicle is moving.

A brake latch maintains the braking command until the vehicle stops.

### Required Stopping Distance

![Required Stopping Distance](Figures/Architecture/Required_Stopping_Distance.png)

### Virtual Distance Sensor

![Virtual Distance Sensor](Figures/Architecture/Virtual_Distance_Sensor.png)

The virtual sensor assumes perfect knowledge of vehicle and obstacle positions.

$$
d_{actual}=x_{obstacle}-x_{vehicle}
$$

## 5. Brake Actuator Dynamics

![Brake Actuator](Figures/Architecture/Brake_Actuator.png)

The braking actuator is represented by a transport delay followed by a first-order dynamic system.

$$
G(s)=\frac{e^{-t_ds}}{\tau s+1}
$$

The baseline actuator parameters are:

| Parameter | Value |
|---|---:|
| Brake system delay | 0.30 s |
| Actuator time constant | 0.15 s |
| Maximum commanded braking force | 8000 N |

These parameters are engineering assumptions rather than manufacturer-validated actuator specifications.

## 6. Vehicle and Baseline Parameters

The reference vehicle is a 2019 Toyota Corolla.

| Parameter | Value |
|---|---:|
| Vehicle mass | 1302 kg |
| Wheelbase | 2.7 m |
| Assumed center of gravity height | 0.55 m |
| Assumed static load distribution | 60/40 |
| Aerodynamic drag coefficient | 0.29 |
| Estimated frontal area | 2.119 m² |
| Rolling resistance coefficient | 0.01 |
| Tire-road friction coefficient | 0.6 |
| Front/rear brake distribution | 75/25 |
| Initial vehicle velocity | 100 km/h |
| Initial obstacle distance | 100 m |
| Design deceleration | 5.5 m/s² |
| Safety margin | 5 m |

The complete parameter table is available in [Model Parameters](Results/Model_Parameters.csv).

The model combines reference vehicle specifications with calculated parameters and explicit engineering assumptions. It is not a manufacturer-calibrated Toyota braking model.

## 7. Baseline Simulation Results

The baseline scenario evaluates emergency braking from an initial velocity of 100 km/h toward a stationary obstacle located 100 meters ahead.

| Performance Metric | Result |
|---|---:|
| Total travel distance | 92.00 m |
| Final obstacle clearance | 8.003 m |
| Stopping time | 5.663 s |
| Peak deceleration | 6.058 m/s² |
| Collision detected | No |

### Vehicle Motion

| Acceleration | Velocity |
|---|---|
| ![Acceleration](Figures/Simulation/Acceleration.png) | ![Velocity](Figures/Simulation/Velocity.png) |

| Vehicle Position | Actual Obstacle Distance |
|---|---|
| ![Position](Figures/Simulation/Position.png) | ![Actual Distance](Figures/Simulation/Actual_Distance.png) |

### Controller and Actuator Response

| Required Stopping Distance | AEB Activation Status |
|---|---|
| ![Required Distance](Figures/Simulation/Required_Distance.png) | ![AEB Status](Figures/Simulation/AEB_Status.png) |

![Actuator Force](Figures/Simulation/Actuator_Force.png)

## 8. Sensitivity Analysis

A total of 13 unique simulation scenarios were investigated using a one-factor-at-a-time approach.

| Parameter | Investigated Values |
|---|---|
| Initial velocity | 30, 50, 100 km/h |
| Road friction coefficient | 0.3, 0.6, 0.9 |
| Initial obstacle distance | 40, 70, 100 m |
| Brake system delay | 0.1, 0.3, 0.5 s |
| Actuator time constant | 0.05, 0.15, 0.30 s |
| Front brake distribution | 60%, 75%, 85% |

### Key Findings

- Collision avoidance was achieved in 10 of the 13 investigated scenarios.
- Low tire-road friction substantially increased stopping distance.
- Increasing actuator delay from 0.1 s to 0.5 s reduced final clearance from 13.22 m to 2.806 m.
- Increasing the actuator time constant from 0.05 s to 0.30 s reduced final clearance from 10.58 m to 4.80 m.
- The 75/25 brake force distribution provided the best braking performance among the three investigated distributions.

### Brake Force Distribution Comparison

| Front/Rear Distribution | Travel Distance | Final Clearance |
|---|---:|---:|
| 60/40 | 96.77 m | 3.226 m |
| 75/25 | 91.992 m | 8.008 m |
| 85/15 | 99.57 m | 0.4337 m |

The selected 75/25 distribution is supported by longitudinal load transfer calculations and the sensitivity analysis. It is not claimed to be the original Toyota brake distribution or a globally optimal distribution.

Full numerical results are available in [Sensitivity Analysis](Results/Sensitivity_Analysis.csv).

## 9. Verification and Experimental Comparison

### Analytical Verification

The vehicle dynamics subsystem was independently tested using a constant braking demand of 8000 N, without the AEB controller or actuator dynamics.

| Metric | Analytical | Simulink |
|---|---:|---:|
| Stopping distance | 64.180 m | 64.18 m |
| Peak deceleration | 6.1393 m/s² | 6.139 m/s² |
| Stopping time | 4.654 s | 4.654 s |

### Dynamic Load Transfer

| Front Axle Load | Rear Axle Load |
|---|---|
| ![Front Load](Figures/Verification/Verification_Front_Load.png) | ![Rear Load](Figures/Verification/Verification_Rear_Load.png) |

| Acceleration | Actual Braking Force |
|---|---|
| ![Verification Acceleration](Figures/Verification/Verification_Acceleration.png) | ![Verification Brake Force](Figures/Verification/Verification_Brake_Force.png) |

### Numerical Verification

The simulation was repeated using more restrictive solver settings:

- Maximum step size: 0.01 s
- Relative tolerance: 1e-6
- Absolute tolerance: 1e-8

The isolated vehicle dynamics model retained the same stopping distance at the displayed numerical precision.

The closed-loop baseline results also showed differences below 0.1% for the reported performance metrics.

### Preliminary Experimental Comparison

The model was compared against a published braking-distance reference using an assumed initial velocity of 60 mph.

| Metric | Published Reference | Simulated |
|---|---:|---:|
| Braking distance | 38.10 m | 56.69 m |

The simulated braking distance was approximately 48.8% higher than the reference.

This discrepancy highlights limitations related to the assumed maximum brake demand, tire model simplifications, and unconfirmed experimental conditions.

The comparison is preliminary and does not establish quantitative validation of the real vehicle or its production AEB system.

Additional numerical results are available in [Verification Results](Results/Verification_Results.csv).

## 10. Modeling Assumptions and Limitations

The model intentionally focuses on longitudinal vehicle motion and system-level emergency braking performance.

| Excluded Mechanism | Justification |
|---|---|
| Wheel rotational dynamics | The study focuses on vehicle-level longitudinal motion |
| Detailed tire slip dynamics | A deliberately simplified friction-cap tire model is used |
| Anti-lock braking system (ABS) | Wheel slip regulation is outside the controller design scope |
| Explicit wheel locking | Wheel rotational states are not modeled |
| Lateral vehicle dynamics | Straight-line braking is assumed |
| Suspension dynamics | Quasi-static longitudinal load transfer is used |
| Sensor noise and perception errors | The controller is evaluated using an ideal virtual distance sensor |
| Moving obstacles | The investigated scenarios use stationary obstacles |
| Physical collision dynamics | Collision detection is implemented without impact modeling |

In collision scenarios, any simulated travel beyond the obstacle represents a hypothetical continuation of the vehicle trajectory, rather than actual post-impact motion.

This model is intended for educational and engineering simulation purposes. It is not suitable for direct deployment in a real vehicle.

## 11. Repository Structure

```text
Autonomous-Emergency-Braking/
│
├── Models/
│   ├── Corolla_AEB_Model_A.slx
│   ├── Corolla_AEB_Model_b.slx
│   ├── Corolla_AEB_Final_Model.slx
│   └── Corolla_AEB_Verification.slx
│
├── Matlab/
│   └── Brake_iteration.m
│
├── Figures/
│   ├── Architecture/
│   ├── Simulation/
│   └── Verification/
│
├── Results/
│   ├── Sensitivity_Analysis.csv
│   ├── Verification_Results.csv
│   └── Model_Parameters.csv
│
└── README.md
```

## 12. How to Run

### Requirements

- MATLAB R2025b
- Simulink

### Instructions

1. Clone or download this repository.
2. Open MATLAB and navigate to the repository directory.
3. Open `Models/Corolla_AEB_Final_Model.slx`.
4. Check the baseline model parameters.
5. Set the simulation stop time to 20 seconds.
6. Run the simulation.
7. Inspect the scopes and performance monitoring subsystems.

The verification model can be opened separately to investigate the longitudinal braking dynamics without the closed-loop AEB controller.

The MATLAB iteration script is provided separately for studying the numerical brake force calculation.

## 13. Future Improvements

Potential extensions include:

- Nonlinear tire-slip modeling
- Wheel rotational dynamics
- ABS integration
- Adaptive brake force distribution
- Friction-adaptive AEB activation thresholds
- Moving obstacle scenarios
- Radar and camera sensor modeling
- Experimental parameter identification
- Hardware-in-the-loop validation

## 14. Tools and Technologies

- MATLAB
- Simulink
- Mathematical Modeling
- Vehicle Dynamics
- Control Systems
- Numerical Methods
- Sensitivity Analysis

## 15. Author

**Parsa Naeimi**

MSc Student — Autonomous Vehicle Control Engineering

Budapest University of Technology and Economics (BME), Hungary

Academic Project — Vehicle Dynamics

2026
