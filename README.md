# SauceDemo Manual Testing Project

**Project status:** Completed\
**Project type:** Independent Manual QA Portfolio Project\
**Application under test:** https://www.saucedemo.com/\
**Test environment:** Windows 10, Google Chrome 158.0.8127.36

## 1. Project Overview

This project documents independent manual functional testing of the
SauceDemo e-commerce demo application. The testing covered login
validation, product listing, sorting, cart operations, checkout and
logout.

The purpose of this project is to demonstrate practical QA activities,
including requirements analysis, test scenario and test case design,
test execution, evidence collection, defect reporting and test summary
preparation.

## 2. Test Scope

The following application areas were tested:

-   Login with valid and invalid credentials
-   Login validation for blank username and password
-   Locked-user login behaviour
-   Product listing and product information
-   Product sorting by price
-   Add product to cart
-   Remove product from cart
-   Checkout required-field validation
-   Checkout overview
-   Order completion confirmation
-   Logout

## 3. Test Data and Safety

The public demo credentials used during testing were:

-   Standard user: `standard_user`
-   Demo password: `secret_sauce`
-   Locked user: `locked_out_user`
-   Incorrect password used for negative testing: `wrong123`

Only public demo credentials and synthetic checkout information were
used. No real personal, payment or sensitive information should be
entered into the demo application.

## 4. Test Execution Results

**13 test cases were reported as executed.**

  Result                Count
  ------------------- -------
  Passed                   13
  Failed                    0
  Blocked                   0
  Pending / Not Run         0
  Total executed           13

All 13 executed test cases were reported as passed in the test run
documented in the accompanying workbook.

The executed coverage included: - Valid login and four negative login
checks - Product listing and price sorting - Add to cart and remove from
cart - Checkout validation and checkout overview - Order completion -
Logout

## 5. Key Observations

-   Invalid login attempts displayed validation messages.
-   Six products were visible on the inventory page.
-   Product images, names, prices and Add to cart controls were visible.
-   Price sorting in ascending and descending order worked in the
    reported run.
-   Adding and removing products from the cart worked.
-   Checkout required-field validation appeared when required
    information was left blank.
-   Product details and prices appeared correctly in the checkout
    overview.
-   Completing the order displayed the order confirmation message.
-   Logout returned the user to the login page.

## 6. Defect Summary

**No confirmed defects were identified during the 13 executed test
cases.**

The Bug Report worksheet is retained in the workbook as part of the QA
documentation. No defects have been invented or reported without
evidence.

## 7. Project Documentation

The Excel workbook `SauceDemo_Manual_Testing_Documentation.xlsx`
contains the following worksheets:

1.  Start Here
2.  Test Plan
3.  Requirements
4.  Test Scenarios
5.  Test Cases
6.  Execution Log
7.  Bug Report
8.  RTM
9.  Test Summary

## 8. Project Folder Structure

The local project is organized using these folders:

``` text
Project-01-SauceDemo-Manual-Testing/
├── 01-Requirements/
├── 02-Test-Plan/
├── 03-Test-Cases/
├── 04-Test-Execution/
├── 05-Bug-Reports/
├── 06-Test-Evidence/
├── 07-Test-Summary/
└── SauceDemo_Manual_Testing_Documentation.xlsx
```

Screenshots captured during testing are stored in `06-Test-Evidence/`.
The evidence includes the reported negative login checks and cart,
checkout and logout flows. Only genuine screenshots from the actual test
run should be included when publishing the repository.

## 9. Limitations

-   SauceDemo is a public demo application, not a production system.
-   Formal business requirements were not supplied; test coverage was
    based on the observable application behaviour and the prepared
    practice requirements.
-   Results describe the reported test execution and may change if the
    demo application is updated.
-   No performance, load, security or destructive testing was performed.

## 10. Portfolio Integrity

This is an **independent practice project** created for learning and
portfolio demonstration. It is not professional employment or paid
client work. The results and defect statements are limited to the tests
actually executed and documented.

------------------------------------------------------------------------

**Prepared by:** Rutaba Rizwan\
**Report status:** Completed
