# sql-data-cleaning-layoffs
SQL data cleaning project using a layoffs dataset. focused on handling duplicates, missing/null values, and data inconsistencies.

# PROJECT OVERVIEW
This project involves cleaning a raw layoffs dataset using MySql to improve data quality and prepare it for actual exploratory data analysis. The dataset contained issues such as duplicates, missing values and inconsistent formatting

# FILES IN THIS REPOSITORY
Raw layoffs data - Original dataset
Cleaned layoffs data - Cleaned dataset
Data cleaning in Mysql - SQL queries used for cleaning

# TOOLS USED
SQL (MYSQL)

# DATA CLEANING TASKS
The following cleaning tasks were carried out:
Removed duplicate records
Handled missing or Null values
Standardized text fields (e.g company names, industries)
Formatted date column
Removed unecessary rows and columns

# KEY SQL TECHNIQUES USED
CTE (Common Table Expression)
Row_Number() for duplicate detection
Partition by also for duplicate detection
Trim(), str_to_date() for formatting
Is Null for handling null values
Alter Table for schema adjustment
Joins

# kEY LEARNING OUTCOMES
Through this project, i improved my ability to:
Work with real world messy data
Apply SQL for data cleaning and transformation
Prepare datasets for analysis and visualization

