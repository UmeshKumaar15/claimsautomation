*** Settings ***
Documentation    Common variables used across all test cases

*** Variables ***
# Website URLs
${BASE_URL}                 file://${CURDIR}/../website/mediclaim_pro.html
${LOGIN_URL}                ${BASE_URL}
${CLAIMS_URL}               ${BASE_URL}

# Test Credentials
${VALID_USERNAME}           testuser@mediclaim.com
${VALID_PASSWORD}           Test@123
${INVALID_PASSWORD}         WrongPass

# API Configuration
${API_BASE_URL}             https://jsonplaceholder.typicode.com
${API_ENDPOINT}             /posts

# Database Configuration
${DB_NAME}                  ${CURDIR}/../database/claims.db

# Test Data
${TEST_PATIENT_ID}          PAT-12345
${TEST_CLAIM_AMOUNT}        1500.00
${TEST_CLAIM_TYPE}          Outpatient
${MAX_CLAIM_AMOUNT}         50000