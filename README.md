# Student Performance Project in R

This project analyzes the **performance of students in mathematics** using R.  
It includes data preparation, descriptive statistics, and visualizations to explore student scores, Pass/Fail outcomes, and other factors.

---

## 📂 Files in this repository

- **Math-Students.csv**: Dataset containing student information and grades.  
- **Student_Performance.R**: Complete R script for data analysis and visualizations.  
- **README.md**: Project description.

---

## 🔹 Analysis Overview

1. **Data Preparation**  
   - Convert grades to numeric.  
   - Create a **Pass/Fail** column based on final score (`G3 >= 10` = Pass).  
   - Convert categorical variables (`sex`, `pass`) to factors.

2. **Descriptive Statistics**  
   - Overall summary of final grades (`G3`).  
   - Gender-wise mean, standard deviation, and counts.  
   - Pass/Fail counts by gender.

3. **Visualizations**  
   - Histogram of final scores (G3).  
   - Barplot of Pass/Fail by gender.  
   - Boxplot of final scores by gender.  
   - Boxplot of final scores by study time.

---

## 🔹 How to Run

1. Download the repository or clone it using Git:

```bash
git clone https://github.com/si-lla/Student-Performance-R.git
