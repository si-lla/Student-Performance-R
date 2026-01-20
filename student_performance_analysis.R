# ===============================================
# Student Performance Project
# ===============================================

# 1️⃣ Set working directory (change to your folder)
setwd("C:/Users/user/OneDrive/Desktop/Student_Statistics_Project")

# 2️⃣ Load the dataset
student <- read.csv("Math-Students.csv", header = TRUE, sep = ",", stringsAsFactors = FALSE)

# 3️⃣ Check data structure
str(student)
head(student$G3, 20)

# 4️⃣ Data Preparation

# Ensure G3 is numeric
student$G3 <- as.numeric(student$G3)

# Create Pass/Fail column
student$pass <- ifelse(student$G3 >= 10, "Pass", "Fail")
student$pass <- factor(student$pass)

# Verify Pass/Fail counts
table(student$pass)

# Convert sex to factor
student$sex <- factor(student$sex)

# 5️⃣ Descriptive Statistics

# Overall statistics
summary(student$G3)

# Gender-wise performance
library(dplyr)
student %>%
  group_by(sex) %>%
  summarise(
    Mean_Score = mean(G3),
    SD_Score = sd(G3),
    Count = n()
  )

# Pass/Fail counts by gender
student %>%
  group_by(sex, pass) %>%
  summarise(Count = n())

# 6️⃣ Visualizations

# Install ggplot2 if not already installed
# install.packages("ggplot2")   # Uncomment if needed

library(ggplot2)

# Histogram of final scores
ggplot(student, aes(x = G3)) +
  geom_histogram(binwidth = 2, fill = "skyblue", color = "black") +
  labs(title = "Distribution of Final Scores (G3)",
       x = "Final Score (G3)",
       y = "Number of Students") +
  theme_minimal()

# Pass/Fail barplot by gender
ggplot(student, aes(x = sex, fill = pass)) +
  geom_bar(position = "dodge") +
  labs(title = "Pass/Fail Counts by Gender",
       x = "Gender",
       y = "Number of Students",
       fill = "Pass/Fail") +
  theme_minimal()

# Boxplot of final scores by gender
ggplot(student, aes(x = sex, y = G3, fill = sex)) +
  geom_boxplot() +
  labs(title = "Boxplot of Final Scores by Gender",
       x = "Gender",
       y = "Final Score (G3)") +
  theme_minimal() +
  scale_fill_manual(values = c("pink", "lightblue"))

# Boxplot of final scores by studytime
ggplot(student, aes(x = as.factor(studytime), y = G3, fill = as.factor(studytime))) +
  geom_boxplot() +
  labs(title = "Final Scores by Study Time",
       x = "Weekly Study Time (1= <2h, 2=2-5h, 3=5-10h, 4= >10h)",
       y = "Final Score (G3)",
       fill = "Study Time") +
  theme_minimal() +
  scale_fill_brewer(palette = "Pastel1")






