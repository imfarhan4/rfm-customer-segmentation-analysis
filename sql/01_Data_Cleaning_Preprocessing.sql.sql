Use RFMAnalysis;
GO

Select * from dbo.[Uncleaned];


select
Invoice ,StockCode, Description, Quantity,
	coalesce(
	TRY_CONVERT(datetime2, InvoiceDate, 120),
	TRY_CONVERT(datetime2, InvoiceDate, 105)
	) as InvoiceDate ,
	Price, Customer_ID, Country
into dbo.[cleaned.rem]
from dbo.[Uncleaned];


with data_a as (
select
	Invoice ,StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country,
	Row_Number() over (partition by Invoice,StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
	order by (SELECT NULL)) as dup_row
From
	dbo.[cleaned.rem]
)



select Invoice,StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
Into Cleaned_data
from data_a
where dup_row=1
;


Select * from dbo.Cleaned_data;
