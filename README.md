# LUX - Linear System Solver

A Fortran solver for systems of linear equations of the form Ax = B.

## Methods implemented
- LU Decomposition (Doolittle's method)

## How to compile
```bash
gfortran LUX.f95 -o LUX
```
## Input format

N
A(1,1) A(1,2) ... A(1,N)
A(2,1) A(2,2) ... A(2,N)
...
B(1)
B(2)
...
B(N)

## Outputt format

X(1) = -0.333...
X(2) =  0.666...
X(3) =  0.000...
