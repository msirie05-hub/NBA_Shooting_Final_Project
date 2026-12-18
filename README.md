# NBA Shooting Data Analysis & Prediction (2021–2026)

## Project Overview

This project analyzes NBA regular-season shooting data across five seasons (2021–22 through 2025–26) to investigate factors associated with shooting efficiency and predict the probability of a successful shot.

Using statistical analysis, data visualization, and machine learning techniques, this project examines how shot location, shot distance, shot type, and game circumstances influence shooting performance.

## Project Reports

- [View Full NBA Shooting Data Analysis](https://msirie05-hub.github.io/NBA_Shooting_Final_Project/NBA-Shooting-Data-Analysis.html)
- [View NBA Shooting Data Codebook](https://msirie05-hub.github.io/NBA_Shooting_Final_Project/NBA-Shoot-Data-Codebook.html)

## Dataset

Data was collected using the `hoopR` package in R, which provides access to NBA shot chart data.

| Dataset Information | Details |
|---|---|
| Total Observations | 1,091,329 |
| Original Variables | 26 |
| Seasons | 2021–22 to 2025–26 |
| Game Type | Regular Season |
| Response Variable | Shot Made or Missed |
| Data Source | NBA Stats via hoopR |

### Data Distribution

| Season | Shot Attempts |
|---|---:|
| 2021–22 | 216,722 |
| 2022–23 | 217,220 |
| 2023–24 | 218,700 |
| 2024–25 | 219,527 |
| 2025–26 | 219,160 |
| **Total** | **1,091,329** |

## Project Objectives

- Identify important predictors of NBA shooting success.
- Examine shooting efficiency across different court locations.
- Compare two-point and three-point shooting efficiency.
- Investigate shooting performance under different game circumstances.
- Develop and evaluate classification models for predicting shot outcomes.
- Compare traditional statistical models with machine learning approaches.

## Methodology

### 1. Data Collection and Preprocessing

- Collected and combined five seasons of NBA shot-level data.
- Selected relevant variables for exploratory analysis and predictive modeling.
- Examined the dataset for missing values.
- Converted categorical predictors into factors.
- Engineered additional variables, including time remaining, shot value, and points scored.

### 2. Exploratory Data Analysis

- Shot outcome distribution
- Shooting efficiency by shot distance and location
- Two-point versus three-point shooting performance
- Expected points per shot
- Shooting performance by quarter and time remaining
- Team-level shooting comparisons

### 3. Predictive Modeling

Three classification approaches were developed and evaluated:

| Model | Purpose |
|---|---|
| Logistic Regression | Baseline statistical classification model |
| Elastic Net Logistic Regression | Regularized classification model |
| Random Forest | Nonlinear, tree-based classification model |

### 4. Model Validation

Grouped training and testing splits and five-fold grouped cross-validation were used to account for observations belonging to the same NBA game.

Grouping observations by `GAME_ID` helps prevent shots from the same game from appearing in both training and validation datasets.

Models were evaluated using:

- Accuracy
- ROC AUC
- Sensitivity
- Specificity

Hyperparameter tuning was performed for elastic net and random forest models.

## Key Findings

### Overall Shooting Performance

| Shot Outcome | Observations | Percentage |
|---|---:|---:|
| Made | 512,722 | 46.89% |
| Missed | 578,607 | 53.11% |

### Shooting Efficiency by Shot Type

| Shot Type | Attempts | Field Goal % | Points per Shot |
|---|---:|---:|---:|
| Two-Point | 650,851 | 54.42% | 1.088 |
| Three-Point | 440,478 | 36.00% | 1.080 |

### Shooting Efficiency by Court Location

| Shot Zone | Field Goal % | Points per Shot |
|---|---:|---:|
| Restricted Area | 66.34% | 1.327 |
| Right Corner 3 | 38.75% | 1.163 |
| Left Corner 3 | 38.58% | 1.157 |
| Above the Break 3 | 35.27% | 1.058 |
| In the Paint (Non-Restricted Area) | 44.06% | 0.881 |
| Mid-Range | 41.56% | 0.832 |
| Backcourt | 3.07% | 0.092 |

- Shots within the restricted area produced the highest average points per attempt.
- Corner three-pointers were more efficient than above-the-break three-pointers.
- Mid-range shots generated relatively low average points per attempt.
- Despite differences in shooting percentages, two-point and three-point attempts produced similar overall points per shot.

## Repository Contents

| File | Description |
|---|---|
| `NBA Shooting Data Analysis.Rmd` | Main analysis and predictive modeling code |
| `NBA-Shooting-Data-Analysis.html` | Rendered project report |
| `NBA Shoot Data Codebook.Rmd` | Dataset documentation source file |
| `NBA-Shoot-Data-Codebook.html` | Rendered dataset codebook |
| `hoopR_cleaned.R` | Data collection and preprocessing script |
| `nba_shots_2021_2026.csv` | NBA shot-level dataset |
| `enet_results.rds` | Saved elastic net tuning results |
| `rf_results.rds` | Saved random forest tuning results |
| `NBA_Shooting_Final_Project.Rproj` | RStudio project file |

Large datasets and saved model results are managed using Git Large File Storage (Git LFS).

## Tools & Technologies

- R
- RStudio
- R Markdown
- tidyverse
- ggplot2
- hoopR
- tidymodels
- glmnet
- ranger
- Git & GitHub
- Git LFS

## Limitations

- Shot-level data does not fully capture defensive pressure, defender proximity, or player fatigue.
- Individual player shooting ability is not explicitly incorporated into the predictive models.
- Shooting efficiency comparisons are observational and do not establish causal relationships.
- Model performance may vary across future NBA seasons.

## Future Improvements

- Incorporate player-specific shooting characteristics.
- Include defensive tracking and defender proximity data.
- Explore gradient boosting and additional machine learning approaches.
- Develop interactive shot charts and shooting efficiency dashboards.
- Evaluate model performance on future NBA seasons.

## Author

**Michael Irie**

Statistics & Data Science and Economics

University of California, Santa Barbara
