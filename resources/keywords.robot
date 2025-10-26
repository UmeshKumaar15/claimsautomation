*** Settings ***
Documentation    Reusable custom keywords for healthcare claims testing
Library          SeleniumLibrary
Library          RequestsLibrary
Library          DatabaseLibrary
Library          OperatingSystem
Library          String
Library          Collections

*** Keywords ***
Open Claims Portal
    [Documentation]    Opens the MediClaim Pro portal in browser
    ${chrome_options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${chrome_options}    add_argument    --no-sandbox
    Call Method    ${chrome_options}    add_argument    --headless
    Call Method    ${chrome_options}    add_argument    --disable-dev-shm-usage
    Open Browser    ${LOGIN_URL}    chrome    options=${chrome_options}
    Maximize Browser Window
    Set Selenium Speed    0.5s

Login To Portal
    [Documentation]    Login with valid credentials
    [Arguments]    ${username}=${VALID_USERNAME}    ${password}=${VALID_PASSWORD}
    Wait Until Element Is Visible    id=username    timeout=5s
    Input Text    id=username    ${username}
    Input Text    id=password    ${password}
    Click Button    id=loginBtn
    Sleep    2s

Submit Claim Form
    [Documentation]    Fill and submit a new claim
    [Arguments]    ${patient_id}    ${claim_type}    ${amount}    ${service_date}
    Wait Until Element Is Visible    id=patientId    timeout=5s
    Input Text    id=patientId    ${patient_id}
    Select From List By Label    id=claimType    ${claim_type}
    Input Text    id=claimAmount    ${amount}
    Input Text    id=serviceDate    ${service_date}
    Click Button    id=submitClaim
    Sleep    2s

Verify Success Message
    [Documentation]    Check if success message appears
    Wait Until Element Is Visible    id=successMessage    timeout=10s
    Element Should Be Visible    id=successMessage

Search Claim By ID
    [Documentation]    Search for a claim using claim ID
    [Arguments]    ${claim_id}
    Wait Until Element Is Visible    id=searchClaimId    timeout=5s
    Input Text    id=searchClaimId    ${claim_id}
    Click Button    id=searchBtn
    Sleep    2s