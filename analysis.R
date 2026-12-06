# Initial data upload and inspection
stroke_data <- read.csv(file.choose())

# Visualisations using ggplot2
library(ggplot2)

# 1. Scatterplot
ggplot(stroke_data, aes(x = age, y = avg_glucose_level)) +
  geom_point(alpha = 0.5, color = "blue") +
  geom_smooth(method = "lm", color = "red", se = FALSE) +
  labs(title = "Scatterplot of Age vs Average Glucose Level",
       x = "Age (years)", y = "Average Glucose Level (mg/dL)") +
  theme_minimal()


# 2. Histogram
ggplot(stroke_data, aes(x = age)) +
  geom_histogram(aes(y = ..density..), bins = 20, fill = "lightblue", color = "black") +
  geom_density(color = "red", size = 1) +
  labs(title = "Histogram of Age", x = "Age (years)", y = "Density") +
  theme_minimal()

# Statistical Test
cor.test(stroke_data$age, stroke_data$avg_glucose_level, method = "pearson")
