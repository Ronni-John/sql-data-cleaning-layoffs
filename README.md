# sql-data-cleaning-layoffs
SQL data cleaning project using a layoffs dataset. focused on handling duplicates, missing/null values, and data inconsistencies.

# PROJECT OVERVIEW
This project involves cleaning a raw layoffs dataset using MySql to improve data quality and prepare it for actual exploratory data analysis. The dataset contained issues such as duplicates, missing values and inconsistent formatting

# FILES IN THIS REPOSITORY
1.Raw layoffs data - Original dataset
2.Cleaned layoffs data - Cleaned dataset
3.Data cleaning in Mysql - SQL queries used for cleaning

# TOOLS USED
SQL (MYSQL)

# DATA CLEANING TASKS
The following cleaning tasks were carried out:
1.Removed duplicate records
2.Handled missing or Null values
3.Standardized text fields (e.g company names, industries)
4.Formatted date column
5.Removed unecessary rows and columns

# KEY SQL TECHNIQUES USED
1.CTE (Common Table Expression)
2.Row_Number() for duplicate detection
3.Partition by also for duplicate detection
4.Trim(), str_to_date() for formatting
5.Is Null for handling null values
6.Alter Table for schema adjustment
7.Joins

# kEY LEARNING OUTCOMES
Through this project, i improved my ability to:
1.Work with real world messy data
2.Apply SQL for data cleaning and transformation
3.Prepare datasets for analysis and visualization

