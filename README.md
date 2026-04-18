# Workforce Shift Scheduling using AMPL (Reproduced & Analyzed)

This project reproduces and analyzes a workforce shift scheduling optimization model implemented in AMPL, based on the official AMPL Shift Scheduling Notebook. The goal is to understand how mathematical optimization (MILP) can be applied to efficiently assign workers to shifts while meeting demand and minimizing cost.
reference: https://ampl.com/mo-book/notebooks/03/shift-scheduling.html

# Objective
Learn how shift scheduling problems are formulated as optimization models
Implement the model in AMPL
Solve it using the COIN (CBC) solver
Interpret the results and understand workforce allocation decisions.

# Problem Description
A company needs to assign workers to shifts such that: 
Each time period has sufficient staffing
Workers assigned to a shift cover multiple consecutive periods
Total staffing cost is minimized

# Results & Interpretation
The optimizer produced a feasible and cost-minimizing shift schedule
All time periods were fully covered without shortages
The solution selected specific shifts that provide the most efficient coverage per cost
