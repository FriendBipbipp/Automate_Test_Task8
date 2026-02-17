*** Settings ***
Documentation     A test suite for SOS Emergency call 
Resource          resource.robot

*** Test Cases ***
Valid Login And Open SOS Page
    Open Browser To Login Page
    Input Username    user12
    Input Password    12345678
    Submit Login
    FirstPage Should Be Open
    Click SOS Button
    SOS Page Should Be Open
    [Teardown]    Close Browser