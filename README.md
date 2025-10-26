# 🏥 Healthcare Claims Testing - Robot Framework

A simple Robot Framework project demonstrating automated testing for healthcare claims processing system.

## 📋 Project Overview

This project demonstrates 5 types of automated tests:
1. **Web UI Testing** - Login and claim submission using Selenium
2. **Web UI Testing** - Claim status verification
3. **API Testing** - Claim submission via REST API
4. **Data Validation** - CSV data validation
5. **Database Testing** - Verify claim storage in database

## 🗂️ Project Structure

```
healthcare_claims_testing/
├── tests/                  # Test case files
├── resources/              # Reusable keywords and variables
├── data/                   # Test data files
├── website/                # Mock claims portal (HTML)
├── database/               # SQLite database (auto-created)
├── results/                # Test results (auto-generated)
└── requirements.txt        # Python dependencies
```

## 🚀 Setup Instructions

### 1. Install Dependencies
```bash
pip install -r requirements.txt
```

### 2. Run All Tests
```bash
robot -d results tests/
```

### 3. Run Specific Test
```bash
robot -d results tests/01_web_login_submit_claim.robot
```

## 📊 View Results

After running tests, open these files in your browser:
- `results/report.html` - Summary report
- `results/log.html` - Detailed execution log

## 🧪 Test Descriptions

| Test File | Description | Technology |
|-----------|-------------|------------|
| 01_web_login_submit_claim.robot | Login and submit new claim via web | Selenium |
| 02_web_claim_status_check.robot | Search and verify claim status | Selenium |
| 03_api_claim_submission.robot | Submit claim via REST API | RequestsLibrary |
| 04_data_validation_test.robot | Validate claim data from CSV | Built-in |
| 05_database_verification.robot | Verify claim in database | DatabaseLibrary |

## 🔧 Technologies Used

- **Robot Framework** - Test automation framework
- **SeleniumLibrary** - Web browser automation
- **RequestsLibrary** - REST API testing
- **DatabaseLibrary** - Database testing
- **SQLite** - Lightweight database

## 📝 Sample Test Credentials

- **Username**: testuser@mediclaim.com
- **Password**: Test@123

## 🎯 Key Features

- Clean project structure
- Reusable keywords
- Headless browser testing
- Mock HTML portal included
- SQLite database for demos
- CSV data validation
- REST API testing

## 📚 Learning Points

This project demonstrates:
- Robot Framework basics
- Selenium web automation
- API testing patterns
- Data-driven testing
- Database validation
- Test organization best practices

---
Created for demonstration of Robot Framework testing skills