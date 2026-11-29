Section 1 — Data validation
In orders Table,
Found 38 duplicated rows in orders table , removed it 
In Products Table,
Category columns had many redudencies like extra spaces and upper cases, solved it thorugh str.lower() and str.strip()

Section 2 — Revenue definition
We define revenue as ( quantity * unit_price ) - discount_amount omly for the completed orders 

Section 3 — Monthly revenue analysis
Calculated MoM and YoY revenue changes with net revenue change and percentage revenue change
Noticed a Seasonal Pattern, Where MoM Sales are increasing for the month of October at around 9-12% and for month of november 50-55% and Particulary in december the sales are decreasing for month of December at around 15-30%

