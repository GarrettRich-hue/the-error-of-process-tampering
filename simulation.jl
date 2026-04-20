#=
# The simulation and math:
# Suppose you are working on an adjustable machine that manufactures parts.
# On the machine there is a unlabelled dial which adjusts some property of the part which you want to be equal to 0. 
# Let X_n be the actual value that the dial is set to.
# However the machine isn't perfect, there is some error Z_n in the property which follows a standard normal distribution.
# Whenever a part is produced you measure X_n + Z_n
# You then make a small change in the dial in hopes to get X_(n+1) equal to 0.
# Suppose the adjustment makes it so that X_(n+1) = X_n - k(X_n+Z_n) where k is in [0,2)
# If X_0 was the constant a for some real a then what is the distribution of X_n + Z_n or X_∞ + Z_∞?
#
# The math says that, it should be that X_n + Z_n is normally distributed with mean a(1-k)^n, variance k/(2-k)(1-(1-k)^(2n)) + 1
# And that X_∞+Z_∞ is normally distributed with mean 0 and variance 2/(2-k)
#
# This simulation will verify this result numerically
=#
using Plots
using Distributions
function sample(a::Float64, k::Float64, N::Int)::Vector{Float64}
    zdist = Normal(0, 1)
    Z = rand(zdist, N+1)
    collect(Iterators.accumulate((x, z) -> x - k * (x+z), Z[1:end-1]; init = a)) .+ Z[2:end]
end

begin
"""
    simulate(a, k, samples, N)

Simulate the error of process tampering and return a list of plots of the results.

# Arguments
- `a`: the initial value that the dial is set to
- `k`: the step length 
- `samples`: in the numerical simulation, the number of samples to take from the distribution
- `N`: a list of iteration numbers used for each plot

# Examples
```julia
simulate(10, 0.5, 10000, [1,2,5,100])
```
This will return a list of four plots. The first being the distribution of X_1+Z_1. The next plots being the distributions of X_2+Z_2, then X_5+Z_5, and lastly X_100+Z_100.
"""
function simulate(a :: Float64, k::Float64, samples::Int, N::Vector{Int})
    results = hcat([sample(a, k, maximum(N))[N] for s = 1:samples]...)
    function chart(data::Vector{Float64}, n::Int)
        μ = a * (1-k)^n
        σ2 = k/(2-k)*(1-(1-k)^(2*n)) + 1
        σ = sqrt(σ2)
        xrange = (μ-(σ*3)):(σ*0.01):(μ+(σ*3))
        xpzdistrib(t) = exp(-(t-μ)^2/(2*σ2))/(σ*sqrt(2*π))
        histogram(data, normalize = true, label = "numerical, $samples samples")
        plot!(xrange, xpzdistrib.(xrange), title = "Error of process tampering,\n a = $a, k = $k, n = $n", label="theoretical", yaxis="probability density", xaxis="part property")
    end
    chart.(collect.(eachrow(results)), N)
end
end
