*** Settings ***
Documentation     A resource file for TC006.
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

Click My Account Menu
    Wait Until Element Is Visible       xpath://*[contains(text(), 'user12')]    timeout=15s
    Click Element                       xpath://*[contains(text(), 'user12')]
    
    Wait Until Page Contains            บัญชีของฉัน    timeout=10s
    
    Execute Javascript    document.evaluate("//*[contains(text(), 'บัญชีของฉัน')]", document, null, XPathResult.FIRST_ORDERED_NODE_TYPE, null).singleNodeValue.click();
    
Go To Manage Emergency Contact
    Wait Until Page Contains            การจัดการบัญชี            timeout=10s
    Wait Until Element Is Visible       xpath://*[contains(text(), 'จัดการเบอร์ติดต่อฉุกเฉิน')]    timeout=10s
    
    Click Element                       xpath://*[contains(text(), 'จัดการเบอร์ติดต่อฉุกเฉิน')]

Emergency Contact Page Should Be Open
    Wait Until Page Contains            จัดการเบอร์ติดต่อฉุกเฉิน    timeout=20s

Input New Emergency Contact Name
    [Arguments]    ${name}
    Wait Until Element Is Visible       xpath://input[@placeholder='ชื่อเรียก (เช่น พ่อ, กู้ภัยตำบล)']    timeout=10s
    Input Text                          xpath://input[@placeholder='ชื่อเรียก (เช่น พ่อ, กู้ภัยตำบล)']    ${name}

Input New Emergency Contact Phone
    [Arguments]    ${phone}
    Wait Until Element Is Visible       xpath://input[@placeholder='เบอร์โทรศัพท์']    timeout=10s
    Input Text                          xpath://input[@placeholder='เบอร์โทรศัพท์']    ${phone}

Submit Add Contact
   Wait Until Element Is Visible       xpath://button[contains(., 'เพิ่ม')]    timeout=10s
    Click Button                        xpath://button[contains(., 'เพิ่ม')]

New Contact Should Be Listed
    [Arguments]    ${expected_name}
    Wait Until Page Contains            ${expected_name}    timeout=10s
    Capture Page Screenshot             filename=added_contact_success.png
    