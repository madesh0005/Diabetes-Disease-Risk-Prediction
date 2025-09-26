🩺 Diabetes Risk Prediction Shiny App

## Author

MADESHWARAN M

## Project Overview

This Shiny web application predicts the risk of diabetes based on patient health metrics. The app uses the Pima Indians Diabetes dataset from the mlbench package and employs Random Forest models to estimate diabetes risk separately for male and female patients.

Users can input personal health data such as age, BMI, glucose levels, and insulin levels, and receive a real-time prediction along with the probability of having diabetes.

## Features

Predicts diabetes risk for both male and female patients.

For females, includes number of pregnancies as an input parameter.

Displays probabilities for both diabetes and non-diabetes.

Provides health tips to reduce diabetes risk.

Clean and responsive Shiny UI using the shinythemes package.

## Dataset

Dataset Used: PimaIndiansDiabetes2 from mlbench R package

Number of Records: 768

## Columns Used:

pregnant (Number of times pregnant, female only)

glucose (Plasma glucose concentration)

pressure (Diastolic blood pressure)

triceps (Triceps skin fold thickness)

insulin (2-Hour serum insulin)

mass (BMI)

pedigree (Diabetes pedigree function)

age (Patient age)

diabetes (Outcome: "pos" or "neg")

Technology Stack

Language: R

Libraries:

shiny for interactive web app

shinythemes for UI styling

mlbench for the dataset

randomForest for model building

## How It Works

User selects their gender (Male/Female).

User inputs health parameters:

Pregnancies (only for females)

Glucose, Blood Pressure, Triceps, Insulin, BMI, Pedigree, Age

The app predicts diabetes risk using a Random Forest model trained on the dataset.

## Displays:

Prediction result ("pos" = Diabetes, "neg" = No Diabetes)

Probability percentages

Health tips
