**🧹 Data Cleaning Documentation – Matches Table (Python \& Pandas)**

**Overview**



This script performs a full data cleaning process on the Matches dataset using Python (Pandas \& NumPy).

The main goal is to ensure correct data types, handle missing and invalid values, standardize text columns, and prepare the dataset for analysis.





1\. Importing Libraries

import pandas as pd

import numpy as np



Pandas is used for data manipulation and cleaning.

NumPy is used for numerical operations when needed.





2\. Loading the Dataset

df = pd.read\_csv(

    r"C:\\Users\\EL mahdy\\OneDrive\\Desktop\\Eng.Ali\\Projects\\Project 1\\Data\\Raw Data\\Matches.csv",

    encoding='utf-8'

)



The dataset is loaded from a local directory using UTF-8 encoding.

The data is stored in a Pandas DataFrame called df.







3\. Initial Data Inspection

print(df.head(10))

df.info()

print(df.isnull().sum())



These steps are used to:

Preview the first 10 rows of the dataset.

Check column names, data types, and memory usage.

Identify missing (null) values in each column.







4\. Converting Numeric Columns

df\["Match\_ID"] = df\["Match\_ID"].astype(int)

df\["Home\_Team\_ID"] = df\["Home\_Team\_ID"].astype(int)

df\["Away\_Team\_ID"] = df\["Away\_Team\_ID"].astype(int)



Converted identifier columns from Text to Integer.

This ensures proper numerical handling and relationships between tables.







5\. Cleaning and Converting the Date Column

df\["Date"] = pd.to\_datetime(

    df\["Date"],

    format="mixed",

    dayfirst=True,

    errors="coerce"

)



The Date column contained mixed date formats (e.g., DD/MM/YYYY).

format="mixed" allows Pandas to infer different date formats.

dayfirst=True ensures correct parsing of day-first dates.

errors="coerce" converts invalid dates to NaT instead of raising errors.







6.Handling Missing Dates

df\["Date"] = df\["Date"].fillna(df\["Date"].min())



Missing or invalid dates (NaT) were replaced with the earliest valid date in the dataset.

This approach preserves all records while maintaining a logical date value.







7.Cleaning the Referee Column

special\_chars = r"\[~!@#$%\*?\&]"



df\["Referee"] = df\["Referee"].str.replace(

    special\_chars, "", regex=True

)



Removed unnecessary special characters from referee names.

A regular expression pattern was defined to ensure consistent cleaning.







8.Standardizing the Weather Column

df\["Weather"] = (

    df\["Weather"]

    .str.upper()

    .str.title()

)



Fixed inconsistent text casing.

Ensured all weather values follow a consistent format (Capitalized Each Word).







9.Standardizing Playoff Values

Is\_Playoff = {

    0: "No",

    1: "Yes",

    False: "No",

    True: "Yes",

    "Y": "Yes",

    "N": "No"

}



df\["Is\_Playoff"] = df\["Is\_Playoff"].replace(Is\_Playoff)



The Is\_Playoff column had multiple representations for the same meaning.

All values were standardized into Yes / No categories for consistency.







10\. Final Validation

print(df.head(10))

df\[df\["Date"].isna()]



Displayed the cleaned dataset to verify transformations.

Checked for remaining missing values in the Date column.





df.to\_csv("matches\_cleaned.csv", index=False)

After completing all data cleaning steps, the cleaned Matches dataset

was exported as a CSV file for further analysis and reporting.

save the dataset to PC.





Conclusion

After applying these steps, the Matches dataset is now:

Clean and consistent

Free from invalid symbols

Correctly typed

Ready for analysis, visualization, and modeling



-----------------------------------------



**🧹 Data Cleaning Documentation – Player\_Info Table (Python \& Pandas)**

**Overview**



This script performs a comprehensive data cleaning process on the Player\_Info dataset using Python (Pandas \& NumPy).

The goal is to clean text fields, handle missing values, standardize categorical data, and prepare the dataset for reliable analysis.







1\. Importing Libraries

import pandas as pd

import numpy as np



Pandas is used for data manipulation and transformation.

NumPy is used for numerical operations.







2\. Loading the Dataset

df = pd.read\_csv(

    r"C:\\Users\\EL mahdy\\OneDrive\\Desktop\\Eng.Ali\\Projects\\Project 1\\Data\\Raw Data\\Players\_Info.csv",

    encoding='utf-8'

)



The dataset is loaded from a local directory using UTF-8 encoding.

The data is stored in a Pandas DataFrame named df.







3\. Initial Data Exploration

print(df.head(10))

df.info()

print(df.isnull().sum())



These steps were used to:

Preview sample records.

Inspect column data types and structure.

Identify missing values across all columns.







4\. Removing Unwanted Special Characters

special\_chars = r"\[~!@#$%\*?\&]"



A regular expression pattern was defined to remove unnecessary special characters consistently.

Cleaning the Name Column

df\["Name"] = df\["Name"].str.replace(

    special\_chars, "", regex=True

)



Removed invalid symbols from player names.

Ensured clean and readable text values.







5\. Handling Missing Values in Age

age\_mean = df\["Age"].mean()

