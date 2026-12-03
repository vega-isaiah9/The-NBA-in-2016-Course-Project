# The-NBA-in-2016-Course-Project
This is a statistical analysis on NBA player performance in the NBA 2016 Season.

My dataset is nba2016.csv. It contains every NBA player's statistics in a total form for the 2016 season. It contains numerical data columns like points, personal fouls, field goal attempts, and more. It also has categorical data columns like team, position, and name.

There were three questions I wanted to solve:
1)  What is the best age for NBA player performance?
2) Can you predict an NBA player's position based on certain statistics?
3) Can you predict whether an NBA player is a high or low scorer based on assists, turnovers, and offensive rebounds?

The Wk12 - Course Assignment Jupyter file is a quick intro on the two methods I used to answer some of these questions, Support Vector Machine (SVM) and Principle Component Analysis (PCA). After defining those two methods, I answered questions one and two using those methods.
  When using PCA, I took points, assists, offensive rebounds, defensive rebounds, blocks, and steals, and imported them. I created 6 principle components, and used the first component to create a performance grade for each player in my data set. These scores are not out of 100 or any set maximum. To see the best age for performance, I grouped every player by age and then used the median performance score for each age group and put it in 2 different tables. One of the tables ranked the performance scores for every age group, and the other showed only age groups with 10 or more players.
  When using SVM, I took points, assists, rebounds, blocks, and steals, and input them into my model. I set the train test split to 80/20 for the model to have 80% of the data to learn from before predicting. It then created its own predictions after and I used an accuracy score, a table with 4 statistics: precision, recall, f1-score, and support, and then a confusion matrix display to show the results.

  The Question 3 Answer for Final Report R file is how I answered my third question. I used a KNN classification model to solve this question. I put assists, offensive rebounds, turnovers, and points into a per-game category. Using the points per-game category, I created a scoring class. I used the median of 6.5 points per game as a deciding factor of whether a player was a high or low scorer. I then set my three inputs - assists, turnovers, and offensive rebounds - into the model and used the 80/20 train test split to give my model enough data to train from. I set my K Nearest Neighbors to 3 and let the model train and then predict. I coded an accuracy score as well as a confusion matrix display to see where my model had success versus where it had trouble.

  
The Final Project Report is my Final Report that explains my entire semester using this dataset in this course project. It follows a questions, methodology, results, conclusion format and has my references on a works cited page at the end.
