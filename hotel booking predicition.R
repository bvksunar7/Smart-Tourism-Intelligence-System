setwd(dirname(file.choose()))
getwd()

install.packages("tidyverse")
library(tidyverse)

hotel_data <- read.csv("hotel_bookings.csv")
head(hotel_data)

#check the number of rows and columns
dim(hotel_data)

# Examine all variable names by creating table
data.frame(
  Variable = names(hotel_data)
)

# Check the structure of the dataset
str(hotel_data)
summary(hotel_data)

# Check missing values 
missing_values <- colSums(is.na(hotel_data))
missing_values

#where is this missing values
hotel_data[is.na(hotel_data$children), ]

# Repalcing missing values with 0
hotel_data$children[is.na(hotel_data$children)] <- 0

#checking again is there no missing values 
colSums(is.na(hotel_data))

# checking missing values of children only for more sure
sum(is.na(hotel_data$children))

# Again checking the number of rows and columns to make sure i donot delete missing values
dim(hotel_data)

# checking for Null values
sapply(hotel_data, function(x) sum(x == "NULL", na.rm = TRUE))

# checking for Blanks values
sapply(hotel_data, function(x) sum(x == "", na.rm = TRUE))


#Replacing NULL values

# Replace NULL in country with "Unknown"
hotel_data$country[hotel_data$country == "NULL"] <- "Unknown"

# Replace NULL in agent with 0
hotel_data$agent[hotel_data$agent == "NULL"] <- 0

# Replace NULL in company with 0
hotel_data$company[hotel_data$company == "NULL"] <- 0


#converting agent and company into Numeric 

hotel_data$agent <- as.numeric(hotel_data$agent)
hotel_data$company <- as.numeric(hotel_data$company)

#### checking again###

# Check country
table(hotel_data$country == "Unknown")

# Check agent
table(hotel_data$agent == 0)

# Check company
table(hotel_data$company == 0)


# Now checking structure of country, agent and company

str(hotel_data[, c("country", "agent", "company")])

# check for duplicates records

sum(duplicated(hotel_data))

# Removing duplicates records

hotel_clean <- hotel_data[!duplicated(hotel_data), ]

#check the number of rows and columns after removing duplicates records
dim(hotel_clean)

## Checking again for duplicate values 
sum(duplicated(hotel_clean))

## Save the cleaning dataset ##

write.csv(hotel_clean,
          "hotel_bookings_clean.csv",
          row.names = FALSE)

## Exploratory Data Analysis (EDA) ###

## For Uni variate ##

## This one is for Numerical Variables ## 

## Histogram ##

library(ggplot2)
library(tidyr)
library(dplyr)

numerical_vars <- c(
  "lead_time",
  "adr",
  "adults",
  "children",
  "babies",
  "stays_in_week_nights",
  "stays_in_weekend_nights",
  "booking_changes",
  "days_in_waiting_list",
  "total_of_special_requests"
)

hist_data <- hotel_clean %>%
  select(all_of(numerical_vars)) %>%
  pivot_longer(cols = everything(),
               names_to = "Variable",
               values_to = "Value")

ggplot(hist_data, aes(x = Value)) +
  geom_histogram(fill = "steelblue",
                 color = "black",
                 bins = 30) +
  facet_wrap(~Variable,
             scales = "free",
             ncol = 2) +
  theme_minimal() +
  labs(title = "Histograms of Numerical Variables")

## Saving image directly into device ##

ggsave("Figure_4_1_Histograms.png",
       width = 12,
       height = 15,
       dpi = 300)

### Boxplots ##

ggplot(hist_data,
       aes(x = Variable,
           y = Value)) +
  geom_boxplot(fill = "orange") +
  coord_flip() +
  facet_wrap(~Variable,
             scales = "free",
             ncol = 2) +
  theme_minimal() +
  labs(title = "Boxplots of Numerical Variables",
       x = "",
       y = "")

## saving image direct to device ##

ggsave("Figure_4_2_Boxplots.png",
       width = 12,
       height = 15,
       dpi = 300)

## QQ Plots ##

