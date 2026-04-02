# Online Bookstore Analysis (SQL Project)

## Overview

This project focuses on analyzing an online bookstore dataset using SQL. The goal is to analyze customer behavior, sales trends, and product performance by working with structured relational data.

## Dataset

The project is based on three tables:

* Books: Contains information about books such as title, author, genre, price, and stock
* Customers: Stores customer details including city and country
* Orders: Contains transaction data such as order date, quantity, and total amount

## Approach

* Designed relational tables with proper primary and foreign key relationships
* Used SQL queries to analyze data and solve business-related problems
* Focused on extracting meaningful insights rather than simple data retrieval

## Analysis Performed

* Calculated total revenue generated from orders
* Identified customers with high spending and repeat purchases
* Found most frequently ordered books
* Analyzed genre-wise and author-wise sales performance
* Evaluated stock remaining after fulfilling orders

## Business Insights

* A small group of customers contributes a large portion of total revenue
* Some books are ordered frequently, indicating high demand
* Sales performance varies across different genres
* Certain books may require restocking due to high demand

## Tech Stack

* SQL (MySQL)
* Relational Database Design

## Project Structure

data/        - Contains dataset files
sql/         - Contains schema and analysis queries
insights/    - Contains derived business insights

## How to Use

1. Create the database using schema.sql
2. Load data into tables
3. Run queries.sql to perform analysis

## Conclusion

This project demonstrates how SQL can be used to analyze structured data and generate useful business insights.
