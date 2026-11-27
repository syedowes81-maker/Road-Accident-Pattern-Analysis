
# ============================================================
# PROJECT: ROAD ACCIDENT PATTERN ANALYSIS IN INDIA
# SCRIPT: 06 - ADVANCED STATISTICAL VALIDATION
# ============================================================

# SECTION 1: IMPORT DATA

accidents <- read.csv(
  "data/processed/cleaned_road_accidents.csv",
  stringsAsFactors = FALSE
)

accidents$weather <- as.factor(accidents$weather)
accidents$road_type <- as.factor(accidents$road_type)
accidents$accident_severity <- as.factor(
  accidents$accident_severity
)


# SECTION 2: CREATE OUTPUT DIRECTORIES

if (!dir.exists("outputs/plots")) {
  dir.create("outputs/plots", recursive = TRUE)
}

if (!dir.exists("outputs/reports")) {
  dir.create("outputs/reports", recursive = TRUE)
}


# SECTION 3: REBUILD REGRESSION MODEL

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

cat("\n--- REGRESSION MODEL SUMMARY ---\n")
print(summary(regression_model))


# SECTION 4: REGRESSION DIAGNOSTIC PLOTS

png(
  "outputs/plots/10_regression_diagnostics.png",
  width = 1800,
  height = 1600,
  res = 180,
  bg = "#08111F"
)

par(
  mfrow = c(2, 2),
  bg = "#08111F",
  fg = "white",
  col.axis = "white",
  col.lab = "white",
  col.main = "white"
)

plot(
  regression_model,
  which = 1,
  col = "#18C7C0",
  pch = 16
)

plot(
  regression_model,
  which = 2,
  col = "#2685F7",
  pch = 16
)

plot(
  regression_model,
  which = 3,
  col = "#FF9F43",
  pch = 16
)

plot(
  regression_model,
  which = 5,
  col = "#FF4D5A",
  pch = 16
)

dev.off()


# SECTION 5: RESIDUAL NORMALITY CHECK

residual_sample <- residuals(regression_model)

set.seed(123)

# Use a sample because Shapiro-Wilk accepts
# a maximum of 5000 observations.

residual_sample <- sample(
  residual_sample,
  min(5000, length(residual_sample))
)

normality_result <- shapiro.test(
  residual_sample
)

cat("\n--- RESIDUAL NORMALITY TEST ---\n")
print(normality_result)


# SECTION 6: ANOVA VARIANCE HOMOGENEITY

variance_result <- fligner.test(
  casualties ~ accident_severity,
  data = accidents
)

cat("\n--- ANOVA VARIANCE HOMOGENEITY TEST ---\n")
print(variance_result)


# SECTION 7: MULTICOLLINEARITY CHECK

# Calculate Variance Inflation Factors manually.
# This avoids installing an additional package.

predictor_data <- model.matrix(
  regression_model
)[, -1, drop = FALSE]

vif_values <- sapply(
  seq_len(ncol(predictor_data)),
  function(i) {
    
    target <- predictor_data[, i]
    
    other_predictors <- predictor_data[
      , -i, drop = FALSE
    ]
    
    if (ncol(other_predictors) == 0) {
      return(1)
    }
    
    auxiliary_model <- lm(
      target ~ other_predictors
    )
    
    r_squared <- summary(
      auxiliary_model
    )$r.squared
    
    1 / (1 - r_squared)
  }
)

names(vif_values) <- colnames(predictor_data)

cat("\n--- VARIANCE INFLATION FACTORS ---\n")
print(round(vif_values, 3))


# SECTION 8: INFLUENTIAL OBSERVATIONS

cooks_distance <- cooks.distance(
  regression_model
)

influential_limit <- 4 / nrow(accidents)

influential_count <- sum(
  cooks_distance > influential_limit
)

cat("\n--- INFLUENTIAL OBSERVATIONS ---\n")

cat(
  "Influence threshold:",
  round(influential_limit, 6),
  "\n"
)

cat(
  "Observations above threshold:",
  influential_count,
  "\n"
)


# SECTION 9: SAVE VALIDATION REPORT

validation_output <- capture.output({
  
  cat("ADVANCED STATISTICAL VALIDATION REPORT\n\n")
  
  cat("1. SHAPIRO-WILK NORMALITY TEST\n")
  print(normality_result)
  
  cat("\n2. FLIGNER-KILLEEN VARIANCE TEST\n")
  print(variance_result)
  
  cat("\n3. VARIANCE INFLATION FACTORS\n")
  print(round(vif_values, 3))
  
  cat("\n4. COOK'S DISTANCE\n")
  cat("Influence threshold:", influential_limit, "\n")
  cat("Influential observations:", influential_count, "\n")
  
  cat("\n5. REGRESSION MODEL\n")
  print(summary(regression_model))
})

writeLines(
  validation_output,
  "outputs/reports/11_model_validation.txt"
)


# SECTION 10: COMPLETION MESSAGE

cat("\n====================================\n")
cat("MODEL VALIDATION COMPLETED!\n")
cat("====================================\n")

cat("Diagnostic plots saved.\n")
cat("Validation report saved.\n")
cat("Check outputs/plots and outputs/reports.\n")
