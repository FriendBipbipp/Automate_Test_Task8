*** Settings ***
Documentation     A resource file for TC001.
Library           SeleniumLibrary

*** Variables ***
${SERVER}         csse0269.cpkku.com
${BROWSER}        chrome
${DELAY}          0.5
${VALID USER}     demo
${VALID PASSWORD}    mode

# 2. ใส่ https:// ไว้ข้างหน้า และเอาเครื่องหมาย / ออกจากระหว่างตัวแปร (เพราะ SERVER ไม่มี / แล้ว)
${REGISTER URL}   https://${SERVER}/register
${LOGIN URL}      https://${SERVER}/login
${SUCCESS URL}    https://${SERVER}/Success.html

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
    Capture Page Screenshot    filename=login_success.png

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