ggplot(hist_data,
       aes(sample = Value)) +
  stat_qq() +
  stat_qq_line(colour = "red") +
  facet_wrap(~Variable,
             scales = "free",
             ncol = 2) +
  theme_minimal() +
  labs(title = "QQ Plots of Numerical Variables")
 
## saving image direct to device ##

ggsave("Figure_4_3_QQPlots.png",
       width = 12,
       height = 15,
       dpi = 300)

## 
install.packages("moments")
library(moments)

distribution_results <- data.frame()

set.seed(123)

for (var in numerical_vars) {
  
  x <- na.omit(hotel_clean[[var]])
  
  if(length(x) > 5000){
    x_sample <- sample(x, 5000)
  } else{
    x_sample <- x
  }
  
  shapiro <- shapiro.test(x_sample)
  
  distribution_results <- rbind(
    distribution_results,
    data.frame(
      Variable = var,
      Skewness = round(skewness(x), 3),
      Kurtosis = round(kurtosis(x), 3),
      Shapiro_W = round(shapiro$statistic, 4),
      P_Value = round(shapiro$p.value, 5),
      Distribution = ifelse(shapiro$p.value > 0.05,
                            "Normal",
                            "Non-Normal")
    )
  )
}

distribution_results

## save csv file in device ##
write.csv(
  distribution_results,
  "Distribution_Assessment.csv",
  row.names = FALSE
)

## Univariate Analysis for Categorical Variables ##

library(ggplot2)
categorical_vars <- c(
  "hotel",
  "arrival_date_month",
  "meal",
  "market_segment",
  "distribution_channel",
  "reserved_room_type",
  "assigned_room_type",
  "deposit_type",
  "customer_type",
  "reservation_status"
)


library(tidyverse)

categorical_data <- hotel_clean %>%
  select(all_of(categorical_vars)) %>%
  pivot_longer(
    cols = everything(),
    names_to = "Variable",
    values_to = "Category"
  )

ggplot(categorical_data,
       aes(x = Category)) +
  geom_bar(fill = "steelblue") +
  facet_wrap(~Variable,
             scales = "free",
             ncol = 2) +
  labs(
    title = "Bar Charts of Categorical Variables",
    x = "",
    y = "Frequency"
  ) +
  theme_minimal() +
  theme(
    axis.text.x = element_text(
      angle = 45,
      hjust = 1,
      size = 8
    ),
    strip.text = element_text(face = "bold")
  )
 
ggsave(
  "Figure_4_4_Categorical_BarCharts.png",
  width = 14,
  height = 16,
  dpi = 300
)

## bar chart for top 10 countries beacuse it has 175 countries which makes the figure un readable  ##


top10_country <- hotel_clean %>%
  count(country, sort = TRUE) %>%
  slice(1:10)

ggplot(top10_country,
       aes(x = reorder(country, n),
           y = n)) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(
    title = "Top 10 Countries by Number of Bookings",
    x = "Country",
    y = "Frequency"
  ) +
  theme_minimal()
ggsave(
  "Figure_4_5_Top_10_countries.png",
  width = 14,
  height = 16,
  dpi = 300
)

### Bivariate Analysis ###

#### Numerical Variables vs Cancellation #####

library(tidyverse)

num_data <- hotel_clean %>%
  select(all_of(numerical_vars), is_canceled) %>%
  pivot_longer(
    cols = all_of(numerical_vars),
    names_to = "Variable",
    values_to = "Value"
  )

ggplot(num_data,
       aes(x = factor(is_canceled),
           y = Value,
           fill = factor(is_canceled))) +
  geom_boxplot() +
  facet_wrap(~Variable,
             scales = "free",
             ncol = 2) +
  labs(
    title = "Numerical Variables by Booking Cancellation",
    x = "Cancellation Status",
    y = ""
  ) +
  scale_x_discrete(labels = c("Not Cancelled", "Cancelled")) +
  theme_minimal() +
  theme(legend.position = "none")

ggsave(
  "Figure_4_6_Numerical_vs_Cancellation.png",
  width = 14,
  height = 16,
  dpi = 300
)

#### Categorical Variables vs Cancellation ####

cat_data <- hotel_clean %>%
  select(all_of(categorical_vars), is_canceled) %>%
  pivot_longer(
    cols = all_of(categorical_vars),
    names_to = "Variable",
    values_to = "Category"
  )

