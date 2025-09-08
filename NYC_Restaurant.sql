CREATE DATABASE NewYorkRestaurantInspectionDB;
USE NewYorkRestaurantInspectionDB;

CREATE TABLE Action (
    Action_Type_ID INT PRIMARY KEY,
    Action TEXT
);

CREATE TABLE BORO (
    BORO_ID INT PRIMARY KEY,
    BORO TEXT
);

CREATE TABLE Critical_Flag (
    Critical_Flag_ID INT PRIMARY KEY,
    Critical_Flag TEXT
);

CREATE TABLE Cuisine_Type (
    Cuisine_ID INT PRIMARY KEY,
    Csuisine_Description TEXT
);

CREATE TABLE Date (
    Date_ID INT PRIMARY KEY,
    Actual_Date date
);

CREATE TABLE Inspection_Type (
    Inspection_Type_ID INT PRIMARY KEY,
    Inspection_Type TEXT
);

CREATE TABLE Violation (
    Violation_Code VARCHAR(255) PRIMARY KEY,
    Violation_Description TEXT
);


CREATE TABLE Address (
    Address_ID INT PRIMARY KEY,
    Building TEXT,
    Street TEXT,
    Zipcode INT,
    Latitude float,
    Longitude float,
    BORO_ID INT,
    Community_Board INT,
    Council_District INT,
    Census_Tract INT,
    BIN int,
    BBL_ID Bigint,
    NTA text,
    FOREIGN KEY (BORO_ID) REFERENCES BORO(BORO_ID)
);

CREATE TABLE Restaurants (
    CAMIS INT PRIMARY KEY,
    DBA Text,
    PHONE TEXT,
    CUISINE_ID INT,
    ADDRESS_ID INT,
    FOREIGN KEY (CUISINE_ID) REFERENCES Cuisine_Type(CUISINE_ID),
    FOREIGN KEY (ADDRESS_ID) REFERENCES Address(ADDRESS_ID)
);

Create Table Inspection_Record(
Inspection_Record_ID INT PRimary Key,
CAMIS INT,
Inspection_Type_ID INT,
Action_Type_ID INT, 
Critical_Flag_ID INT,
Violation_Code VARCHAR(255),
Inspection_Date_ID INT,
Grade text,
Foreign Key (Inspection_Type_ID) References Inspection_Type(Inspection_Type_ID),
Foreign Key (Action_Type_ID) References Action(Action_Type_ID),
Foreign Key (Critical_Flag_ID) References Critical_Flag(Critical_Flag_ID),
Foreign Key (Violation_Code) References Violation(Violation_Code),
Foreign Key (Inspection_Date_ID) References Date(Date_ID)
)

