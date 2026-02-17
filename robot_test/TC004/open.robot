*** Settings ***
Documentation     Test case สำหรับการเข้าไปจัดการเบอร์ติดต่อฉุกเฉินผ่านเมนูบัญชีของฉัน
Resource          resource.robot

*** Test Cases ***
Navigate To Manage Emergency Contact
    Open Browser To Login Page
    Input Username    user12
    Input Password    12345678
    Submit Login
    FirstPage Should Be Open
    Click My Account Menu
    Emergency Contact Management Should Be Displayed
    [Teardown]    Close Browser