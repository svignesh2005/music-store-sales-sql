\# Customer Sales Schema Documentation



\## 1. Overview



This document describes the customer sales section of the Chinook PostgreSQL database.



It contains four tables:



1\. customer

2\. employee

3\. invoice

4\. invoice\_line



The documentation includes column names, data types, primary keys, foreign keys, and relationships.



\## 2. Customer Table



\*\*Purpose:\*\* Stores customer personal information and contact details.



| Column | Data Type | Key |

|---|---|---|

| customer\_id | integer | PK |

| first\_name | character varying | |

| last\_name | character varying | |

| company | character varying | |

| address | character varying | |

| city | character varying | |

| state | character varying | |

| country | character varying | |

| postal\_code | character varying | |

| phone | character varying | |

| fax | character varying | |

| email | character varying | |

| support\_rep\_id | integer | FK |



\*\*Primary Key:\*\* customer\_id



\*\*Foreign Key:\*\*

\- support\_rep\_id references employee(employee\_id).



\## 3. Employee Table



\*\*Purpose:\*\* Stores employee information, contact details, and reporting relationships.



| Column | Data Type | Key |

|---|---|---|

| employee\_id | integer | PK |

| last\_name | character varying | |

| first\_name | character varying | |

| title | character varying | |

| reports\_to | integer | FK |

| birth\_date | timestamp without time zone | |

| hire\_date | timestamp without time zone | |

| address | character varying | |

| city | character varying | |

| state | character varying | |

| country | character varying | |

| postal\_code | character varying | |

| phone | character varying | |

| fax | character varying | |

| email | character varying | |



\*\*Primary Key:\*\* employee\_id



\*\*Foreign Key:\*\*

\- reports\_to references employee(employee\_id).



\## 4. Invoice Table



\*\*Purpose:\*\* Stores customer invoice details, billing information, and total amounts.



| Column | Data Type | Key |

|---|---|---|

| invoice\_id | integer | PK |

| customer\_id | integer | FK |

| invoice\_date | timestamp without time zone | |

| billing\_address | character varying | |

| billing\_city | character varying | |

| billing\_state | character varying | |

| billing\_country | character varying | |

| billing\_postal\_code | character varying | |

| total | numeric | |



\*\*Primary Key:\*\* invoice\_id



\*\*Foreign Key:\*\*

\- customer\_id references customer(customer\_id).



\## 5. Invoice Line Table



\*\*Purpose:\*\* Stores individual track purchase details associated with each invoice.



| Column | Data Type | Key |

|---|---|---|

| invoice\_line\_id | integer | PK |

| invoice\_id | integer | FK |

| track\_id | integer | FK |

| unit\_price | numeric | |

| quantity | integer | |



\*\*Primary Key:\*\* invoice\_line\_id



\*\*Foreign Keys:\*\*

\- invoice\_id references invoice(invoice\_id).

\- track\_id references track(track\_id).



\## 6. Table Relationships



1\. Customer to Employee: customer.support\_rep\_id references employee.employee\_id.

2\. Employee to Employee: employee.reports\_to references employee.employee\_id.

3\. Customer to Invoice: invoice.customer\_id references customer.customer\_id.

4\. Invoice to Invoice Line: invoice\_line.invoice\_id references invoice.invoice\_id.

5\. Invoice Line to Track: invoice\_line.track\_id references track.track\_id.



\## 7. Summary



The customer sales schema provides the structure required to analyze customer information, employee relationships, invoices, and individual sales transactions.



These tables will be useful for customer analysis, revenue analysis, customer spending analysis, and sales performance reporting.

