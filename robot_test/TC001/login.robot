*** Settings ***
Documentation     Show SOS Button into Navigation Bar when user login
Resource          resource.robot

*** Test Cases ***
Valid Login
    Open Browser To Login Page
    Input Username    user12
    Input Password    12345678
    Submit Login 
    FirstPage Should Be Open
    [Teardown]    Close Browser