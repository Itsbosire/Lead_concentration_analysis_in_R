# setting working directory
setwd("~/Desktop/R_analysis/Projects/Omnigenics/mini_project/data/")

# Loading lead dataset
lead_data <- load("~/Desktop/R_analysis/Projects/Omnigenics/mini_project/data/lead1.RData")

# Packages installation
# Install multiple packages in one go
install.packages("skimr", "ggplot2", "tidyr", "dplyr", "car")
# Loading libraries
library(ggplot2)
library(skimr)
library(tidyverse)
library(dplyr)
library(tidyr)
library(car)
# 0 Data Reading
# Previewing data
head(lead) # displays the first 6 observations
View(lead)
str(lead) # structure of the dataset

# Glimpse of the data
glimpse(lead)

# Skimming through the data
skimr::skim(lead)

# summary stats
summary(lead)

# 1. Descriptive statistics

summary(lead, c["Area", "Age", "Sex", "Iqf", "Lead_type", "Ld72", "Ld73", "Totyrs", "MAXFWT", "Exposed"])
# summary lead() calculates summary statistics of each of the variable

# Categorical variable
# Calculating frequency table for categorical value
# Lets mutate the 1 and 2 into male and female
lead <- lead %>% 
  mutate(Sex = case_when(
    Sex == 1  ~ "Male",
    Sex == 2 ~ "Female",
    TRUE ~ NA_character_
  ))
table(lead$Sex) # Displays totality of the sex variable

# Calculating Correlation coefficients
# Insights into linear relationship between variables
# Replacing NA values in MAXFWT with 0
lead$MAXFWT[is.na(lead$MAXFWT)] <- 0

cor(lead$MAXFWT, lead$Ld72)
cor(lead$MAXFWT, lead$Ld73)

# 2 Graphics
# Generating a bar chart for the categorical variable gender sex parameter
# Two approaches
barplot(table(lead$Sex))

ggplot(data = lead, mapping = aes(x = Sex)) + # Using ggplot
  geom_bar(fill = "blue")

# Generate a bar graph chart with mean MAXFT in males and females
# Mean MAXFT by gender
lead %>%
  group_by(Sex) %>%
  summarise(mean_maxfwt = mean(MAXFWT, na.rm=TRUE)) %>%
  ggplot(aes(x=Sex, y=mean_maxfwt, fill=Sex)) +
  geom_col()

# Generate a histogram of age and MAXFT
ggplot(data = lead, mapping = aes(x = Age)) +
  geom_histogram(binwidth = 1, fill = "darkgreen")

# Histogram for MAXFT
ggplot(data = lead, mapping = aes(x = MAXFWT)) +
  geom_histogram(binwidth = 5, fill = "darkred")

# Scatterplot plus regression lines
# Make a scatterplot of 2 continuous variables Ld72 and MAXWT, and add the regression lines for each gender
ggplot(data = lead, mapping = aes(x =Ld72, y = MAXFWT, color = Sex)) +
  geom_point() +
  geom_smooth(method = "lm", se=FALSE)


# Make a boxplot of age  and a separate boxplots per Ld72 and per Ld73 (as.factors)
ggplot(lead, aes(x=factor(1), y=Age)) + geom_boxplot()

ggplot(lead, aes(x=factor(Ld72), y=MAXFWT)) + geom_boxplot()

ggplot(lead, aes(x=factor(Ld73), y=MAXFWT)) + geom_boxplot()

# 3 Outlier Detection
boxplot(lead$MAXFWT, main="MAXFWT outliers")
boxplot(lead$Age, main="Age outliers")
which(lead$MAXFWT > quantile(lead$MAXFWT, 0.75) + 1.5*IQR(lead$MAXFWT))

# 4.0
# Normality and Homoscedacity
# Normality
#assumption that a dataset or the errors in a model are normally distributed
shapiro.test(lead$MAXFWT)   # test
qqnorm(lead$MAXFWT); qqline(lead$MAXFWT)  

#Homoscedasticity means that the variance of the error terms (residuals) in a regression model is constant across all levels of the independent variables
bartlett.test(MAXFWT ~ Sex, data=lead)   # if normal
leveneTest(MAXFWT ~ Sex, data=lead)      # robust test

ggplot(lead, aes(x = Sex, y = MAXFWT, fill = Sex)) +
  geom_boxplot(alpha = 0.6) +
  labs(title = "Checking Homoscedasticity",
       y = "Finger-Wrist Tapping (MAXFWT)") +
  theme_minimal()

 # 5 Statistical Inference
# Confidence intervals per gender
t.test(MAXFWT ~ Sex, data=lead, conf.level=0.90)
t.test(MAXFWT ~ Sex, data=lead, conf.level=0.95)
t.test(MAXFWT ~ Sex, data=lead, conf.level=0.99)

#The Welch t-test shows no significant difference between sexes for MAXFWT. The mean for females is higher, but the confidence intervals all cross 0. As the confidence level increases, the interval widens, reflecting greater certainty at the cost of precision.

# 6 Hypothesis Testing
# We hypothesis that MAXWT is different between male vs female. Assuming normality and homoscedasticity, can you test this hypothesis using statistical hypothesis framework

# Male vs female
t.test(MAXFWT ~ Sex, data=lead, var.equal=TRUE)

# MAXFWT lower in Ld72 > 40 vs <= 40
lead$Group72 <- ifelse(lead$Ld72 > 40, "High", "Low")
t.test(MAXFWT ~ Group72, data=lead, var.equal=FALSE)

# 2-way comparison: gender × leadtype
anova_model <- aov(MAXFWT ~ Sex * Group72, data=lead)
summary(anova_model)
TukeyHSD(anova_model)

# 7 Linear Model
new_data <- data.frame(
  Ld73 = 100,
  Age = mean(lead$Age, na.rm = TRUE),
  Sex = factor("Male", levels = levels(lead$Sex))
)

predict(lm_model, newdata = new_data, interval = "confidence")


names(lead)

# Basic model with lead concentration only
model1 <- lm(MAXFWT ~ Ld73, data = lead)

# Summary of the model
summary(model1)
predict(model1, newdata = data.frame(Ld73 = 100), interval = "confidence")


# Model including Sex
model2 <- lm(MAXFWT ~ Ld73 + Sex, data = lead)

# Summary of results
summary(model2)

# 95% CI for all coefficients
confint(model2, level = 0.95)

# Model with interaction
model3 <- lm(MAXFWT ~ Ld73 * Sex, data = lead)

summary(model3)

library(ggplot2)

# Scatter plot with regression lines by Sex
ggplot(lead, aes(x = Ld73, y = MAXFWT, color = Sex)) +
  geom_point(alpha = 0.6) +                               # data points
  geom_smooth(method = "lm", se = TRUE, formula = y ~ x) + # regression line
  labs(
    title = "Effect of Lead (Ld73) on MAXFWT by Sex",
    x = "Lead in 1973 (Ld73)",
    y = "MAXFWT",
    color = "Sex"
  ) +
  theme_minimal()

