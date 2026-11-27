
# ============================================================
# PROJECT: ROAD ACCIDENT PATTERN ANALYSIS IN INDIA
# SCRIPT: 03 - ADVANCED EXPLORATORY DATA ANALYSIS
# THEME: DARK MODERN ANALYTICS
# ============================================================


# SECTION 1: LOAD LIBRARY

library(ggplot2)


# SECTION 2: IMPORT CLEANED DATASET

accidents <- read.csv(
  "data/processed/cleaned_road_accidents.csv",
  stringsAsFactors = FALSE
)

# Convert categorical columns into factors
categorical_columns <- c(
  "city", "state", "road_type", "weather",
  "visibility", "traffic_density", "cause",
  "accident_severity", "festival"
)

accidents[categorical_columns] <- lapply(
  accidents[categorical_columns],
  as.factor
)


# SECTION 3: CREATE OUTPUT DIRECTORY

if (!dir.exists("outputs/plots")) {
  dir.create("outputs/plots", recursive = TRUE)
}


# SECTION 4: DEFINE DARK THEME AND COLOURS

dark_theme <- theme_minimal(base_size = 12) +
  theme(
    plot.background = element_rect(
      fill = "#08111F",
      colour = NA
    ),
    panel.background = element_rect(
      fill = "#08111F",
      colour = NA
    ),
    panel.grid.major = element_line(
      colour = "#26364A",
      linewidth = 0.4
    ),
    panel.grid.minor = element_blank(),
    plot.title = element_text(
      colour = "white",
      face = "bold",
      size = 16
    ),
    plot.subtitle = element_text(
      colour = "#AAB8CA",
      size = 10
    ),
    axis.title = element_text(
      colour = "#DCE6F1",
      face = "bold"
    ),
    axis.text = element_text(
      colour = "#DCE6F1"
    ),
    legend.title = element_text(
      colour = "white",
      face = "bold"
    ),
    legend.text = element_text(
      colour = "#DCE6F1"
    ),
    legend.background = element_rect(
      fill = "#08111F",
      colour = NA
    ),
    legend.key = element_rect(
      fill = "#08111F",
      colour = NA
    ),
    plot.margin = margin(15, 20, 15, 15)
  )

severity_colours <- c(
  "fatal" = "#FF4D5A",
  "major" = "#FF9F43",
  "minor" = "#22A7F0"
)

accent_blue <- "#2685F7"
accent_teal <- "#18C7C0"
accent_orange <- "#FF9F43"


# SECTION 5: BASIC STATISTICS

cat("\n========== EDA SUMMARY ==========\n")

cat("Total accident records:", nrow(accidents), "\n")
cat("Cities covered:", nlevels(droplevels(accidents$city)), "\n")
cat("States covered:", nlevels(droplevels(accidents$state)), "\n")

cat("\nAccidents by severity:\n")
print(table(accidents$accident_severity))

cat("\nAccidents by cause:\n")
print(table(accidents$cause))

cat("\nAccidents by year:\n")
print(table(accidents$year))


# SECTION 6: ACCIDENT SEVERITY DISTRIBUTION

severity_data <- as.data.frame(
  table(accidents$accident_severity)
)

names(severity_data) <- c("severity", "count")

severity_data$percentage <- (
  severity_data$count / sum(severity_data$count)
) * 100

severity_plot <- ggplot(
  severity_data,
  aes(
    x = reorder(severity, -count),
    y = count,
    fill = severity
  )
) +
  geom_col(width = 0.65) +
  geom_text(
    aes(
      label = paste0(
        format(count, big.mark = ","),
        "\n",
        round(percentage, 1), "%"
      )
    ),
    vjust = -0.3,
    colour = "white",
    fontface = "bold",
    size = 4
  ) +
  scale_fill_manual(values = severity_colours) +
  scale_y_continuous(
    expand = expansion(mult = c(0, 0.18))
  ) +
  labs(
    title = "Road Accident Severity Distribution",
    subtitle = "Number and percentage of accidents by severity",
    x = "Accident Severity",
    y = "Number of Accidents"
  ) +
  dark_theme +
  theme(legend.position = "none")

ggsave(
  "outputs/plots/01_severity_distribution.png",
  severity_plot,
  width = 9,
  height = 6,
  dpi = 300,
  bg = "#08111F"
)


# SECTION 7: CITY-WISE ACCIDENT DISTRIBUTION

city_data <- as.data.frame(
  table(accidents$city)
)

names(city_data) <- c("city", "count")

