
# ============================================================
# PROJECT: ROAD ACCIDENT PATTERN ANALYSIS IN INDIA
# SCRIPT: 05 - FINDINGS AND INTERPRETATION
# ============================================================


# SECTION 1: IMPORT DATA

accidents <- read.csv(
  "data/processed/cleaned_road_accidents.csv",
  stringsAsFactors = FALSE
)


# SECTION 2: CREATE REPORT DIRECTORY

if (!dir.exists("outputs/reports")) {
  dir.create("outputs/reports", recursive = TRUE)
}


# SECTION 3: CALCULATE BASIC FINDINGS

total_accidents <- nrow(accidents)

severity_counts <- sort(
  table(accidents$accident_severity),
  decreasing = TRUE
)

city_counts <- sort(
  table(accidents$city),
  decreasing = TRUE
)

cause_counts <- sort(
  table(accidents$cause),
  decreasing = TRUE
)

weather_counts <- sort(
  table(accidents$weather),
  decreasing = TRUE
)

hour_counts <- sort(
  table(accidents$hour),
  decreasing = TRUE
)

# Calculate percentages
severity_percentages <- round(
  prop.table(severity_counts) * 100,
  2
)

# Average casualties by severity
casualty_summary <- aggregate(
  casualties ~ accident_severity,
  data = accidents,
  FUN = mean
)

casualty_summary$casualties <- round(
  casualty_summary$casualties,
  2
)


# SECTION 4: STATISTICAL TESTS

# Chi-square test: Weather and accident severity
weather_table <- table(
  accidents$weather,
  accidents$accident_severity
)

chi_result <- chisq.test(weather_table)

# ANOVA: Casualties across severity groups
anova_model <- aov(
  casualties ~ accident_severity,
  data = accidents
)

anova_result <- summary(anova_model)

# Linear regression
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


# SECTION 5: GENERATE FINDINGS REPORT

report <- capture.output({
  
  cat("================================================\n")
  cat("ROAD ACCIDENT PATTERN ANALYSIS IN INDIA\n")
  cat("FINDINGS AND INTERPRETATION\n")
  cat("================================================\n\n")
  
  cat("1. DATASET OVERVIEW\n\n")
  
  cat("Total accident records:", total_accidents, "\n")
  cat("Number of cities:", length(unique(accidents$city)), "\n")
  cat("Number of states:", length(unique(accidents$state)), "\n")
  
  cat(
    "Date range:",
    as.character(min(as.Date(accidents$date))),
    "to",
    as.character(max(as.Date(accidents$date))),
    "\n\n"
  )
  
  cat("2. ACCIDENT SEVERITY FINDINGS\n\n")
  
  cat("Severity distribution:\n")
  print(severity_counts)
  
  cat("\nSeverity percentages:\n")
  print(severity_percentages)
  
  cat(
    "\nMost frequent severity category:",
    names(severity_counts)[1],
    "\n\n"
  )
  
  cat("3. CITY-WISE FINDINGS\n\n")
  
  cat("Top city by accident record count:",
      names(city_counts)[1], "\n")
  
  cat("Number of records in that city:",
      as.integer(city_counts[1]), "\n\n")
  
  cat("4. ACCIDENT CAUSE FINDINGS\n\n")
  
  cat("Most frequently recorded cause:",
      names(cause_counts)[1], "\n")
  
  cat("Number of records:",
      as.integer(cause_counts[1]), "\n\n")
  
  cat("5. WEATHER FINDINGS\n\n")
  
  cat("Most frequently recorded weather category:",
      names(weather_counts)[1], "\n\n")
  
  cat("6. TIME-BASED FINDINGS\n\n")
  
  cat("Hour with the highest accident record count:",
      names(hour_counts)[1], "\n")
  
  cat("Number of records:",
      as.integer(hour_counts[1]), "\n\n")
  
  cat("7. CASUALTY ANALYSIS\n\n")
  
  cat("Average casualties by severity:\n")
  print(casualty_summary)
  
  cat("\n8. CHI-SQUARE TEST INTERPRETATION\n\n")
  
  cat("Test: Association between weather and severity\n")
  print(chi_result)
  
  if (chi_result$p.value < 0.05) {
    cat(
      "\nInterpretation: There is statistically significant evidence",
      "of an association between weather and accident severity",
      "in this dataset.\n"
    )
  } else {
    cat(
      "\nInterpretation: There is insufficient statistical evidence",
      "of an association between weather and accident severity",
      "in this dataset.\n"
    )
  }
  
  cat("\n9. ANOVA INTERPRETATION\n\n")
  
  print(anova_result)
  
  anova_p <- anova_result[[1]][["Pr(>F)"]][1]
  
  if (!is.na(anova_p) && anova_p < 0.05) {
    cat(
      "\nInterpretation: At least one severity group has a",
      "statistically different mean casualty count.\n"
    )
  } else {
    cat(
      "\nInterpretation: The analysis does not provide sufficient",
      "evidence of differences in mean casualties across severity groups.\n"
    )
  }
  
  cat("\n10. LINEAR REGRESSION FINDINGS\n\n")
  
  print(regression_result)
  
  cat(
    "\nModel R-squared:",
    round(regression_result$r.squared, 4),
    "\n"
  )
  
  cat(
    "Adjusted R-squared:",
    round(regression_result$adj.r.squared, 4),
    "\n"
  )
  
  cat("\n11. DATASET LIMITATIONS\n\n")
  
  cat("- The dataset was downloaded from Kaggle.\n")
  cat("- Its original records have not been independently verified.\n")
  cat("- The dataset may contain simulated or constructed records.\n")
  cat("- Category counts are unusually balanced.\n")
  cat("- The dataset covers only selected cities and states.\n")
  cat("- The year 2025 contains records only through April 15.\n")
  cat("- Statistical associations do not establish causation.\n")
  cat("- The risk score may be derived from other recorded variables.\n")
  
  cat("\n================================================\n")
  cat("END OF FINDINGS AND INTERPRETATION REPORT\n")
  cat("================================================\n")
})


# SECTION 6: SAVE REPORT

writeLines(
  report,
  "outputs/reports/10_findings_interpretation.txt"
)

cat("\nFindings report generated successfully!\n")
cat("Location: outputs/reports/10_findings_interpretation.txt\n")
