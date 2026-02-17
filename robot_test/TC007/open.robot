*** Settings ***
Documentation     Test case สำหรับการเข้าหน้าจัดการบัญชีและลบเบอร์ติดต่อฉุกเฉิน
Resource          resource.robot

*** Test Cases ***
Delete Emergency Contact Number
    [Documentation]    ทดสอบการลบเบอร์โทรศัพท์ติดต่อฉุกเฉิน
    Open Browser To Login Page          # ขั้นตอนที่ 1-2
    Input Username    user12           # ขั้นตอนที่ 3 (เปลี่ยนตามชื่อจริง)
    Input Password    12345678     # ขั้นตอนที่ 3
    Submit Login
    FirstPage Should Be Open
    Click My Account Menu
    Go To Manage Emergency Contact
    Delete Emergency Contact    คุณแม่
    Confirm Deletion
    [Teardown]    Close Browser