*** Settings ***
Documentation     Test case สำหรับการเข้าหน้าจัดการบัญชีและเพิ่มเบอร์ติดต่อฉุกเฉิน
Resource          resource.robot

*** Test Cases ***
Add New Emergency Contact Number
    [Documentation]    ทดสอบการล็อกอินและเพิ่มเบอร์โทรศัพท์ใหม่ในหน้าจัดการเบอร์ติดต่อฉุกเฉิน
    Open Browser To Login Page
    Input Username    user12
    Input Password    12345678
    Submit Login
    FirstPage Should Be Open
    Click My Account Menu
    Go To Manage Emergency Contact
    Input New Emergency Contact Name    คุณแม่
    Input New Emergency Contact Phone   0812345678
    Submit Add Contact
    New Contact Should Be Listed        คุณแม่
    [Teardown]    Close Browser