install.packages("ggplot2")
install.packages("gridExtra")

library(ggplot2)
library(gridExtra)

data <- read.csv(file.choose())

head(data)
dim(data)
names(data)

data <- unique(na.omit(data))

names(data)[names(data) == "Avg_Daily_Usage_Hours"] <- "Usage"
names(data)[names(data) == "Sleep_Hours_Per_Night"] <- "Sleep"
names(data)[names(data) == "Addicted_Score"] <- "Addiction"

summary(data)

model1 <- lm(
  Addiction ~ Usage + Sleep + Mental_Health_Score +
    Conflicts_Over_Social_Media,
  data = data
)

results <- summary(model1)
print(results)

data$pred1 <- predict(model1, newdata = data)

actual_class <- ifelse(data$Addiction >= 7, "High", "Lower")

predicted_class <- ifelse(data$pred1 >= 7, "High", "Lower")

cm <- table(
  Predicted = predicted_class,
  Actual = actual_class
)

print(cm)

p1 <- ggplot(data, aes(x = Usage, y = Addiction)) +
  geom_point(aes(color = "Individual Students"),
             size = 2.5, alpha = 0.7) +
  geom_smooth(aes(color = "Average Linear Trend"),
              method = "lm", fill = "#F5B7B1") +
  scale_color_manual(
    name = "Graph Key",
    values = c(
      "Individual Students" = "#3498DB",
      "Average Linear Trend" = "#E74C3C"
    )
  ) +
  scale_x_continuous(
    breaks = seq(0, ceiling(max(data$Usage)), by = 1),
    name = "Daily Social Media Usage (Hours per Day)"
  ) +
  scale_y_continuous(
    breaks = 1:10,
    limits = c(1, 10),
    name = "Social Media Addiction Score (Out of 10)"
  ) +
  labs(
    title = "Daily Social Media Usage vs Addiction Score"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", size = 14),
    axis.title = element_text(face = "bold"),
    legend.position = "bottom"
  )

p2 <- ggplot(data, aes(x = Addiction, y = pred1)) +
  geom_point(aes(color = "Model Predictions"),
             size = 2.5, alpha = 0.7) +
  geom_abline(aes(color = "Perfect Prediction Line"),
              slope = 1, intercept = 0,
              linewidth = 1) +
  scale_color_manual(
    name = "Graph Key",
    values = c(
      "Model Predictions" = "#8E44AD",
      "Perfect Prediction Line" = "#E67E22"
    )
  ) +
  scale_x_continuous(
    breaks = 1:10,
    limits = c(1, 10),
    name = "Actual Addiction Score (Out of 10)"
  ) +
  scale_y_continuous(
    breaks = 1:10,
    limits = c(1, 10),
    name = "Predicted Addiction Score (Out of 10)"
  ) +
  coord_fixed() +
  labs(
    title = "Actual vs Predicted Addiction Scores"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(face = "bold", size = 14),
    axis.title = element_text(face = "bold"),
    legend.position = "bottom"
  )


grid.arrange(
  p1, p2,
  ncol = 1,
  top = "THE DOPAMINE ECONOMY"
)


r_squared <- results$r.squared
adjusted_r_squared <- results$adj.r.squared

mse <- mean((data$Addiction - data$pred1)^2)
rmse <- sqrt(mse)

cat("\n----- MODEL EVALUATION -----\n")
cat("R-squared:", r_squared, "\n")
cat("Adjusted R-squared:", adjusted_r_squared, "\n")
cat("Mean Squared Error:", mse, "\n")
cat("Root Mean Squared Error:", rmse, "\n")


capture.output(
  results,
  file = "Regression_Results.txt"
)
