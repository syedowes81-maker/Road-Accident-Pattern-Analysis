
# ============================================================
# PROJECT: ROAD ACCIDENT PATTERN ANALYSIS IN INDIA
# SCRIPT: 02 - DATA CLEANING AND TRANSFORMATION
# ============================================================

# SECTION 1: IMPORT RAW DATA

accidents <- read.csv(
  "data/raw/indian_roads_dataset.csv",
  stringsAsFactors = FALSE
)

# SECTION 2: CONVERT DATA TYPES

# Convert date column into Date format
accidents$date <- as.Date(accidents$date, format = "%Y-%m-%d")

# Convert categorical columns into factors
categorical_columns <- c(
  "city", "state", "day_of_week", "road_type",
  "weather", "visibility", "traffic_density",
  "cause", "accident_severity", "festival"
)

accidents[categorical_columns] <- lapply(
  accidents[categorical_columns],
  as.factor
)

# SECTION 3: CHECK INVALID NUMERICAL VALUES

cat("\n--- NUMERICAL VALIDATION ---\n")

cat("Invalid latitude values:",
    sum(accidents$latitude < -90 | accidents$latitude > 90), "\n")

cat("Invalid longitude values:",
    sum(accidents$longitude < -180 | accidents$longitude > 180), "\n")

cat("Invalid hours:",
    sum(accidents$hour < 0 | accidents$hour > 23), "\n")

cat("Invalid lanes:",
    sum(accidents$lanes < 1), "\n")

cat("Invalid vehicles:",
    sum(accidents$vehicles_involved < 1), "\n")

cat("Invalid casualties:",
    sum(accidents$casualties < 0), "\n")

cat("Invalid risk scores:",
    sum(accidents$risk_score < 0 | accidents$risk_score > 1), "\n")

# SECTION 4: CREATE DERIVED VARIABLES

# Extract year and month from accident date
accidents$year <- as.integer(format(accidents$date, "%Y"))

accidents$month <- as.integer(format(accidents$date, "%m"))

# Create month name
accidents$month_name <- format(accidents$date, "%B")

# SECTION 5: VERIFY CLEANED DATASET

cat("\n--- CLEANED DATASET SUMMARY ---\n")

print(dim(accidents))
print(str(accidents))
print(colSums(is.na(accidents)))

# SECTION 6: SAVE PROCESSED DATASET

if (!dir.exists("data/processed")) {
  dir.create("data/processed", recursive = TRUE)
}

write.csv(
  accidents,
  "data/processed/cleaned_road_accidents.csv",
  row.names = FALSE
)

cat("\nCleaned dataset saved successfully!\n")