ggplot(cat_data,
       aes(x = Category,
           fill = factor(is_canceled))) +
  geom_bar(position = "fill") +
  facet_wrap(~Variable,
             scales = "free",
             ncol = 2) +
  labs(
    title = "Categorical Variables by Booking Cancellation",
    x = "",
    y = "Proportion",
    fill = "Cancellation"
  ) +
  scale_fill_discrete(
    labels = c("Not Cancelled", "Cancelled")
  ) +
  theme_minimal() +
  theme(
    axis.text.x = element_text(
      angle = 45,
      hjust = 1,
      size = 8
    )
  )

ggsave(
  "Figure_4_7_Categorical_vs_Cancellation.png",
  width = 14,
  height = 16,
  dpi = 300
)

### Correlation Analysis ###

numeric_data <- hotel_clean[, numerical_vars]

correlation_matrix <- cor(
  numeric_data,
  use = "complete.obs",
  method = "pearson"
)

round(correlation_matrix, 2)

 ########## Correlation Heatmap ############

install.packages("corrplot")
library(corrplot)
corrplot(
  correlation_matrix,
  method = "color",
  type = "upper",
  addCoef.col = "black",
  tl.col = "black",
  tl.srt = 45,
  number.cex = 0.7
)

png("Figure_4_8_Correlation_Heatmap.png",
    width = 1000,
    height = 800)

corrplot(
  correlation_matrix,
  method = "color",
  type = "upper",
  addCoef.col = "black",
  tl.col = "black",
  tl.srt = 45
)

dev.off()

#### Feature Selection ####
## I am removing reservation_status,reservation_status_date,assigned_room_type because it cause data leakages
### Updating model dataset ##
hotel_model <- hotel_clean %>%
  select(
    -reservation_status,
    -reservation_status_date,
    -assigned_room_type
  )
str(hotel_model) ## Check remaining datasets ##

######## converting char to factors ########
library(dplyr)

hotel_model <- hotel_model %>%
  mutate(across(where(is.character), as.factor))

str(hotel_model)

######### Convert the target variable #########
hotel_model$is_canceled <- factor(
  hotel_model$is_canceled,
  levels = c(0, 1),
  labels = c("Not_Cancelled", "Cancelled")
)

str(hotel_model)

######## Splitting Train and Test data
###### creating traning dataset for RF cause county has 178 categories data which randomforest library canot handel
hotel_model <- hotel_model[, !names(hotel_model) %in% "country"]

install.packages("caret")
library(caret)
set.seed(123)
train_index <- createDataPartition(
  hotel_model$is_canceled,
  p = 0.80,
  list = FALSE
)


train_data <- hotel_model[train_index, ]

test_data <- hotel_model[-train_index, ]

dim(train_data)

dim(test_data)

########## Hyperparameter Tunnnig  ############

############ DEcision Tree #####

library(caret)
library(rpart)

set.seed(123)

tree_tune <- train(
  is_canceled ~ .,
  data = train_data,
  method = "rpart",
  trControl = trainControl(
    method = "cv",
    number = 5
  ),
  tuneLength = 10
)

# Best parameter
tree_tune$bestTune

plot(tree_tune)

######## Build the tunned Decison tree

decision_tree_tuned <- rpart(
  is_canceled ~ .,
  data = train_data,
  method = "class",
  cp = tree_tune$bestTune$cp
)

print(decision_tree_tuned)

plot(decision_tree_tuned)
text(decision_tree_tuned, cex = 0.6)

######### Tunning Random Forest

library(caret)
library(randomForest)

set.seed(123)

rf_tune <- train(
  is_canceled ~ .,
  data = train_data,
  method = "rf",
  trControl = trainControl(
    method = "cv",
    number = 3
  ),
  tuneGrid = expand.grid(
    mtry = c(5, 10, 15, 20, 25, 27)
  ),
  ntree = 200
)

print(rf_tune)
rf_tune$bestTune

########## Build the final Random Forest

library(randomForest)
set.seed(123)

rf_model_tuned <- randomForest(
  is_canceled ~ .,
  data = train_data,
  ntree = 500,
  mtry = 10,
  importance = TRUE
)

