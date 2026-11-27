# Road Accident Pattern Analysis in India using R

An exploratory data analysis and statistical study of road accident patterns using R, covering accident severity, causes, weather conditions, locations, and temporal trends.

## Project Overview

This project analyzes a dataset of Indian road accidents to explore patterns and relationships among accident-related variables. It uses data cleaning, exploratory data analysis, visualization, statistical tests, and regression analysis to understand the patterns present in the dataset.

The project was developed as part of an academic data analytics project.

## Objectives

- Import and inspect the road accident dataset.

- Clean and transform the data for analysis.

- Perform exploratory data analysis (EDA).

- Visualize accident patterns using graphical techniques.

- Analyze distributions, correlations, and statistical relationships.

- Apply chi-square tests, ANOVA, and regression analysis.

- Interpret the findings and document the limitations.

## Dataset Information

- **Source:** [Indian Road Accident Dataset (2022–2025) – Kaggle](https://www.kaggle.com/datasets/sehaj1104/indian-road-accident-dataset-20222025)

- **Records:** 20,000

- **Variables:** 24

- **Time period:** January 2022 – April 2025

- **Geographical scope:** Selected Indian cities and states.

The dataset contains information about accident locations, dates, timings, road types, weather, causes, severity, vehicles involved, casualties, and risk scores.

## Technologies and Tools

- **Programming language:** R

- **IDE:** RStudio

- **Visualization:** ggplot2

- **Version control:** Git and GitHub

- **Data formats:** CSV, PNG, TXT

## Project Structure

```         
Road-Accident-Pattern-Analysis/ │ ├── data/ │   ├── raw/ │   │   └── indian_roads_dataset.csv │   └── processed/ │       └── cleaned_road_accidents.csv │ ├── scripts/ │   ├── 01_data_inspection.R │   ├── 02_data_cleaning.R │   ├── 03_exploratory_data_analysis.R │   ├── 04_statistical_analysis.R │   ├── 05_findings_interpretation.R │   └── 06_model_validation.R │ ├── outputs/ │   ├── plots/ │   └── reports/ │ ├── .gitignore ├── README.md └── Road-Accident-Pattern-Analysis.Rproj
```

## Analysis Performed

### 1. Data Inspection and Collection

- Dataset import and structure inspection.

- Identification of variables and data types.

- Missing-value and duplicate checks.

- Data consistency validation.

### 2. Data Cleaning and Transformation

- Date and categorical data conversion.

- Validation of numerical and geographical values.

- Creation of year, month, and month-name variables.

- Export of the cleaned dataset.

### 3. Exploratory Data Analysis

- Accident severity distribution.

- City-wise accident distribution.

- Accident causes.

- Yearly and monthly trends.

- Hourly accident patterns.

- Weather and severity relationships.

- Road type and severity relationships.

### 4. Data Visualization

Created visualizations using ggplot2, including:

- Severity and city distribution charts.

- Accident cause and temporal trend charts.

- Weather and road-type comparisons.

- Correlation heatmap.

- Regression diagnostic plots.

### 5. Statistical Analysis

- Descriptive statistics.

- Frequency distributions.

- Pearson correlation analysis.

- Chi-square test.

- One-way ANOVA.

- Multiple linear regression.

### 6. Advanced Statistical Validation

- Shapiro-Wilk normality test.

- Fligner-Killeen variance homogeneity test.

- Variance Inflation Factor (VIF).

- Cook's distance influence analysis.

- Regression diagnostic plots.

## Key Findings

Some notable results from the analysis:

- **20,000** accident records were analyzed.

- Minor accidents represented approximately **55.12%** of the records.

- Major accidents represented approximately **29.94%**.

- Fatal accidents represented approximately **14.94%**.

- Chandigarh had the highest number of records among the cities represented.

- Distraction was the most frequently recorded accident cause.

- The chi-square test did not find statistically significant evidence of an association between weather and accident severity in this dataset.

- The regression model had an R-squared value of approximately **0.4965**.

These findings describe the downloaded dataset and should not be interpreted as verified national accident statistics.

## How to Run the Project

1.  Install R and RStudio.

2.  Clone or download this repository.

3.  Open `Road-Accident-Pattern-Analysis.Rproj` in RStudio.

4.  Install the required visualization package:

```         
install.packages("ggplot2")
```

5.  Run the scripts in numerical order from the `scripts/` directory:

```         
01_data_inspection.R 02_data_cleaning.R 03_exploratory_data_analysis.R 04_statistical_analysis.R 05_findings_interpretation.R 06_model_validation.R
```

6.  View the generated graphs in `outputs/plots/` and reports in `outputs/reports/`.

## Limitations

- The dataset was obtained from Kaggle and has not been independently verified against official accident records.

- Its unusually balanced category distributions may indicate that it is constructed or simulated.

- The dataset covers selected cities and states rather than every location in India.

- The 2025 data ends on April 15 and therefore covers only part of that year.

- Statistical associations do not establish causation.

- Regression results involving the recorded risk score require caution because the score may be derived from other variables in the dataset.

- Normality and equal-variance assumptions were not fully satisfied in the validation tests; consequently, the relevant statistical conclusions require qualification.

## Conclusion

This project demonstrates a complete R-based data analysis workflow, from dataset inspection and preprocessing to exploratory visualization, statistical testing, regression analysis, and interpretation.

It provides an opportunity to apply statistical and data visualization techniques to a road accident dataset while recognizing the importance of data quality, model assumptions, and responsible interpretation.

**Project:** Road Accident Pattern Analysis in India using R\
**Tools:** R, RStudio, ggplot2, Git, GitHub\
**Repository:** [Road-Accident-Pattern-Analysis](https://github.com/syedowes81-maker/Road-Accident-Pattern-Analysis)
