*** Settings ***
Documentation     A resource file for TC003.
Library           SeleniumLibrary

*** Variables ***
${SERVER}         csse0269.cpkku.com
${BROWSER}        chrome
${DELAY}          0.5
${VALID USER}     demo
${VALID PASSWORD}    mode

${REGISTER URL}   https://${SERVER}/register
${LOGIN URL}      https://${SERVER}/login
${SUCCESS URL}    https://${SERVER}/Success.html
${EMERGENCY URL}    https://${SERVER}/emergency_call/emergency

*** Keywords ***
Open Browser To Register Page
    Open Browser    ${REGISTER URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    ${DELAY}
    Login Page Should Be Open

Open Browser To Login Page
    Open Browser    ${LOGIN URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    ${DELAY}
    Login Page Should Be Open

Login Page Should Be Open
    Title Should Be    ไปนำแหน่

Go To Register Page
    Go To    ${REGISTER URL}
    Login Page Should Be Open

Go To Login Page
    Go To    ${Login URL}
    Login Page Should Be Open

Input Username
    [Arguments]    ${username}
    Input Text    id:identifier    ${username}

Input Password
    [Arguments]    ${password}
    Input Text    id:password    ${password}

Submit Login
    Click Button    xpath://button[@type="submit"]

Input Firstname
    [Arguments]    ${firstname}
    Input Text    firstname    ${firstname}

Input Lastname
    [Arguments]    ${lastname}
    Input Text    lastname    ${lastname}

Input Organization
    [Arguments]    ${organization}
    Input Text    organization    ${organization}

Input Email
    [Arguments]    ${email}
    Input Text    email    ${email}

Input Phone
    [Arguments]    ${phone}   
    Input Text     phone    ${phone}

Submit Register
    Click Button    registerButton

Success Page Should Be Open
    Location Should Contain    ${SUCCESS URL}
    Title Should Be    Success

FirstPage Should Be Open
    Location Should Contain    ${SERVER}
    Title Should Be    ไปนำแหน่

Element Text Success Should Be
    [Arguments]    ${text}
    Element Text Should Be    //h1    ${text}

Element Text Thanks Should Be
    [Arguments]    ${text}
    Element Text Should Be    //h2    ${text}

Click SOS Button
    Scroll Element Into View           xpath://button//span[text()='SOS']
    Click Element                      xpath://button//span[text()='SOS']
    
SOS Page Should Be Open
    # ตรวจสอบว่ามาถึงหน้า Emergency หรือยัง
    Wait Until Location Is              ${EMERGENCY URL}    timeout=10s
    Wait Until Page Contains            ขอความช่วยเหลือฉุกเฉิน    timeout=10s

Select Emergency Number
    Wait Until Page Contains Element    xpath://select    timeout=10s
    
    Select From List By Label    xpath://select    ตำรวจ (191)
    
    # Click Element    xpath://div[contains(@class, 'dropdown')] 
    # Wait Until Page Contains    ตำรวจ (191)
    # Click Element    xpath://*[contains(text(), 'ตำรวจ (191)')]

    Capture Page Screenshot    filename=emergency_selected.png
    Sleep    3s