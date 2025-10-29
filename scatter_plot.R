# R script to create a scatter plot and save it with a random filename

# Generate sample data
set.seed(123)  # For reproducible random results
x <- rnorm(100, mean = 50, sd = 15)
y <- 2 * x + rnorm(100, mean = 0, sd = 10)

# Create a random filename
random_string <- paste(sample(c(letters, 0:9), 10, replace = TRUE), collapse = "")
plot_filename <- paste0("scatter_plot_", random_string, ".png")

# Create the scatter plot
png(plot_filename, width = 800, height = 600)
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X Values", 
     ylab = "Y Values",
     pch = 19,  # solid circles
     col = "blue",
     cex = 0.8)  # size of points

# Add a trend line
abline(lm(y ~ x), col = "red", lwd = 2)

# Close the graphics device to save the file
dev.off()

cat("Scatter plot saved as:", plot_filename, "\n")