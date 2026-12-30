# the-dopamine-factory
# the-dopamine-economy

**How To Use**

Open the `src.R` file in RStudio and run the script. Upon being prompted to select the dataset, select the required CSV file containing social media usage and addiction data. The program will then analyse the data and generate the expected regression results and graphs.

**INTRODUCTION**

Social media has become an essential part of our daily lives and influences how people communicate, interact and spend their time.

In recent years, the excessive use of social media has become a growing concern, especially among teenagers and young adults. Increased screen time and social media usage can affect sleep patterns, mental health and personal relationships.

Despite the growing use of social media, understanding its impact on individuals through data is important.

This Data Science project, titled **The Dopamine Economy**, helps analyse the relationship between daily social media usage, sleep hours, mental health and social media addiction through statistical analysis and data visualisation.

**ABOUT THE PROJECT**

*Project Overview* :

This project focuses on analysing the relationship between social media usage and addiction scores among individuals. It uses a multiple linear regression model to understand how factors like daily usage hours, sleep hours, mental health scores and conflicts over social media are related to addiction scores.

*Project Significance* :

This project helps in understanding the possible relationship between excessive social media usage and addiction levels.

It also demonstrates how statistical methods and data science can be used to study real-world social issues and represent complex information through graphs and numerical results.

**OBJECTIVES OF THE PROJECT**

1. To analyse daily social media usage: Study the number of hours individuals spend on social media.
2. To understand social media addiction: Analyse addiction scores among individuals.
3. To study the influence of different factors: Understand the relationship between usage hours, sleep, mental health and social media conflicts.
4. To apply Multiple Linear Regression: Develop a regression model to predict addiction scores.
5. To create visual representations using RStudio: Compare actual and predicted addiction scores through graphs.
6. To evaluate the regression model: Calculate R-squared, Adjusted R-squared, Mean Squared Error and Root Mean Squared Error.

**TOOLS AND TECHNOLOGIES USED**

1. R Programming Language
2. RStudio
3. CSV Dataset
4. R Libraries:

● ggplot2 – For creating graphs and visual representations of the data.

● gridExtra – For arranging multiple graphs together in a single output.

● stats – For building the multiple linear regression model and calculating predictions.

**SYSTEM REQUIREMENTS**

1. Hardware Requirements:

● A computer or laptop.

● Minimum 4 GB RAM.

● At least 2 GB free storage space.

● Stable internet connection for downloading required packages.

2. Software Requirements:

● R Programming Language (latest stable version).

● RStudio (latest version).

● Required R libraries:

● ggplot2

● gridExtra

● Web browser for accessing the dataset and documentation.

3. Operating System: Windows 10/11.

**PROBLEM STATEMENT**

1. How does daily social media usage influence addiction scores, and how are factors such as sleep hours, mental health and conflicts over social media related to social media addiction?

Social media has become a major part of modern society. However, excessive usage can become a concern when it starts affecting an individual's daily routine, sleep and mental well-being.

Understanding the relationship between these factors is important to identify patterns and analyse the possible influence of social media on individuals.

This project uses Multiple Linear Regression to study these relationships and predict social media addiction scores based on the available dataset.

*THE FOUR W'S* :

● Who: Social media users, especially teenagers and young adults, along with researchers interested in studying digital behaviour.

● What: The relationship between social media usage, sleep, mental health, conflicts and addiction scores.

● Where: Among individuals represented in the selected dataset.

● Why: To understand social media usage patterns and analyse the factors associated with addiction through data science.

**PROJECT DESIGN & DESCRIPTION**

*Structure of the project:*

1. Data Collection:

Dataset containing information about social media usage, sleep hours, mental health scores, social media conflicts and addiction scores.

Data stored in CSV format.

2. Data Processing:

Imported the dataset into RStudio using the file selection function.

Removed duplicate records and missing values.

Renamed selected columns for easier analysis.

Explored the dataset using functions like `head()`, `dim()`, `names()` and `summary()`.

3. Regression Analysis:

Developed a Multiple Linear Regression model using the `lm()` function.

Addiction Score was taken as the dependent variable.

Usage Hours, Sleep Hours, Mental Health Score and Conflicts Over Social Media were taken as independent variables.

Calculated predicted addiction scores using the regression model.

4. Model Evaluation:

Calculated R-squared and Adjusted R-squared to understand the model's explanatory power.

Calculated Mean Squared Error (MSE) and Root Mean Squared Error (RMSE) to measure prediction errors.

Created a confusion matrix by categorising actual and predicted addiction scores into High and Lower categories using a threshold of 7.

5. Data Visualisation:

Created a scatter plot showing the relationship between daily social media usage and addiction scores.

Added a linear trend line to understand the general relationship between the variables.

Created an Actual vs Predicted Addiction Scores graph to compare the model's predictions with the actual values.

Combined both graphs using gridExtra.

6. Output:

Regression summary displayed in RStudio.

Visual graphs displayed together under the title **THE DOPAMINE ECONOMY**.

Model evaluation results displayed in the RStudio console.

Regression results saved in a text file named `Regression_Results.txt`.

**DATA RETRIEVAL**

Source: Kaggle