city_plot <- ggplot(
  city_data,
  aes(
    x = reorder(city, count),
    y = count
  )
) +
  geom_col(
    fill = accent_blue,
    width = 0.65
  ) +
  geom_text(
    aes(label = format(count, big.mark = ",")),
    hjust = -0.2,
    colour = "white",
    fontface = "bold",
    size = 3.8
  ) +
  coord_flip() +
  scale_y_continuous(
    expand = expansion(mult = c(0, 0.18))
  ) +
  labs(
    title = "City-Wise Road Accident Distribution",
    subtitle = "Comparison of accident records across cities",
    x = "City",
    y = "Number of Accidents"
  ) +
  dark_theme

ggsave(
  "outputs/plots/02_city_distribution.png",
  city_plot,
  width = 9,
  height = 6,
  dpi = 300,
  bg = "#08111F"
)


# SECTION 8: ACCIDENT CAUSE ANALYSIS

cause_data <- as.data.frame(
  table(accidents$cause)
)

names(cause_data) <- c("cause", "count")

cause_plot <- ggplot(
  cause_data,
  aes(
    x = reorder(cause, count),
    y = count,
    fill = cause
  )
) +
  geom_col(width = 0.65) +
  geom_text(
    aes(label = format(count, big.mark = ",")),
    hjust = -0.2,
    colour = "white",
    fontface = "bold",
    size = 3.8
  ) +
  coord_flip() +
  scale_fill_brewer(palette = "Set2") +
  scale_y_continuous(
    expand = expansion(mult = c(0, 0.18))
  ) +
  labs(
    title = "Major Causes of Road Accidents",
    subtitle = "Distribution of records across reported causes",
    x = "Accident Cause",
    y = "Number of Accidents"
  ) +
  dark_theme +
  theme(legend.position = "none")

ggsave(
  "outputs/plots/03_accident_causes.png",
  cause_plot,
  width = 9,
  height = 6,
  dpi = 300,
  bg = "#08111F"
)


# SECTION 9: YEAR-WISE ACCIDENT TREND

year_data <- aggregate(
  accident_id ~ year,
  data = accidents,
  FUN = length
)

names(year_data) <- c("year", "count")

year_plot <- ggplot(
  year_data,
  aes(x = year, y = count)
) +
  geom_line(
    colour = accent_teal,
    linewidth = 1.3
  ) +
  geom_point(
    colour = accent_orange,
    size = 3.5
  ) +
  geom_text(
    aes(label = format(count, big.mark = ",")),
    vjust = -1,
    colour = "white",
    fontface = "bold"
  ) +
  scale_x_continuous(
    breaks = sort(unique(year_data$year))
  ) +
  scale_y_continuous(
    expand = expansion(mult = c(0.05, 0.2))
  ) +
  labs(
    title = "Year-Wise Road Accident Trend",
    subtitle = "2022–2024 are full years; 2025 contains records only through April 15",
    x = "Year",
    y = "Number of Accidents"
  ) +
  dark_theme

ggsave(
  "outputs/plots/04_yearly_trend.png",
  year_plot,
  width = 9,
  height = 6,
  dpi = 300,
  bg = "#08111F"
)


# SECTION 10: MONTH-WISE ACCIDENT DISTRIBUTION

# Calculate accident counts for each year and month
year_month_data <- aggregate(
  accident_id ~ year + month,
  data = accidents,
  FUN = length
)

names(year_month_data) <- c("year", "month", "count")

# Calculate average monthly accidents across available years
month_data <- aggregate(
  count ~ month,
  data = year_month_data,
  FUN = mean
)

month_data$month_name <- factor(
  month_data$month,
  levels = 1:12,
  labels = month.abb
)

month_plot <- ggplot(
  month_data,
  aes(x = month_name, y = count)
) +
  geom_col(
    fill = accent_teal,
    width = 0.7
  ) +
  geom_text(
    aes(label = round(count)),
    vjust = -0.4,
    colour = "white",
    size = 3
  ) +
  scale_y_continuous(
    expand = expansion(mult = c(0, 0.15))
  ) +
  labs(
    title = "Average Monthly Road Accident Distribution",
    subtitle = "Average accident records per available year",
    x = "Month",
    y = "Average Number of Accidents"
  ) +
  dark_theme

ggsave(
  "outputs/plots/05_monthly_distribution.png",
  month_plot,
  width = 10,
  height = 6,
  dpi = 300,
  bg = "#08111F"
)



# SECTION 11: HOUR-WISE ACCIDENT DISTRIBUTION

hour_data <- aggregate(
  accident_id ~ hour,
  data = accidents,
  FUN = length
)

