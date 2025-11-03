# Function to solve linear equations of the form ax + b = 0
function solve_linear(a, b)
    if a == 0
        if b == 0
            return "Infinite solutions (any x satisfies the equation)"
        else
            return "No solution (inconsistent equation)"
        end
    else
        return -b / a
    end
end

# Example usage:
# result = solve_linear(2, -6)  # Solves 2x - 6 = 0, should return x = 3
# println("Solution: x = $result")