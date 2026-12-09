#---------------------------------#
#MB5370 Techniques in Marine Science 1
#Programming Fundamentals
#< Gage Carr >

#---------------------------------#
# Workshop 04. Copilot ####

# Copilot Prompts ####

# Load tidyverse and palmerpenguins libraries
library(palmerpenguins)
library(ggplot2)
library(dplyr)

# Create a ggplot scatter plot using the penguins dataset
# Plot bill_length_mm on the x-axis and bill_depth_mm on the y-axis
# Color points by species and use geom_point with size 3
# Add a minimal theme and clean labels
ggplot(data = penguins, mapping = aes(x = bill_length_mm, y = bill_depth_mm, color = species)) +
  geom_point(size = 3) +
  theme_minimal() +
  labs(
    title = "Penguin Bill Dimensions",
    x = "Bill Length (mm)",
    y = "Bill Depth (mm)",
    color = "Species"
  )

# Create a ggplot scatter plot using the penguins dataset
# Plot body_mass_g on the x-axis and flipper_length_mm on the y-axis
# Color points by species and use geom_smooth with size 3
# Add a linear regression trend line
ggplot(data = penguins, mapping = aes(x = body_mass_g, y = flipper_length_mm, color = species)) +
  geom_point(size = 3) +
  geom_smooth(method = "lm", se = FALSE, size = 1) +
  theme_minimal() +
  labs(
    title = "Penguin Body Mass vs Flipper Length",
    x = "Body Mass (g)",
    y = "Flipper Length (mm)",
    color = "Species"
  )
