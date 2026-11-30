# SauceDemo Selenium Automation Project

## Project Overview
This project focuses on automating key e-commerce workflows on the SauceDemo demo website using Python, Selenium WebDriver, and Pytest.

## Tools & Technologies
- Python
- Selenium WebDriver
- Pytest
- Pytest HTML
- Google Chrome
- PyCharm

## Automated Test Scenarios

| Test Case | Description | Result |
|---|---|---|
| Valid Login | Verify login with valid credentials | Passed |
| Invalid Login | Verify error message with incorrect password | Passed |
| Product Sorting | Verify price sorting from low to high | Passed |
| Cart Functionality | Verify adding and removing a product | Passed |
| Checkout | Verify successful checkout and order confirmation | Passed |

## Test Execution Summary

- Total Test Cases: 5
- Passed: 5
- Failed: 0

## How to Run

Install dependencies:

```bash
pip install -r requirements.txt
```

Run all tests:

```bash
python -m pytest tests -v
```

Generate HTML report:

```bash
python -m pytest tests -v --html=reports/selenium_report.html --self-contained-html
```

## Test Report

The Pytest HTML report is available in the `reports` folder.

## Project Structure

```text
03-Selenium-Automation/
├── tests/
├── recordings/
├── reports/
├── venv/
├── .gitignore
├── requirements.txt
└── README.md
```

## Note
This project uses the public SauceDemo demo application for UI automation practice. Test results reflect the execution environment and test scenarios described above.