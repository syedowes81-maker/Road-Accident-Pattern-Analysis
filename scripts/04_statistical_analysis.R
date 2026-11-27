
# ============================================================
# PROJECT: ROAD ACCIDENT PATTERN ANALYSIS IN INDIA
# SCRIPT: 04 - STATISTICAL ANALYSIS
# ============================================================


# SECTION 1: LOAD CLEANED DATASET

accidents <- read.csv(
  "data/processed/cleaned_road_accidents.csv",
  stringsAsFactors = FALSE
)

# Convert categorical variables into factors
categorical_columns <- c(
  "city", "state", "road_type", "weather",
  "visibility", "traffic_density", "cause",
  "accident_severity", "festival"
)

accidents[categorical_columns] <- lapply(
  accidents[categorical_columns],
  as.factor
)


# SECTION 2: CREATE REPORT DIRECTORY

if (!dir.exists("outputs/reports")) {
  dir.create("outputs/reports", recursive = TRUE)
}


# SECTION 3: DESCRIPTIVE STATISTICS

numeric_data <- accidents[c(
  "hour", "lanes", "temperature",
  "vehicles_involved", "casualties", "risk_score"
)]

descriptive_stats <- data.frame(
  Variable = names(numeric_data),
  Mean = sapply(numeric_data, mean, na.rm = TRUE),
  Median = sapply(numeric_data, median, na.rm = TRUE),
  Standard_Deviation = sapply(numeric_data, sd, na.rm = TRUE),
  Minimum = sapply(numeric_data, min, na.rm = TRUE),
  Maximum = sapply(numeric_data, max, na.rm = TRUE)
)

descriptive_stats[-1] <- lapply(
  descriptive_stats[-1],
  round,
  digits = 3
)

cat("\n========== DESCRIPTIVE STATISTICS ==========\n")
print(descriptive_stats)

write.csv(
  descriptive_stats,
  "outputs/reports/01_descriptive_statistics.csv",
  row.names = FALSE
)


# SECTION 4: FREQUENCY DISTRIBUTIONS

cat("\n========== FREQUENCY DISTRIBUTIONS ==========\n")

severity_frequency <- as.data.frame(
  table(accidents$accident_severity)
)

names(severity_frequency) <- c("Severity", "Frequency")

cause_frequency <- as.data.frame(
  table(accidents$cause)
)

names(cause_frequency) <- c("Cause", "Frequency")

weather_frequency <- as.data.frame(
  table(accidents$weather)
)

names(weather_frequency) <- c("Weather", "Frequency")

print(severity_frequency)
print(cause_frequency)
print(weather_frequency)

write.csv(
  severity_frequency,
  "outputs/reports/02_severity_frequency.csv",
  row.names = FALSE
)

write.csv(
  cause_frequency,
  "outputs/reports/03_cause_frequency.csv",
  row.names = FALSE
)

write.csv(
  weather_frequency,
  "outputs/reports/04_weather_frequency.csv",
  row.names = FALSE
)


# SECTION 5: CORRELATION ANALYSIS

correlation_matrix <- cor(
  numeric_data,
  use = "complete.obs",
  method = "pearson"
)

cat("\n========== CORRELATION MATRIX ==========\n")
print(round(correlation_matrix, 3))

write.csv(
  round(correlation_matrix, 3),
  "outputs/reports/05_correlation_matrix.csv"
)


# SECTION 6: CHI-SQUARE TEST

# Investigate association between weather and severity

weather_severity_table <- table(
  accidents$weather,
  accidents$accident_severity
)

chi_square_result <- chisq.test(
  weather_severity_table
)

cat("\n========== CHI-SQUARE TEST ==========\n")
print(weather_severity_table)
print(chi_square_result)

write.csv(
  as.data.frame.matrix(weather_severity_table),
  "outputs/reports/06_weather_severity_table.csv"
)


# SECTION 7: ONE-WAY ANOVA

# Compare mean casualties across accident severity groups

anova_model <- aov(
  casualties ~ accident_severity,
  data = accidents
)

anova_result <- summary(anova_model)

cat("\n========== ANOVA RESULTS ==========\n")
print(anova_result)

write.csv(
  as.data.frame(anova_result[[1]]),
  "outputs/reports/07_anova_results.csv"
)


# SECTION 8: LINEAR REGRESSION

# Examine associations between selected variables
# and the dataset's recorded risk score.

regression_model <- lm(
  risk_score ~ vehicles_involved +
    casualties +
    lanes +
    temperature +
    hour +
    traffic_signal +
    weather +
    road_type,
  data = accidents
)

regression_result <- summary(regression_model)

cat("\n========== LINEAR REGRESSION ==========\n")
print(regression_result)

write.csv(
  as.data.frame(regression_result$coefficients),
  "outputs/reports/08_regression_coefficients.csv"
)


# SECTION 9: SAVE COMPLETE STATISTICAL SUMMARY

statistical_output <- capture.output({
  
  cat("ROAD ACCIDENT PATTERN ANALYSIS IN INDIA\n")
  cat("STATISTICAL ANALYSIS REPORT\n\n")
  
  cat("\nDESCRIPTIVE STATISTICS\n")
  print(descriptive_stats)
  
  cat("\nCORRELATION MATRIX\n")
  print(round(correlation_matrix, 3))
  
  cat("\nCHI-SQUARE TEST\n")
  print(chi_square_result)
  
  cat("\nANOVA RESULTS\n")
  print(anova_result)
  
  cat("\nLINEAR REGRESSION RESULTS\n")
  print(regression_result)
})

writeLines(
  statistical_output,
  "outputs/reports/09_statistical_analysis_report.txt"
)


# SECTION 10: COMPLETION MESSAGE

cat("\n========================================\n")
cat("STATISTICAL ANALYSIS COMPLETED!\n")
cat("========================================\n")

cat("Descriptive statistics generated.\n")
cat("Frequency distributions generated.\n")
cat("Correlation analysis completed.\n")
cat("Chi-square test completed.\n")
cat("ANOVA completed.\n")
cat("Linear regression completed.\n")

cat("\nResults saved in outputs/reports/.\n")
