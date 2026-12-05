/*
===========================================================================================
DDL Script: Create Bronze Tables
===========================================================================================
Script Purpose:
      This script creates tables in the 'bronze' schema, dropping existing tables if they 
      already exist.
  Rn this script to re-define the DDL structure of 'bronze' Tables
===========================================================================================
*/

IF OBJECT_ID ('bronze.crm_cust_info', 'U') IS NOT NULL 
 DROP TABLE bronze.crm_cust_info;
GO

CREATE TABLE bronze.crm_cust_info(
cst_id   INT,
cst_key  NVARCHAR(50),
cst_firstname  NVARCHAR(50),
cst_lastname  NVARCHAR(50),
cst_marital_status  NVARCHAR(50),
cst_gndr  NVARCHAR(50),
cst_create_date  DATE
);


IF OBJECT_ID ('bronze.erp_loc_a101', 'U') IS NOT NULL 
 DROP TABLE bronze.erp_loc_a101;
GO

CREATE TABLE bronze.erp_loc_a101(
cid NVARCHAR(50),
cntry NVARCHAR(50)
);
GO
IF OBJECT_ID ('bronze.erp_cust_az12', 'U') IS NOT NULL 
 DROP TABLE bronze.erp_cust_az12;
GO


IF OBJECT_ID ('bronze.erp_cust_az12', 'U') IS NOT NULL 
 DROP TABLE bronze.erp_cust_az12;
GO

CREATE TABLE bronze.erp_cust_az12(
cid NVARCHAR(50),
bdate DATE, 
gen NVARCHAR(50)
);
GO

IF OBJECT_ID ('bronze.erp_px_cat_g1v2', 'U') IS NOT NULL 
 DROP TABLE bronze.erp_px_cat_g1v2;
GO

CREATE TABLE bronze.erp_px_cat_g1v2(
cid NVARCHAR(50),
cat NVARCHAR(50),
subcat NVARCHAR(50),
maintainance NVARCHAR(50)
);
GO
