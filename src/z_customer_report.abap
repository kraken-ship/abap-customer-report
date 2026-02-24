REPORT z_customer_report.

* Define structure
TYPES: BEGIN OF ty_customer,
         id   TYPE i,
         name TYPE string,
         city TYPE string,
       END OF ty_customer.

* Internal table
DATA: lt_customers TYPE TABLE OF ty_customer,
      ls_customer  TYPE ty_customer.

* Sample data (Mock data)
ls_customer-id = 1.
ls_customer-name = 'Ali Ahmadi'.
ls_customer-city = 'Tehran'.
APPEND ls_customer TO lt_customers.

ls_customer-id = 2.
ls_customer-name = 'Sara Mohammadi'.
ls_customer-city = 'Shiraz'.
APPEND ls_customer TO lt_customers.

* Output
WRITE: / 'Customer List:'.
ULINE.

LOOP AT lt_customers INTO ls_customer.
  WRITE: / ls_customer-id,
           ls_customer-name,
           ls_customer-city.
ENDLOOP.