print(rf_model_tuned)

############ Logistic Regression Tunning
install.packages("glmnet")
library(glmnet)
library(caret)
set.seed(123)

logistic_tune <- train(
  is_canceled ~ .,
  data = train_data,
  method = "glmnet",
  trControl = trainControl(
    method = "cv",
    number = 5
  ),
  tuneLength = 10,
  family = "binomial"
)

print(logistic_tune)

############# Evaluation

# ################## Decision Tree Predictions

tree_pred <- predict(
  decision_tree_tuned,
  test_data,
  type = "class"
)

# Confusion Matrix - Cancelled as positive class

tree_cm <- confusionMatrix(
  tree_pred,
  test_data$is_canceled,
  positive = "Cancelled"
)

# Display Results

print("Decision Tree Confusion Matrix - Cancelled as Positive:")
print(tree_cm)

# Performance Metrics

tree_results <- data.frame(
  Model = "Decision Tree",
  Accuracy = as.numeric(tree_cm$overall["Accuracy"]),
  Kappa = as.numeric(tree_cm$overall["Kappa"]),
  Precision = as.numeric(tree_cm$byClass["Pos Pred Value"]),
  Recall = as.numeric(tree_cm$byClass["Sensitivity"]),
  Specificity = as.numeric(tree_cm$byClass["Specificity"]),
  F1_Score = as.numeric(tree_cm$byClass["F1"]),
  Balanced_Accuracy = as.numeric(tree_cm$byClass["Balanced Accuracy"])
)

print(tree_results)

############### Random Forest Predictions

rf_pred <- predict(
  rf_model_tuned,
  test_data
)

# Confusion Matrix - Cancelled as positive class
rf_cm_cancelled <- confusionMatrix(
  rf_pred,
  test_data$is_canceled,
  positive = "Cancelled"
)

print("Random Forest Confusion Matrix - Cancelled as Positive:")
print(rf_cm_cancelled)

# Performance Metrics
rf_results_cancelled <- data.frame(
  Model = "Random Forest",
  Accuracy = as.numeric(rf_cm_cancelled$overall["Accuracy"]),
  Kappa = as.numeric(rf_cm_cancelled$overall["Kappa"]),
  Precision = as.numeric(rf_cm_cancelled$byClass["Pos Pred Value"]),
  Recall = as.numeric(rf_cm_cancelled$byClass["Sensitivity"]),
  Specificity = as.numeric(rf_cm_cancelled$byClass["Specificity"]),
  F1_Score = as.numeric(rf_cm_cancelled$byClass["F1"]),
  Balanced_Accuracy = as.numeric(rf_cm_cancelled$byClass["Balanced Accuracy"])
)

print(rf_results_cancelled)

# ################## Logistic Regression Predictions

logistic_pred <- predict(
  logistic_tune,
  test_data
)

# Confusion Matrix - Cancelled as positive class

logistic_cm <- confusionMatrix(
  logistic_pred,
  test_data$is_canceled,
  positive = "Cancelled"
)

# Display Results

print("Logistic Regression Confusion Matrix - Cancelled as Positive:")
print(logistic_cm)

# Performance Metrics

logistic_results <- data.frame(
  Model = "Logistic Regression",
  Accuracy = as.numeric(logistic_cm$overall["Accuracy"]),
  Kappa = as.numeric(logistic_cm$overall["Kappa"]),
  Precision = as.numeric(logistic_cm$byClass["Pos Pred Value"]),
  Recall = as.numeric(logistic_cm$byClass["Sensitivity"]),
  Specificity = as.numeric(logistic_cm$byClass["Specificity"]),
  F1_Score = as.numeric(logistic_cm$byClass["F1"]),
  Balanced_Accuracy = as.numeric(logistic_cm$byClass["Balanced Accuracy"])
)

print(logistic_results)

############## ROC and AUC
library(pROC)

# =========================
# Decision Tree ROC and AUC
# =========================

tree_prob <- predict(
  decision_tree_tuned,
  test_data,
  type = "prob"
)[, "Cancelled"]

