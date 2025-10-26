*** Settings ***
Documentation    Validate claim data from CSV file
Library          OperatingSystem
Library          String
Library          Collections
Resource         ../resources/variables.robot

*** Variables ***
${CSV_FILE}    ${CURDIR}/../data/sample_claims.csv

*** Test Cases ***
Validate Claim Amounts From CSV
    [Documentation]    Read CSV and validate all claim amounts are within limits
    [Tags]    data    validation
    
    # Step 1: Read CSV file
    ${csv_content}=    Get File    ${CSV_FILE}
    Should Not Be Empty    ${csv_content}
    Log    CSV file loaded successfully
    
    # Step 2: Split into lines
    @{lines}=    Split To Lines    ${csv_content}
    ${line_count}=    Get Length    ${lines}
    Log    Total lines in CSV: ${line_count}
    
    # Step 3: Remove header line
    ${header}=    Get From List    ${lines}    0
    Log    Header: ${header}
    @{data_lines}=    Get Slice From List    ${lines}    1
    
    # Step 4: Validate each claim record
    ${total_claims}=    Get Length    ${data_lines}
    Log    Total claims to validate: ${total_claims}
    Should Be True    ${total_claims} > 0    No claim data found
    
    ${valid_count}=    Set Variable    ${0}
    
    FOR    ${line}    IN    @{data_lines}
        # Skip empty lines
        ${is_empty}=    Run Keyword And Return Status    Should Be Empty    ${line}
        Continue For Loop If    ${is_empty}
        
        # Parse CSV line
        @{fields}=    Split String    ${line}    ,
        ${claim_id}=    Get From List    ${fields}    0
        ${patient_id}=    Get From List    ${fields}    1
        ${claim_type}=    Get From List    ${fields}    2
        ${claim_amount}=    Get From List    ${fields}    3
        
        # Validation 1: Claim ID should not be empty
        Should Not Be Empty    ${claim_id}    Claim ID is missing
        Should Match Regexp    ${claim_id}    CLM-\\d+
        
        # Validation 2: Patient ID should not be empty and follow format
        Should Not Be Empty    ${patient_id}    Patient ID is missing for ${claim_id}
        Should Match Regexp    ${patient_id}    PAT-\\d+
        
        # Validation 3: Claim type should be valid
        Should Not Be Empty    ${claim_type}
        
        # Validation 4: Amount should be positive
        ${amount_float}=    Convert To Number    ${claim_amount}
        Should Be True    ${amount_float} > 0    Claim amount must be positive for ${claim_id}
        
        # Validation 5: Amount should be within maximum limit
        Should Be True    ${amount_float} <= ${MAX_CLAIM_AMOUNT}    Claim ${claim_id} exceeds maximum limit of ${MAX_CLAIM_AMOUNT}
        
        ${valid_count}=    Evaluate    ${valid_count} + 1
        Log    ✓ Validated claim: ${claim_id} - Amount: $${claim_amount}
    END
    
    Log    All ${valid_count} claims validated successfully!
    Should Be True    ${valid_count} == ${total_claims}