names(hour_data) <- c("hour", "count")

hour_plot <- ggplot(
  hour_data,
  aes(x = hour, y = count)
) +
  geom_area(
    fill = accent_blue,
    alpha = 0.2
  ) +
  geom_line(
    colour = accent_teal,
    linewidth = 1.3
  ) +
  geom_point(
    colour = accent_orange,
    size = 2.5
  ) +
  scale_x_continuous(breaks = 0:23) +
  labs(
    title = "Road Accidents by Hour of the Day",
    subtitle = "Distribution across the 24-hour period",
    x = "Hour (24-hour format)",
    y = "Number of Accidents"
  ) +
  dark_theme

ggsave(
  "outputs/plots/06_hourly_distribution.png",
  hour_plot,
  width = 11,
  height = 6,
  dpi = 300,
  bg = "#08111F"
)


# SECTION 12: WEATHER VS ACCIDENT SEVERITY

weather_plot <- ggplot(
  accidents,
  aes(
    x = weather,
    fill = accident_severity
  )
) +
  geom_bar(
    position = "fill",
    width = 0.65
  ) +
  scale_fill_manual(values = severity_colours) +
  scale_y_continuous(
    labels = function(x) paste0(round(x * 100), "%")
  ) +
  labs(
    title = "Weather Conditions vs Accident Severity",
    subtitle = "Percentage distribution of severity within each weather category",
    x = "Weather Condition",
    y = "Percentage of Accidents",
    fill = "Severity"
  ) +
  dark_theme

ggsave(
  "outputs/plots/07_weather_vs_severity.png",
  weather_plot,
  width = 9,
  height = 6,
  dpi = 300,
  bg = "#08111F"
)


# SECTION 13: ROAD TYPE VS ACCIDENT SEVERITY

road_plot <- ggplot(
  accidents,
  aes(
    x = road_type,
    fill = accident_severity
  )
) +
  geom_bar(
    position = "fill",
    width = 0.65
  ) +
  scale_fill_manual(values = severity_colours) +
  scale_y_continuous(
    labels = function(x) paste0(round(x * 100), "%")
  ) +
  labs(
    title = "Road Type vs Accident Severity",
    subtitle = "Percentage distribution of severity within each road type",
    x = "Road Type",
    y = "Percentage of Accidents",
    fill = "Severity"
  ) +
  dark_theme

ggsave(
  "outputs/plots/08_road_type_vs_severity.png",
  road_plot,
  width = 9,
  height = 6,
  dpi = 300,
  bg = "#08111F"
)


# SECTION 14: CORRELATION HEATMAP

numeric_data <- accidents[c(
  "hour",
  "is_weekend",
  "lanes",
  "traffic_signal",
  "temperature",
  "vehicles_involved",
  "casualties",
  "is_peak_hour",
  "risk_score"
)]

correlation_matrix <- cor(
  numeric_data,
  use = "complete.obs"
)

correlation_data <- as.data.frame(
  as.table(correlation_matrix)
)

names(correlation_data) <- c(
  "variable_1",
  "variable_2",
  "correlation"
)

correlation_plot <- ggplot(
  correlation_data,
  aes(
    x = variable_1,
    y = variable_2,
    fill = correlation
  )
) +
  geom_tile(
    colour = "#08111F",
    linewidth = 0.8
  ) +
  geom_text(
    aes(label = sprintf("%.2f", correlation)),
    colour = "white",
    size = 3
  ) +
  scale_fill_gradient2(
    low = "#2685F7",
    mid = "#17263B",
    high = "#FF9F43",
    midpoint = 0,
    limits = c(-1, 1)
  ) +
  labs(
    title = "Correlation Heatmap",
    subtitle = "Relationships between selected numerical variables",
    x = NULL,
    y = NULL,
    fill = "Correlation"
  ) +
  dark_theme +
  theme(
    axis.text.x = element_text(
      angle = 45,
      hjust = 1,
      size = 9
    ),
    axis.text.y = element_text(size = 9)
  )

ggsave(
  "outputs/plots/09_correlation_heatmap.png",
  correlation_plot,
  width = 11,
  height = 9,
  dpi = 300,
  bg = "#08111F"
)


# SECTION 15: COMPLETION MESSAGE

cat("\n====================================\n")
cat("ADVANCED EDA COMPLETED SUCCESSFULLY\n")
cat("====================================\n")

cat("Total records analysed:", nrow(accidents), "\n")
cat("Total graphs generated: 9\n")
cat("Output folder: outputs/plots/\n")
