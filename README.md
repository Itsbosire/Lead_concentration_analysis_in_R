# 🧪 R Graduate Project – Lead Concentration Analysis

This project explores **lead concentration exposure and health effects** using statistical analysis, visualization, and hypothesis testing in **R**.  
The dataset (`lead1.RData`) includes demographic, exposure, and outcome variables.  
The workflow covers descriptive statistics, visualization, outlier detection, normality/homoscedasticity checks, hypothesis testing, and linear modeling.  

---

## 📂 Project Structure

```
mini_project/
├── data/
│   └── lead1.RData          # Lead dataset
├── visuals/
│   ├── Project_Markdown.Rmd # R Markdown workflow
│   └── Project_Markdown.pdf # Rendered report
├── README.md                # Project documentation
```

---

## ⚙️ Setup and Running

### 1. Clone the project
```bash
git https://github.com/Itsbosire/Lead_concentration_analysis_in_R.git
cd /mini_project
```

### 2. Open R or RStudio  
Set working directory:
```r
setwd("~/Desktop/R_analysis/Projects/Omnigenics/mini_project")
```

### 3. Install required R packages
```r
install.packages(c("ggplot2", "skimr", "tidyverse", "dplyr", "tidyr", "car"))
```

### 4. Run the analysis  
Open **`Project_Markdown.Rmd`** and **knit** to PDF/HTML/Word, or run chunks step by step.  

```r
rmarkdown::render("visuals/Project_Markdown.Rmd", output_format = "pdf_document")
```

---

## 📊 Analysis Workflow

1. **Data Reading & Cleaning**  
   - Load dataset (`lead1.RData`)  
   - Inspect structure, summary statistics, and missing values  

2. **Descriptive Statistics**  
   - Mean, median, quartiles, min/max per variable  
   - Frequency tables for categorical variables  
   - Correlation between `MAXFWT` & lead exposure variables  

3. **Data Visualization**  
   - Bar plots (gender distribution, mean MAXFWT by sex)  
   - Histograms (Age, MAXFWT)  
   - Scatterplots with regression lines (`Ld72` vs `MAXFWT`)  
   - Boxplots (Age, Ld72, Ld73)  

4. **Outlier Detection**  
   - Boxplots for `MAXFWT` and `Age`  
   - IQR-based detection of extreme values  

5. **Statistical Assumptions**  
   - Shapiro-Wilk test & QQ plots (normality)  
   - Bartlett’s and Levene’s test (homoscedasticity)  

6. **Statistical Inference**  
   - Confidence intervals (90%, 95%, 99%) for `MAXFWT` by sex  
   - Interpretation of interval widths  

7. **Hypothesis Testing**  
   - Sex differences in `MAXFWT` (t-test)  
   - `Ld72` exposure > 40 vs ≤ 40 (t-test with unequal variances)  
   - Two-way ANOVA: `Sex × LeadType` effects on `MAXFWT`  

8. **Linear Modeling**  
   - Regression of `MAXFWT` on `Ld73` and `Sex`  
   - Interaction models (`Ld73 * Sex`)  
   - Predictions at exposure level (e.g., `Ld73 = 100`)  

---

## 📈 Outputs

- **Descriptive summaries** of dataset variables  
- **Plots**: bar charts, histograms, scatterplots, boxplots  
- **Outlier identification**  
- **Tests of normality & variance assumptions**  
- **Hypothesis test results** (t-tests, ANOVA, Tukey HSD)  
- **Linear regression models** with coefficients, CIs, and predictions  

---

