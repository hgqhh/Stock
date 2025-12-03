CREATE DATABASE KLTN;

--- CREATE TABLE --- 
-- Create Table company
CREATE TABLE company (
    ticker NVARCHAR(10) ,
    comGroupCode NVARCHAR(20),
    organName NVARCHAR(100),
    organShortName NVARCHAR(100),
    organTypeCode NVARCHAR(10),
    comTypeCode NVARCHAR(10),
    icbName NVARCHAR(100),
    icbNamePath nvarchar(100),
    sector NVARCHAR(50),
    industry NVARCHAR(50),
    `group` NVARCHAR(50),
    subgroup NVARCHAR(50),
    icbCode NVARCHAR(10)
);

-- Create Table balance_sheet
CREATE TABLE balance_sheet (
    ticker VARCHAR(10),
    shortAsset DECIMAL(20, 2),
    cash DECIMAL(20, 2),
    shortInvest DECIMAL(20, 2),
    shortReceivable DECIMAL(20, 2),
    inventory DECIMAL(20, 2),
    longAsset DECIMAL(20, 2),
    fixedAsset DECIMAL(20, 2),
    asset DECIMAL(20, 2),
    debt DECIMAL(20, 2),
    shortDebt DECIMAL(20, 2),
    longDebt DECIMAL(20, 2),
    equity DECIMAL(20, 2),
    capital DECIMAL(20, 2),
    centralBankDeposit DECIMAL(20, 2),
    otherBankDeposit DECIMAL(20, 2),
    otherBankLoan DECIMAL(20, 2),
    stockInvest DECIMAL(20, 2),
    customerLoan DECIMAL(20, 2),
    badLoan DECIMAL(20, 2),
    provision DECIMAL(20, 2),
    netCustomerLoan DECIMAL(20, 2),
    otherAsset DECIMAL(20, 2),
    otherBankCredit DECIMAL(20, 2),
    oweOtherBank DECIMAL(20, 2),
    oweCentralBank DECIMAL(20, 2),
    valuablePaper DECIMAL(20, 2),
    payableInterest DECIMAL(20, 2),
    receivableInterest DECIMAL(20, 2),
    deposit DECIMAL(20, 2),
    otherDebt DECIMAL(20, 2),
    fund DECIMAL(20, 2),
    unDistributedIncome DECIMAL(20, 2),
    minorShareHolderProfit DECIMAL(20, 2),
    payable DECIMAL(20, 2),
    year INT,
    quarter INT
);

-- Create Table cash_flow
CREATE TABLE cash_flow (
    ticker VARCHAR(10),
    investCost DECIMAL(20, 2),
    fromInvest DECIMAL(20, 2),
    fromFinancial DECIMAL(20, 2),
    fromSale DECIMAL(20, 2),
    freeCashFlow DECIMAL(20, 2),
    year INT
);

-- Create Table Income
CREATE TABLE income (
    ticker VARCHAR(10),
    revenue DECIMAL(20, 2),
    yearRevenueGrowth DECIMAL(5, 2),
    quarterRevenueGrowth DECIMAL(5, 2),
    costOfGoodSold DECIMAL(20, 2),
    grossProfit DECIMAL(20, 2),
    operationExpense DECIMAL(20, 2),
    operationProfit DECIMAL(20, 2),
    yearOperationProfitGrowth DECIMAL(5, 2),
    quarterOperationProfitGrowth DECIMAL(5, 2),
    interestExpense DECIMAL(20, 2),
    preTaxProfit DECIMAL(20, 2),
    postTaxProfit DECIMAL(20, 2),
    shareHolderIncome DECIMAL(20, 2),
    yearShareHolderIncomeGrowth DECIMAL(5, 2),
    quarterShareHolderIncomeGrowth DECIMAL(5, 2),
    investProfit DECIMAL(20, 2),
    serviceProfit DECIMAL(20, 2),
    otherProfit DECIMAL(20, 2),
    provisionExpense DECIMAL(20, 2),
    operationIncome DECIMAL(20, 2),
    ebitda DECIMAL(20, 2),
    year INT
);