tree_roc <- roc(
  test_data$is_canceled,
  tree_prob,
  levels = c("Not_Cancelled", "Cancelled"),
  direction = "<"
)

tree_auc <- auc(tree_roc)


# =========================
# Random Forest ROC and AUC
# =========================

rf_prob <- predict(
  rf_model_tuned,
  test_data,
  type = "prob"
)[, "Cancelled"]

rf_roc <- roc(
  test_data$is_canceled,
  rf_prob,
  levels = c("Not_Cancelled", "Cancelled"),
  direction = "<"
)

rf_auc <- auc(rf_roc)


# =========================
# Logistic Regression ROC and AUC
# =========================

logistic_prob <- predict(
  logistic_tune,
  test_data,
  type = "prob"
)[, "Cancelled"]

logistic_roc <- roc(
  test_data$is_canceled,
  logistic_prob,
  levels = c("Not_Cancelled", "Cancelled"),
  direction = "<"
)

logistic_auc <- auc(logistic_roc)


# =========================
# Display AUC Results
# =========================

auc_results <- data.frame(
  Model = c(
    "Decision Tree",
    "Random Forest",
    "Logistic Regression"
  ),
  AUC = c(
    as.numeric(tree_auc),
    as.numeric(rf_auc),
    as.numeric(logistic_auc)
  )
)

print(auc_results)


# =========================
# Three Separate ROC Figures
# =========================

plot(
  tree_roc,
  main = "ROC Curve - Decision Tree",
  print.auc = TRUE
)

plot(
  rf_roc,
  main = "ROC Curve - Random Forest",
  print.auc = TRUE
)

plot(
  logistic_roc,
  main = "ROC Curve - Logistic Regression",
  print.auc = TRUE
)

######### Random Forest Variable Importance

# Variable Importance

rf_importance <- importance(rf_model_tuned)

print(rf_importance)

# Variable Importance Plot
# ################## Random Forest Variable Importance - All Variables

# Extract variable importance
importance_data <- importance(rf_model_tuned)

importance_data <- data.frame(
  Variable = rownames(importance_data),
  MeanDecreaseAccuracy = importance_data[, "MeanDecreaseAccuracy"]
)

# Sort from highest to lowest
importance_data <- importance_data[
  order(importance_data$MeanDecreaseAccuracy, decreasing = TRUE),
]

# Save high-resolution figure
png(
  "random_forest_variable_importance_all.png",
  width = 1600,
  height = 1200,
  res = 150
)

# Increase left margin for long variable names
par(
  mar = c(5, 12, 5, 2),
  cex.axis = 0.85
)

barplot(
  importance_data$MeanDecreaseAccuracy,
  names.arg = importance_data$Variable,
  horiz = TRUE,
  las = 1,
  main = "Random Forest Variable Importance",
  xlab = "Mean Decrease Accuracy",
  cex.names = 0.75,
  border = "black"
)

dev.off()


###### Final Model Comparison

final_comparison <- data.frame(
  Model = c(
    "Decision Tree",
    "Random Forest",
    "Logistic Regression"
  ),
  Accuracy = c(
    tree_results$Accuracy,
    rf_results_cancelled$Accuracy,
    logistic_results$Accuracy
  ),
  Kappa = c(
    tree_results$Kappa,
    rf_results_cancelled$Kappa,
    logistic_results$Kappa
  ),
  Precision = c(
    tree_results$Precision,
    rf_results_cancelled$Precision,
    logistic_results$Precision
  ),
  Recall = c(
    tree_results$Recall,
    rf_results_cancelled$Recall,
    logistic_results$Recall
  ),
  Specificity = c(
    tree_results$Specificity,
    rf_results_cancelled$Specificity,
    logistic_results$Specificity
  ),
  F1_Score = c(
    tree_results$F1_Score,
    rf_results_cancelled$F1_Score,
    logistic_results$F1_Score
  ),
  Balanced_Accuracy = c(
    tree_results$Balanced_Accuracy,
    rf_results_cancelled$Balanced_Accuracy,
    logistic_results$Balanced_Accuracy
  ),
  AUC = c(
    as.numeric(tree_auc),
    as.numeric(rf_auc),
    as.numeric(logistic_auc)
  )
)

print(final_comparison)
