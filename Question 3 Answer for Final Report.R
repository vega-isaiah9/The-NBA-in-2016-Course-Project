library(readr)
nba <- read_csv("nba2016.csv")
View(nba)

library(caret)
library(class)
library(ggplot2)

nba$PTS_G <- nba$PTS / nba$G
nba$AST_G <- nba$AST / nba$G
nba$TOV_G <- nba$TOV / nba$G
nba$ORB_G <- nba$ORB / nba$G

nba <- na.omit(nba)

nba$ScoringClass <- ifelse(
  nba$PTS_G > median(nba$PTS_G),
  "High",
  "Low"
)

nba$ScoringClass <- as.factor(nba$ScoringClass)

inTrain <- createDataPartition(y=nba$ScoringClass, p=0.8, list=FALSE)

train <- nba[inTrain, ]
test <- nba[-inTrain, ]

X_train <- train[,c("AST_G", "TOV_G", "ORB_G")]
y_train <- train$ScoringClass

X_test <- test[,c("AST_G", "TOV_G", "ORB_G")]
y_test <- test$ScoringClass

nba_prediction <- knn(train = X_train, test = X_test, cl = y_train, k=3)

confusion_matrix <- table(Predicted = nba_prediction, Actual = y_test)
print(confusion_matrix)

accuracy <- sum(diag(confusion_matrix)) / sum(confusion_matrix)
cat("Accuracy:", accuracy*100, "%/n")

confusion_data <- as.data.frame(confusion_matrix)

ggplot(confusion_data, aes(x = Actual, y = Predicted, fill = Freq)) +
  geom_tile() +
  geom_text(aes(label = Freq), size = 6) +
  scale_fill_gradient(low = "white", high = "blue") +
  labs(
    title = "KNN Confusion Matrix",
    x = "Actual Scoring Class",
    y = "Predicted Scoring Class",
    fill = "Count"
  ) +
  theme_minimal()

median(nba$PTS_G)