-- Create table price_stock
drop table price_stock;
CREATE TABLE price_stock (
    time DATETIME,
    open DECIMAL(20, 2),
    high DECIMAL(20, 2),
    low DECIMAL(20, 2),
    close DECIMAL(20, 2),
    volume BIGINT,
    year int(
);
INSERT INTO price_stock (time, open, high, low, close, volume, ticker)
VALUES ('2012-03-20', 2800, 2850, 2800, 2800, 28300, 'CKV');

-- Create Table Ratio
CREATE TABLE ratio (
    `range` VARCHAR(20),
    ticker VARCHAR(10),
    quarter nvarchar(10),
    year INT,
    priceToEarning DECIMAL(10, 2),
    priceToBook DECIMAL(10, 2),
    valueBeforeEbitda DECIMAL(20, 2),
    roe DECIMAL(5, 2),
    roa DECIMAL(5, 2),
    daysReceivable INT,
    daysInventory INT,
    daysPayable INT,
    ebitOnInterest DECIMAL(10, 2),
    earningPerShare DECIMAL(20, 2),
    bookValuePerShare DECIMAL(20, 2),
    equityOnTotalAsset DECIMAL(5, 2),
    equityOnLiability DECIMAL(5, 2),
    currentPayment DECIMAL(5, 2),
    quickPayment DECIMAL(5, 2),
    epsChange DECIMAL(5, 2),
    ebitdaOnStock DECIMAL(10, 2),
    grossProfitMargin DECIMAL(5, 2),
    operatingProfitMargin DECIMAL(5, 2),
    postTaxMargin DECIMAL(5, 2),
    debtOnEquity DECIMAL(5, 2),
    debtOnAsset DECIMAL(5, 2),
    debtOnEbitda DECIMAL(10, 2),
    shortOnLongDebt DECIMAL(10, 2),
    assetOnEquity DECIMAL(10, 2),
    capitalBalance DECIMAL(20, 2),
    cashOnEquity DECIMAL(5, 2),
    cashOnCapitalize DECIMAL(5, 2),
    cashCirculation DECIMAL(20, 2),
    revenueOnWorkCapital DECIMAL(10, 2),
    capexOnFixedAsset DECIMAL(10, 2),
    revenueOnAsset DECIMAL(10, 2),
    postTaxOnPreTax DECIMAL(5, 2),
    ebitOnRevenue DECIMAL(5, 2),
    preTaxOnEbit DECIMAL(5, 2),
    payableOnEquity DECIMAL(5, 2),
    ebitdaOnStockChange DECIMAL(10, 2),
    bookValuePerShareChange DECIMAL(5, 2),
    PRIMARY KEY (ticker, year, quarter)
);

-- Create Table price_predict
CREATE TABLE `price_predict` (
	time DATETIME,
    ticker nvarchar(10),
    price_predict decimal(5,2)
);

-- CREATE TABLE Stage_FinancialStatement
CREATE TABLE Stage_FinancialStatement as
select 
	b.*,
	revenue, yearRevenueGrowth, quarterRevenueGrowth, costOfGoodSold, grossProfit, operationExpense, operationProfit, yearOperationProfitGrowth, quarterOperationProfitGrowth, interestExpense, preTaxProfit, postTaxProfit, shareHolderIncome, yearShareHolderIncomeGrowth, quarterShareHolderIncomeGrowth, investProfit, serviceProfit, otherProfit, provisionExpense, operationIncome, ebitda,
    investCost, fromInvest, fromFinancial, fromSale, freeCashFlow
from balance_sheet b join income i on b.ticker = i.ticker and b.year = i.year and b.quarter = i.quarter
join cash_flow cf on b.ticker = cf.ticker and b.year = cf.year and b.quarter = cf.quarter;

-- UNpivot table Stage_FinancialStatement to Fact_FinancialStatement
Create TABLE Fact_FinancialStatement as
select ticker, year, quarter, 'shortAsset' as financial_index, shortAsset as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'shortInvest' as financial_index, shortInvest as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'shortReceivable' as financial_index, shortReceivable as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'inventory' as financial_index, inventory as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'longAsset' as financial_index, longAsset as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'fixedAsset' as financial_index, fixedAsset as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'asset' as financial_index, asset as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'debt' as financial_index, debt as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'shortDebt' as financial_index, shortDebt as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'longDebt' as financial_index, longDebt as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'equity' as financial_index, equity as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'capital' as financial_index, capital as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'minorShareHolderProfit' as financial_index, minorShareHolderProfit as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'payable' as financial_index, payable as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'revenue' as financial_index, revenue as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'yearRevenueGrowth' as financial_index, yearRevenueGrowth as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'quarterRevenueGrowth' as financial_index, quarterRevenueGrowth as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'costOfGoodSold' as financial_index, costOfGoodSold as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'grossProfit' as financial_index, grossProfit as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'operationExpense' as financial_index, operationExpense as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'operationProfit' as financial_index, operationProfit as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'yearOperationProfitGrowth' as financial_index, yearOperationProfitGrowth as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'quarterOperationProfitGrowth' as financial_index, quarterOperationProfitGrowth as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'interestExpense' as financial_index, interestExpense as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'preTaxProfit' as financial_index, preTaxProfit as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'postTaxProfit' as financial_index, postTaxProfit as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'shareHolderIncome' as financial_index, shareHolderIncome as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'yearShareHolderIncomeGrowth' as financial_index, yearShareHolderIncomeGrowth as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'quarterShareHolderIncomeGrowth' as financial_index, quarterShareHolderIncomeGrowth as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'ebitda' as financial_index, ebitda as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'investCost' as financial_index, investCost as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'fromInvest' as financial_index, fromInvest as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'fromFinancial' as financial_index, fromFinancial as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'fromSale' as financial_index, fromSale as value
from Stage_FinancialStatement
union all
select ticker, year, quarter, 'freeCashFlow' as financial_index, freeCashFlow as value
from Stage_FinancialStatement;

-- unpivot ratio to Fact_FinancialRatio
create table Fact_FinancialRatio as
select ticker, year, quarter, 'priceToEarning' as financial_index, priceToEarning as value
from ratio
union all 
select ticker, year, quarter, 'priceToBook' as financial_index, priceToBook as value
from ratio
union all 
select ticker, year, quarter, 'valueBeforeEbitda' as financial_index, valueBeforeEbitda as value
from ratio
union all 
select ticker, year, quarter, 'roe' as financial_index, roe as value
from ratio
union all 
select ticker, year, quarter, 'roa' as financial_index, roa as value
from ratio
union all 
select ticker, year, quarter, 'daysReceivable' as financial_index, daysReceivable as value
from ratio
union all 
select ticker, year, quarter, 'daysInventory' as financial_index, daysInventory as value
from ratio
union all 
select ticker, year, quarter, 'daysPayable' as financial_index, daysPayable as value
from ratio
union all 
select ticker, year, quarter, 'ebitOnInterest' as financial_index, ebitOnInterest as value
from ratio
union all 
select ticker, year, quarter, 'earningPerShare' as financial_index, earningPerShare as value
from ratio
union all 
select ticker, year, quarter, 'bookValuePerShare' as financial_index, bookValuePerShare as value
from ratio
union all 
select ticker, year, quarter, 'equityOnTotalAsset' as financial_index, equityOnTotalAsset as value
from ratio
union all 
select ticker, year, quarter, 'equityOnLiability' as financial_index, equityOnLiability as value
from ratio
union all 
select ticker, year, quarter, 'currentPayment' as financial_index, currentPayment as value
from ratio
union all 
select ticker, year, quarter, 'quickPayment' as financial_index, quickPayment as value
from ratio
union all 
select ticker, year, quarter, 'epsChange' as financial_index, epsChange as value
from ratio
union all 
select ticker, year, quarter, 'ebitdaOnStock' as financial_index, ebitdaOnStock as value
from ratio
union all 
select ticker, year, quarter, 'grossProfitMargin' as financial_index, grossProfitMargin as value
from ratio
union all 
select ticker, year, quarter, 'operatingProfitMargin' as financial_index, operatingProfitMargin as value
from ratio
union all 
select ticker, year, quarter, 'postTaxMargin' as financial_index, postTaxMargin as value
from ratio
union all 
select ticker, year, quarter, 'debtOnEquity' as financial_index, debtOnEquity as value
from ratio
union all 
select ticker, year, quarter, 'debtOnAsset' as financial_index, debtOnAsset as value
from ratio
union all 
select ticker, year, quarter, 'debtOnEbitda' as financial_index, debtOnEbitda as value
from ratio
union all 
select ticker, year, quarter, 'shortOnLongDebt' as financial_index, shortOnLongDebt as value
from ratio
union all 
select ticker, year, quarter, 'assetOnEquity' as financial_index, assetOnEquity as value
from ratio
union all 
select ticker, year, quarter, 'capitalBalance' as financial_index, capitalBalance as value
from ratio
union all 
select ticker, year, quarter, 'cashOnEquity' as financial_index, cashOnEquity as value
from ratio
union all 
select ticker, year, quarter, 'cashOnCapitalize' as financial_index, cashOnCapitalize as value
from ratio
union all 
select ticker, year, quarter, 'cashCirculation' as financial_index, cashCirculation as value
from ratio
union all 
select ticker, year, quarter, 'revenueOnWorkCapital' as financial_index, revenueOnWorkCapital as value
from ratio
union all 
select ticker, year, quarter, 'capexOnFixedAsset' as financial_index, capexOnFixedAsset as value
from ratio
union all 
select ticker, year, quarter, 'revenueOnAsset' as financial_index, revenueOnAsset as value
from ratio
union all 
select ticker, year, quarter, 'postTaxOnPreTax' as financial_index, postTaxOnPreTax as value
from ratio
union all 
select ticker, year, quarter, 'ebitOnRevenue' as financial_index, ebitOnRevenue as value
from ratio
union all 
select ticker, year, quarter, 'preTaxOnEbit' as financial_index, preTaxOnEbit as value
from ratio
union all 
select ticker, year, quarter, 'payableOnEquity' as financial_index, payableOnEquity as value
from ratio
union all 
select ticker, year, quarter, 'ebitdaOnStockChange' as financial_index, ebitdaOnStockChange as value
from ratio
union all 
select ticker, year, quarter, 'bookValuePerShareChange' as financial_index, bookValuePerShareChange as value
from ratio;

-- create table dim_date
-- Tạo bảng dim_date
CREATE TABLE dim_date (
    time DATE PRIMARY KEY,
    year INT,
    month INT,
    quarter INT
);

-- Điền dữ liệu vào bảng dim_date
INSERT INTO dim_date (time, year, month, quarter)
SELECT
    date,
    YEAR(date),
    MONTH(date),
    QUARTER(date)
FROM (
    SELECT
        '2002-01-01' + INTERVAL seq DAY AS date
    FROM
        (SELECT @row := @row + 1 AS seq
        FROM (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) t1,
             (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) t2,
             (SELECT 0 UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) t3,
             (SELECT @row := -1) r
        ) seq
) dates
WHERE date BETWEEN '2002-01-01' AND '2024-12-31';

-- create table dim_year
CREATE TABLE dim_year (
    year INT PRIMARY KEY
);
-- Điền dữ liệu vào bảng dim_year
INSERT INTO dim_year (year) values (2002),(2003),(2004),(2005),(2006),(2007),(2008),(2009),(2010),(2011),(2012),(2013),(2014),(2015),(2016),(2017),(2018),(2019),(2020),(2021),(2022),(2023),(2024);

-- Create table dim_quarter
CREATE TABLE dim_quarter (
    quarter INT PRIMARY KEY
);
insert into dim_quarter (quarter) values (1),(2),(3),(4)



-- Stored Procedure để update bảng Stage và Fact (chỉ insert dữ liệu mới)
DELIMITER //

CREATE PROCEDURE UpdateFactFinancialStatement()
BEGIN
    DECLARE max_year INT;
    DECLARE max_quarter INT;
    
    -- Bước 1: Lấy năm và quý mới nhất từ Stage_FinancialStatement
    SELECT COALESCE(MAX(year), 2010), COALESCE(MAX(quarter), 0) 
    INTO max_year, max_quarter
    FROM Stage_FinancialStatement;
    
    -- Bước 2: Insert chỉ dữ liệu mới vào Stage_FinancialStatement
    -- Chỉ lấy các record có (year > max_year) HOẶC (year = max_year VÀ quarter > max_quarter)
    INSERT INTO Stage_FinancialStatement
    SELECT 
        b.*,
        i.revenue, i.yearRevenueGrowth, i.quarterRevenueGrowth, i.costOfGoodSold, i.grossProfit, 
        i.operationExpense, i.operationProfit, i.yearOperationProfitGrowth, i.quarterOperationProfitGrowth, 
        i.interestExpense, i.preTaxProfit, i.postTaxProfit, i.shareHolderIncome, i.yearShareHolderIncomeGrowth, 
        i.quarterShareHolderIncomeGrowth, i.investProfit, i.serviceProfit, i.otherProfit, i.provisionExpense, 
        i.operationIncome, i.ebitda,
        cf.investCost, cf.fromInvest, cf.fromFinancial, cf.fromSale, cf.freeCashFlow
    FROM balance_sheet b 
    JOIN income i ON b.ticker = i.ticker AND b.year = i.year AND b.quarter = i.quarter
    JOIN cash_flow cf ON b.ticker = cf.ticker AND b.year = cf.year AND b.quarter = cf.quarter
    WHERE (b.year > max_year) OR (b.year = max_year AND b.quarter > max_quarter);
    
    -- Bước 3: Lấy năm và quý mới nhất từ Fact_FinancialStatement
    SELECT COALESCE(MAX(year), 2010), COALESCE(MAX(quarter), 0) 
    INTO max_year, max_quarter
    FROM Fact_FinancialStatement;
    
    -- Bước 4: Insert chỉ dữ liệu mới vào Fact_FinancialStatement (unpivot)
    -- Sử dụng CTE để tránh lặp lại subquery
    INSERT INTO Fact_FinancialStatement
    WITH NewData AS (
        SELECT * FROM Stage_FinancialStatement
        WHERE (year > max_year) OR (year = max_year AND quarter > max_quarter)
    )
    SELECT ticker, year, quarter, 'shortAsset' as financial_index, shortAsset as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'shortInvest' as financial_index, shortInvest as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'shortReceivable' as financial_index, shortReceivable as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'inventory' as financial_index, inventory as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'longAsset' as financial_index, longAsset as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'fixedAsset' as financial_index, fixedAsset as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'asset' as financial_index, asset as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'debt' as financial_index, debt as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'shortDebt' as financial_index, shortDebt as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'longDebt' as financial_index, longDebt as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'equity' as financial_index, equity as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'capital' as financial_index, capital as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'minorShareHolderProfit' as financial_index, minorShareHolderProfit as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'payable' as financial_index, payable as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'revenue' as financial_index, revenue as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'yearRevenueGrowth' as financial_index, yearRevenueGrowth as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'quarterRevenueGrowth' as financial_index, quarterRevenueGrowth as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'costOfGoodSold' as financial_index, costOfGoodSold as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'grossProfit' as financial_index, grossProfit as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'operationExpense' as financial_index, operationExpense as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'operationProfit' as financial_index, operationProfit as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'yearOperationProfitGrowth' as financial_index, yearOperationProfitGrowth as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'quarterOperationProfitGrowth' as financial_index, quarterOperationProfitGrowth as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'interestExpense' as financial_index, interestExpense as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'preTaxProfit' as financial_index, preTaxProfit as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'postTaxProfit' as financial_index, postTaxProfit as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'shareHolderIncome' as financial_index, shareHolderIncome as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'yearShareHolderIncomeGrowth' as financial_index, yearShareHolderIncomeGrowth as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'quarterShareHolderIncomeGrowth' as financial_index, quarterShareHolderIncomeGrowth as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'ebitda' as financial_index, ebitda as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'investCost' as financial_index, investCost as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'fromInvest' as financial_index, fromInvest as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'fromFinancial' as financial_index, fromFinancial as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'fromSale' as financial_index, fromSale as value FROM NewData
    UNION ALL
    SELECT ticker, year, quarter, 'freeCashFlow' as financial_index, freeCashFlow as value FROM NewData;
    
END //

DELIMITER ;

-- Tạo trigger để tự động gọi stored procedure sau khi insert vào cashflow
DROP TRIGGER IF EXISTS trg_cashflow_after_insert;

DELIMITER //

CREATE TRIGGER trg_cashflow_after_insert
AFTER INSERT ON cash_flow
FOR EACH ROW
BEGIN
    CALL UpdateFactFinancialStatement();
END //

DELIMITER ;



