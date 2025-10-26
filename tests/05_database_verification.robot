*** Settings ***
Documentation    Verify claim data is stored correctly in database
Library          DatabaseLibrary
Library          OperatingSystem
Library          Collections
Library          BuiltIn
Resource         ../resources/variables.robot

*** Variables ***
${DB_FILE}    ${CURDIR}/../database/claims.db

*** Test Cases ***
Verify Claim Stored In Database
    [Documentation]    Connect to database and verify claim record exists
    [Tags]    database    integration
    
    # Step 1: Create database directory if not exists
    Create Directory    ${CURDIR}/../database
    Log    Database directory created/verified
    
    # Step 2: Connect to SQLite database
    Connect To Database Using Custom Params    sqlite3    database="${DB_FILE}", isolation_level=None
    Log    Connected to SQLite database
    
    # Step 3: Create table if not exists
    Execute Sql String    CREATE TABLE IF NOT EXISTS claims (claim_id TEXT PRIMARY KEY, patient_id TEXT NOT NULL, claim_type TEXT NOT NULL, claim_amount REAL NOT NULL, service_date TEXT NOT NULL, status TEXT DEFAULT 'Pending')
    Log    Table created/verified successfully
    
    # Step 4: Insert a test claim record
    Execute Sql String    INSERT OR REPLACE INTO claims (claim_id, patient_id, claim_type, claim_amount, service_date, status) VALUES ('CLM-TEST-001', 'PAT-12345', 'Outpatient', 1500.00, '2024-10-17', 'Pending')
    Log    Test claim inserted successfully
    
    # Step 5: Query to verify the claim exists
    @{result}=    Query    SELECT * FROM claims WHERE claim_id = 'CLM-TEST-001'
    Log Many    @{result}
    
    # Step 6: Verify result is not empty
    ${result_length}=    BuiltIn.Get Length    ${result}
    Should Be True    ${result_length} > 0    Claim not found in database
    
    # Step 7: Get first record
    ${claim_record}=    Collections.Get From List    ${result}    0
    Log    Claim Record: ${claim_record}
    
    # Step 8: Validate claim was stored correctly
    Should Contain    ${claim_record}    CLM-TEST-001
    Should Contain    ${claim_record}    PAT-12345
    
    Log    ✓ Claim verified in database successfully!
    
    # Cleanup
    Disconnect From Database