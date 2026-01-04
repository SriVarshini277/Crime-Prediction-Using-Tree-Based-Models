# Crime Prediction Using Tree-Based Models
A comparative analysis of regression tree and random forest models for predicting crime rates across US jurisdictions using socioeconomic and law enforcement variables.

## Overview
This project explores two tree-based machine learning approaches to understand and predict crime rates:
- **Regression Tree**: A single interpretable decision tree with cross-validation-based pruning
- **Random Forest**: An ensemble of 500 trees for improved predictive accuracy

Project Structure

├── crime_analysis.R      # Main R script with regression tree and random forest models

├── uscrime.txt          # Dataset with crime statistics for 47 US jurisdictions

├── writeup.pdf          # Detailed analysis and results documentation

└── README.md            # Project documentation

## Dataset
The analysis uses the `uscrime.txt` dataset containing crime statistics and socioeconomic indicators for 47 US jurisdictions. Key variables include:
- **Po1, Po2**: Police funding and personnel metrics
- Socioeconomic factors (wealth, inequality, employment, etc.)
- **Target variable**: Crime rate per jurisdiction

## Requirements
```r
# Required R packages
install.packages("tree")
install.packages("randomForest")
```

## Methodology
### Regression Tree Model
1. Built initial tree using all predictor variables
2. Applied 5-fold cross-validation to determine optimal tree size
3. Pruned tree to prevent overfitting (optimal size: 2 leaf nodes)
4. Evaluated performance using R-squared metric

### Random Forest Model
1. Constructed ensemble of 500 decision trees
2. Each tree trained on bootstrap sample with random feature subsets
3. Predictions averaged across all trees
4. Variable importance calculated using %IncMSE metric

## Results
| Model | Cross-Validated R² | Interpretation |
|-------|-------------------|----------------|
| Regression Tree | 0.363 | Simple, interpretable decision rules |
| Random Forest | 0.900 | High accuracy but potential overfitting concerns |

### Important Note on Model Performance
The random forest's extremely high R² (0.90) on this small dataset (n=47) suggests possible overfitting. The model may be memorizing patterns rather than learning generalizable relationships. Independent validation data would be needed to confirm true predictive performance.

## Key Findings
### Regression Tree Insights
- **Interpretability**: Reveals explicit decision rules with 2-4 key variables (primarily Po1, Po2) dominating splits
- **Threshold Effects**: Exposes non-linear relationships and critical policy thresholds (e.g., "if Po1 > 7.5"), indicating crime rates may change dramatically when certain conditions are crossed

### Random Forest Insights
- **Variable Importance**: Police funding metrics (Po1, Po2) and wealth indicators consistently rank as strongest predictors
- **Interaction Effects**: Captures complex variable interactions missed by single trees, suggesting crime depends on combinations of factors rather than simple thresholds


## Model Interpretation

The regression tree model prioritizes **interpretability**, making it valuable for:
- Policy planning and intervention strategies
- Understanding threshold effects in crime prevention
- Communication with non-technical stakeholders

The random forest model prioritizes **accuracy**, making it suitable for:
- Predictive analytics when interpretability is less critical
- Capturing complex multi-variable interactions
- Variable importance assessment across multiple model specifications

## Limitations
- Small sample size (n=47) limits generalizability
- Random forest performance may not transfer to new jurisdictions
- No truly independent test set for validation
- Temporal dynamics not captured (cross-sectional data)

## Recommendations
1. Collect additional data from more jurisdictions for robust validation
2. Consider the simpler tree model for policy applications requiring transparency
3. Use random forest variable importance to guide feature engineering
4. Validate findings with independent out-of-sample data before deployment



## Acknowledgments

Dataset and analysis methodology based on academic coursework in predictive analytics and tree-based modeling techniques.