df\["Age"] = df\["Age"].fillna(round(age\_mean))



Calculated the average age of all available records.

Replaced missing age values with the rounded average.

This approach preserves data volume while maintaining logical consistency.







6\. Cleaning and Standardizing Nationality

df\["Nationality"] = (

    df\["Nationality"]

    .str.split("(")

    .str\[0]

    .str.strip()

)



Some nationality values contained extra text inside parentheses.

Extracted only the valid nationality name before "(".





Removing Missing Nationality Records

df = df\[df\["Nationality"].notna()]



Rows with missing nationality values were removed to maintain data integrity.







7\. Standardizing Injury\_Status Categories

injury\_mapping = {

    "Yes": "Injured",

    "1": "Injured",

    1: "Injured",

    "True": "Injured",

    True: "Injured",

    "Unavailable": "Injured",

    "Unfit": "Injured",

    "Not Healthy": "Injured",

    "Unhealthy": "Injured",

    "Y": "Injured",

    "YES": "Injured",



    "No": "Healthy",

    "0": "Healthy",

    0: "Healthy",

    "False": "Healthy",

    False: "Healthy",

    "Available": "Healthy",

    "Fit": "Healthy",

    "Healthy To Play": "Healthy",

    "Not Injured": "Healthy",

    "N": "Healthy",

    "NO": "Healthy",



    "Maybe": "Under Review",

    "N/A": "Under Review",

    "Tbd": "Under Review",

    "Pending": "Under Review",

    "Unknown": "Under Review"

}



df.loc\[:, "Injury\_Status"] = df\["Injury\_Status"].replace(injury\_mapping)



The Injury\_Status column contained many different values representing the same meaning.

All values were standardized into three final categories:

Healthy

Injured

Under Review



.loc was used to avoid chained assignment warnings.







8\. Nationality Text Formatting

df\["Nationality"] = (

    df\["Nationality"]

    .str.upper()

    .str.title()

)



Standardized text formatting.

Ensured consistent capitalization across all nationality values.





9\. Final Validation

print(df.head(20))

print(df.isnull().sum())



Reviewed the cleaned dataset.

Verified remaining missing values after all transformations.







10\. Exporting the Cleaned Dataset

df.to\_csv(

    "player\_info\_cleaned.csv",

    index=False

)



The cleaned dataset was exported as a CSV file.

The file is ready for analysis, visualization, or integration with other tables.

save the dataset to PC.





Conclusion



After completing these steps, the Player\_Info dataset is now:

Clean and standardized

Free from unnecessary symbols

Consistent in categorical values

Ready for analytical and modeling tasks



----------------------------------------------------------------

**🧹 Data Cleaning Documentation – Teams Table (Python \& Pandas)**

**Overview**



This script performs data cleaning and standardization on the Teams dataset using Python (Pandas \& NumPy).

The main objective is to correct data types, clean text fields, handle inconsistencies, and prepare the dataset for analysis.







1\. Importing Libraries

import pandas as pd

import numpy as np



Pandas is used for data manipulation and cleaning.

NumPy is used for numerical operations.







2\. Loading the Dataset

df = pd.read\_csv(

    r"C:\\Users\\EL mahdy\\OneDrive\\Desktop\\Eng.Ali\\Projects\\Project 1\\Data\\Raw Data\\Teams.csv",

    encoding='utf-8'

)



The dataset is loaded from a local directory using UTF-8 encoding.

The data is stored in a Pandas DataFrame named df.







3\. Initial Data Inspection

print(df.head(10))

df.info()

print(df.isnull().sum())



These steps were used to:

Preview the first records of the dataset.

Inspect column names, data types, and structure.

Identify missing values in each column.







4\. Converting Team\_ID Data Type

df\["Team\_ID"] = df\["Team\_ID"].astype(int)



Converted the Team\_ID column from Text to Integer.

This ensures correct relationships with other tables and improves performance.







5\. Removing Unwanted Special Characters

special\_chars = r"\[~!@#$%\*?\&]"



A regular expression pattern was defined to remove unnecessary special characters consistently.







Cleaning Text Columns

text\_columns = \["Team\_Name", "Country", "League", "Coach\_Name"]



for col in text\_columns:

    df\[col] = df\[col].str.replace(

        special\_chars, "", regex=True

    )



Removed invalid symbols from all major text columns.

Ensured clean and readable textual data.







6\. Standardizing Country Name Format

df\["Country"] = df\["Country"].str.title()



Standardized country names using Capitalize Each Word format.

Eliminated inconsistencies caused by mixed letter casing.







7\. Final Validation

print(df.head(20))

print(df.isnull().sum())



Reviewed cleaned records.

Confirmed that missing values and formatting issues were resolved.







8\. Exporting the Cleaned Dataset

df.to\_csv(

    "teams\_cleaned.csv",

    index=False

)



Exported the cleaned Teams dataset as a CSV file.

The file is ready for integration with other datasets or further analysis.

save the dataset to PC.





Conclusion



After completing these steps, the Teams dataset is now:

Clean and standardized

Free from unnecessary special characters

Correctly typed and consistent

Ready for analysis, reporting, and visualization

