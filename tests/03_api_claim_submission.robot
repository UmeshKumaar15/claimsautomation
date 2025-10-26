*** Settings ***
Documentation    Test claim submission via REST API
Library          RequestsLibrary
Library          Collections
Resource         ../resources/variables.robot

*** Test Cases ***
Submit New Claim Via API
    [Documentation]    Verify claim can be submitted through REST API endpoint
    [Tags]    api    smoke
    
    # Create API session
    Create Session    claims_api    ${API_BASE_URL}    verify=False
    
    # Prepare claim data
    ${claim_data}=    Create Dictionary    title=Healthcare Claim    body=New claim for PAT-99999    userId=1
    
    # Send POST request
    ${response}=    POST On Session    claims_api    ${API_ENDPOINT}    json=${claim_data}    expected_status=201
    
    # Verify response
    Should Be Equal As Strings    ${response.status_code}    201
    Log    Response Status: ${response.status_code}
    
    # Parse response
    ${response_json}=    Set Variable    ${response.json()}
    
    # Verify ID exists in response
    Dictionary Should Contain Key    ${response_json}    id
    
    # Get and validate ID
    ${id}=    Get From Dictionary    ${response_json}    id
    ${id_string}=    Convert To String    ${id}
    Should Not Be Empty    ${id_string}
    
    Log    ✓ API Test Passed - ID: ${id_string}