# The Simulation and Math
Suppose you are working on an adjustable machine that manufactures parts.
On the machine there is a unlabelled dial which adjusts some property of the part which you want to be equal to 0. 
Let X_n be the actual value that the dial is set to.
However the machine isn't perfect, there is some error Z_n in the property which follows a standard normal distribution.
Whenever a part is produced you measure X_n + Z_n
You then make a small change in the dial in hopes to get X_(n+1) equal to 0.
Suppose the adjustment makes it so that X_(n+1) = X_n - k(X_n+Z_n) where k is in [0,2)
If X_0 was the constant a for some real a then what is the distribution of X_n + Z_n or X_∞ + Z_∞?

The math says that, it should be that X_n + Z_n is normally distributed with mean a(1-k)^n, variance k/(2-k)(1-(1-k)^(2n)) + 1
And that X_∞ + Z_∞ is normally distributed with mean 0 and variance 2/(2-k)

This simulation will verify this result numerically

# Usage
Enter the code in simulation.jl into the REPL then call (for example):
```julia
plots = simulate(10, 0.01, 100000, [1,2,10])
```

To look at the first plot, enter:
```julia
plots[1]
```

For more information, go into help mode and read the documation for `simulate`.
