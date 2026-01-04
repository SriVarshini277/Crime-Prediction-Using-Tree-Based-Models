#load data
crime_df <- read.table("uscrime.txt", header = TRUE)
#check data
head(crime_df)

#load packages we need
install.packages("tree")
library(tree)
install.packages("randomForest")
library(randomForest)

#a)Simple Regression Tree - CART
#build a simple tree using all variables
tree_model <- tree(Crime ~ ., data = crime_df)

#look at the tree
summary(tree_model)
plot(tree_model)
text(tree_model, pretty = 0)
title("Simple Regression Tree")

#use cross-validation to find best size
cv_tree <- cv.tree(tree_model)
plot(cv_tree$size, cv_tree$dev, type = "b",
     xlab = "Tree Size", ylab = "Cross-Validation Error")
title("Finding Best Tree Size")

#find the size with lowest error
best_size <- cv_tree$size[which.min(cv_tree$dev)]
cat("Best tree size:", best_size, "\n")

#prune to best size (if needed)
if(best_size < length(unique(tree_model$frame$var[tree_model$frame$var != "<leaf>"]))) {
  pruned_tree <- prune.tree(tree_model, best = best_size)
} else {
  pruned_tree <- tree_model
}

#look at our final tree
plot(pruned_tree)
text(pruned_tree, pretty = 0)
title("Pruned Regression Tree")

#check how good it is
tree_pred <- predict(pruned_tree, crime_df)
tree_r2 <- 1 - sum((crime_df$Crime - tree_pred)^2) / sum((crime_df$Crime - mean(crime_df$Crime))^2)
cat("Tree R-squared:", round(tree_r2, 3), "\n")

#b)Random Forest
#build random forest with default settings
set.seed(123)  
rf_model <- randomForest(Crime ~ ., data = crime_df, importance = TRUE)

#look at basic results
print(rf_model)

#check how good it is
rf_pred <- predict(rf_model, crime_df)
rf_r2 <- 1 - sum((crime_df$Crime - rf_pred)^2) / sum((crime_df$Crime - mean(crime_df$Crime))^2)
cat("Random Forest R-squared:", round(rf_r2, 3), "\n")

#what variables are most important?
varImpPlot(rf_model, main = "Variable Importance in Random Forest")

#plot predicted vs actual values
plot(crime_df$Crime, rf_pred, 
     xlab = "Actual Crime Rate", 
     ylab = "Predicted Crime Rate",
     main = "Random Forest: Predicted vs Actual",
     pch = 19, col = "blue")
abline(0, 1, col = "red", lwd = 2)  # Perfect prediction line
legend("topleft", legend = "Perfect Prediction", col = "red", lwd = 2)

#compare both models
cat("\n=== MODEL COMPARISON ===\n")
cat("Tree R-squared:", round(tree_r2, 3), "\n")
cat("Random Forest R-squared:", round(rf_r2, 3), "\n")


