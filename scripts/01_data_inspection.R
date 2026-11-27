
# ============================================================
# PROJECT: ROAD ACCIDENT PATTERN ANALYSIS IN INDIA
# SCRIPT: 01 - DATA INSPECTION AND QUALITY ASSESSMENT
# DATASET: Indian Road Accident Dataset
# ============================================================


# ------------------------------------------------------------
# SECTION 1: IMPORT DATASET
# ------------------------------------------------------------

# Load the original CSV dataset
indian_roads_dataset <- read.csv(
  "data/raw/indian_roads_dataset.csv",
  stringsAsFactors = FALSE
)


# ------------------------------------------------------------
# SECTION 2: BASIC DATASET INSPECTION
# ------------------------------------------------------------

# Display number of rows and columns
dim(indian_roads_dataset)

# Display column names
names(indian_roads_dataset)

# Examine data types and structure
str(indian_roads_dataset)

# Display first six records
head(indian_roads_dataset)

# Generate statistical summary
summary(indian_roads_dataset)


# ------------------------------------------------------------
# SECTION 3: DATA QUALITY ASSESSMENT
# ------------------------------------------------------------

# Check missing values in each column
colSums(is.na(indian_roads_dataset))

# Calculate total missing values
sum(is.na(indian_roads_dataset))

# Check duplicate records
sum(duplicated(indian_roads_dataset))

# Check duplicate accident IDs
sum(duplicated(indian_roads_dataset$accident_id))

# Identify date range
range(as.Date(indian_roads_dataset$date), na.rm = TRUE)


# ------------------------------------------------------------
# SECTION 4: CATEGORICAL VARIABLE ANALYSIS
# ------------------------------------------------------------

# Examine unique categories
lapply(
  indian_roads_dataset[c(
    "city", "state", "road_type", "weather",
    "visibility", "cause", "accident_severity"
  )],
  unique
)

# Accident severity distribution
table(indian_roads_dataset$accident_severity)

# Accident cause distribution
table(indian_roads_dataset$cause)

# Festival distribution
table(indian_roads_dataset$festival)


# ------------------------------------------------------------
# SECTION 5: DATA CONSISTENCY VALIDATION
# ------------------------------------------------------------

# Convert date column into Date format
actual_day <- weekdays(as.Date(indian_roads_dataset$date))

# Compare actual weekday with recorded weekday
sum(actual_day != indian_roads_dataset$day_of_week)

# Extract hour from time column
actual_hour <- as.integer(
  substr(indian_roads_dataset$time, 1, 2)
)

# Compare extracted hour with recorded hour
sum(actual_hour != indian_roads_dataset$hour)

# Validate weekend indicators
actual_weekend <- as.integer(
  actual_day %in% c("Saturday", "Sunday")
)

sum(actual_weekend != indian_roads_dataset$is_weekend)


# ------------------------------------------------------------
# SECTION 6: LOCATION AND NUMERICAL VALIDATION
# ------------------------------------------------------------

# Examine city and state combinations
table(
  indian_roads_dataset$city,
  indian_roads_dataset$state
)

# Check peak-hour distribution
table(
  indian_roads_dataset$hour,
  indian_roads_dataset$is_peak_hour
)

# Examine numerical variables
summary(
  indian_roads_dataset[c(
    "latitude",
    "longitude",
    "temperature",
    "lanes",
    "vehicles_involved",
    "casualties",
    "risk_score"
  )]
)


# ============================================================
# END OF SCRIPT
# ============================================================
