*** Settings ***
Documentation     Test case for Emergency contact selected
Resource          resource.robot

*** Test Cases ***
Valid Login And Select Emergency Call
    Open Browser To Login Page
    Input Username    user12
    Input Password    12345678
    Submit Login
    FirstPage Should Be Open
    Click SOS Button
    SOS Page Should Be Open
    Select Emergency Number
    [Teardown]    Close Browser