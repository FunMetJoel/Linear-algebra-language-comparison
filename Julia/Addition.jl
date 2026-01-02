using BenchmarkTools
using Plots

# Initialize results vector
results = zeros(100) # Reduced to 100 for a quicker run; change to 1000 if needed

for n in 1:100
    # Generate new matrices of size (10*n) x (10*n)
    size_val = 10 * n
    A = rand(size_val, size_val)
    B = rand(size_val, size_val)
    
    # Use @belapsed to get the minimum time of execution in seconds
    # The $ prefix interpolates the variables into the benchmark expression
    t = @belapsed ($A * $B)
    
    results[n] = t
    println("Finished iteration $n: Size $(size_val)")
end

# Plot the results
plot(results, 
     title="Matrix Multiplication Performance", 
     xlabel="Scale (n)", 
     ylabel="Time (seconds)", 
     legend=false)