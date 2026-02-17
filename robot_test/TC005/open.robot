*** Settings ***
Documentation     Test case สำหรับเข้าหน้าจัดการเบอร์ติดต่อฉุกเฉิน
Resource          resource.robot

*** Test Cases ***
Navigate To Emergency Contact Management Page
    Open Browser To Login Page
    Input Username    user12
    Input Password    12345678
    Submit Login
    FirstPage Should Be Open
    Click My Account Menu
    Go To Manage Emergency Contact
    Emergency Contact Page Should Be Open
    [Teardown]    Close Browser