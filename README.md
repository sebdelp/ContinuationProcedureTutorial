# Optimal Control & Continuation Procedures Tutorial

This repository contains materials for the **Optimal Control & Continuation Procedures** tutorial, developed by **Sébastien Delprat** at **LAMIH UMR CNRS 8201**. The tutorial provides a hands-on guide to solving complex optimal control problems (OCPs) using Matlab and specialized continuation toolboxes.

## Requirements

To run the provided examples and exercises, you must have the following installed:

* **Matlab R2024b** or later.
* **Continuation Procedure Toolbox**: Search for "Continuation procedure" in the Matlab "get add-on" menu.
* **Iterative Display Toolbox**: Search for "Iterative Display" (without spaces) in the "get add-on" menu. This allows for accelerated graphic plotting within iterative loops.



## Tutorial Overview

### 1. Simple Optimal Control (OCP1)

Focuses on driving an electric car over a distance $D$ while minimizing the wheel force $F_w$.

* **Dynamics**: $\dot{v}(t)=\frac{1}{M}(F_{w}(t)-a-bv(t)-cv(t)^{2})$ and $\dot{d}(t)=v(t)$.
* **Objective**: Minimize $J=\int_{0}^{T}\frac{1}{2}F_{w}(t)^{2}dt$.
* **Tasks**: Deriving the Hamiltonian, co-state dynamics using Pontryagin's Minimum Principle (PMP), and implementing numerical solutions in Matlab.



### 2. State Constraints (OCP2)
Introduces a velocity limit constraint: $v - v(t) \ge 0$.

* **Method**: Uses an **exterior penalty function** $\phi(\rho,g)$ to facilitate implementation.
* **Continuation**: The parameter $\rho$ is varied from $10^3$ down to $10^{-6}$ using the continuation procedure to ensure numerical stability.


### 3. Singular Arcs & Regularization (OCP3 & OCP4)

Addresses problems minimizing wheel power where singular arcs may occur.

* **Regularization**: Implements a regularized control $u_r$ using the method from Heidrich & al. 2022 (change of variables + regularization term added to the cost function) to handle control saturation and singular intervals.




---

## Citation

If you use the continuation procedure or this tutorial in your work, please cite the following:

> Arun Kumar Kantheti, Denis Berdjag, Sebastien Delprat, Aamir Kamran. **Eco-Driving of Metro Trains Considering Variable Efficiency of Propulsion System.** IEEE Transactions on Control Systems Technology, 2025. DOI: 10.1109/TCST.2025.3549274.
> 
> 

## Contact

**Sebastien Delprat**
LAMIH UMR CNRS 8201 - Valenciennes, France
Email: sebastien.delprat@uphf.fr 

---

Would you like me to extract the specific Matlab function templates for the Hamiltonian dynamics or boundary conditions next?