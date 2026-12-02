# Smart Tourism Intelligence System Using Machine Learning and GIS

## MSc Data Science Dissertation Project

An integrated Smart Tourism Intelligence System combining Machine Learning and Geographic Information Systems (GIS) to analyse hotel booking behaviour and explore the spatial distribution of tourism-related facilities in London.

## 1. Project Overview

Tourism generates large amounts of data that can provide valuable insights into visitor behaviour, booking patterns and the geographical distribution of tourism facilities.

This project explores how machine learning and GIS can be integrated to support data-driven tourism intelligence through two complementary components:

- **Predictive Intelligence:** Machine learning models are developed to predict hotel booking cancellations using historical booking data.
- **Spatial Intelligence:** GIS-based spatial analysis is used to investigate the geographical distribution and concentration of tourism-related facilities across London.

The project demonstrates how predictive analytics and spatial analysis can contribute to a more data-driven understanding of tourism activity.

## 2. Research Objectives

The main objectives are:

1. To investigate hotel booking behaviour and identify factors associated with booking cancellations.
2. To develop and compare machine learning classification models for predicting hotel booking cancellations.
3. To evaluate model performance using multiple classification metrics.
4. To examine the spatial distribution of hotels, restaurants, tourist attractions and transport facilities in London.
5. To integrate predictive and spatial intelligence into a conceptual Smart Tourism Intelligence System.

## 3. Project Architecture

The project consists of two main analytical components.

### Component 1: Machine Learning – Predictive Intelligence

The predictive component uses the Hotel Booking Demand Dataset to investigate hotel booking cancellations.

**Data preparation and preprocessing**
- Dataset inspection and structural assessment.
- Identification and treatment of missing values.
- Handling of NULL and blank values.
- Duplicate record identification and removal.
- Exploratory Data Analysis (EDA).
- Correlation analysis.
- Feature selection and prevention of data leakage.

**Machine Learning Algorithms**

Three classification algorithms were developed and compared:

- Decision Tree
- Random Forest
- Logistic Regression

**Model Development**
- 80:20 training and testing split.
- Cross-validation for hyperparameter tuning.
- Model training and prediction.
- Confusion matrix analysis.
- ROC curve and AUC evaluation.
- Random Forest variable importance analysis.

### Component 2: GIS – Spatial Intelligence

The GIS component investigates the geographical distribution of tourism-related facilities across London.

The spatial datasets include:

- Hotels
- Restaurants
- Tourist attractions
- Transport stations

**Spatial Analysis Techniques**
- Spatial data preparation and visualisation.
- Kernel Density Estimation (KDE).
- Spatial hotspot identification.
- Geographical distribution and concentration analysis.
- Exploration of tourism facility patterns across London.

QGIS, QuickOSM and GeoDa were used in the spatial analysis workflow.

## 4. Machine Learning Results

Three classification models were evaluated using multiple performance metrics, including accuracy, precision, recall, specificity, F1-score, balanced accuracy, Cohen's Kappa and AUC.

**Random Forest achieved the strongest overall performance.**

| Evaluation Metric | Random Forest |
|---|---:|
| Accuracy | 82.15% |
| Recall | 57.07% |
| F1-score | 63.74% |
| Balanced Accuracy | 74.36% |
| AUC | 0.8605 |

The results indicate that Random Forest provided the strongest overall predictive performance among the three evaluated algorithms.

## 5. Technologies and Tools

| Category | Technologies |
|---|---|
| Programming | R |
| Data Analysis | Tidyverse, dplyr |
| Data Visualisation | ggplot2, corrplot |
| Machine Learning | caret, rpart, randomForest, glmnet |
| Model Evaluation | pROC, caret |
| GIS Software | QGIS |
| Spatial Analysis | GeoDa, QuickOSM |
| Spatial Data Format | GeoPackage (.gpkg) |
| Version Control | Git and GitHub |

## 6. Repository Structure

```text
Smart-Tourism-Intelligence-System/
│
├── hotel booking predicition.R
│
├── attraction.gpkg
├── hotel.gpkg
├── restaurant.gpkg
├── station.gpkg
│
├── smart tourism intelligence system.Rproj
│
└── .gitignore
```

## 7. How to Run the Project

**Requirements**

- R and RStudio
- Required R packages
- Hotel Booking Demand Dataset
- QGIS for spatial analysis

**Step 1: Clone the repository**

```bash
git clone https://github.com/bvksunar7/Smart-Tourism-Intelligence-System.git
```

**Step 2: Open the project**

Open `smart tourism intelligence system.Rproj` in RStudio.

**Step 3: Prepare the dataset**

The machine learning script requires `hotel_bookings.csv` in the working directory.

The CSV dataset is not currently included in this repository. Obtain it from an authorised source and place it in the project directory before running the script.

**Step 4: Install the required R packages**

```r
install.packages(c(
  "tidyverse",
  "ggplot2",
  "caret",
  "rpart",
  "randomForest",
  "glmnet",
  "pROC",
  "corrplot",
  "moments"
))
```

**Step 5: Run the machine learning script**

Open `hotel booking predicition.R` in RStudio and execute the script.

**Step 6: Explore the GIS datasets**

Open the GeoPackage files in QGIS to explore the spatial distribution of hotels, restaurants, attractions and transport stations.

## 8. Key Findings

- Random Forest achieved the strongest overall performance in predicting hotel booking cancellations.
- The model achieved an AUC of 0.8605, indicating good discriminatory ability.
- Tourism-related facilities showed geographical concentrations in central London.
- GIS analysis provided complementary spatial insights that could not be obtained from predictive modelling alone.
- Integrating machine learning and GIS offers a useful framework for developing data-driven tourism intelligence.

## 9. Future Improvements

Potential extensions include:

- Incorporating real-time tourism and hotel booking data.
- Integrating weather conditions, seasonal patterns and local events.
- Adding transport accessibility and visitor movement analysis.
- Developing interactive GIS dashboards.
- Exploring additional machine learning algorithms.
- Developing a real-time Smart Tourism Intelligence System.

## 10. Project Significance

This project demonstrates the practical application of Data Science, Machine Learning and GIS in tourism research.

By combining predictive modelling with geographical analysis, it provides a framework for understanding hotel booking behaviour and tourism facility distribution, supporting more informed and data-driven tourism planning.

---

**Project Type:** MSc Data Science Dissertation  
**Research Area:** Smart Tourism, Machine Learning and GIS  
**Programming Language:** R  
**Repository:** [Smart Tourism Intelligence System](https://github.com/bvksunar7/Smart-Tourism-Intelligence-System)
