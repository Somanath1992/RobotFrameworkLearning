*** Settings ***
Documentation    To validate the Login form
Library    SeleniumLibrary
Test Teardown    Close Browser
Test Template    Validate UnSuccessful Login

*** Variables ***
${error_msg_login}    css:.alert-danger


*** Test Cases ***    username    password
Invalid username     abc    learning
Invalid password     rahulshettyacademy    learning1
Special Characters     @#!    learning1 
    
*** Keywords ***
Validate UnSuccessful Login
    [Arguments]    ${username}    ${password}
    open the browser with Mortgage payment url
    Fill the login form    ${username}    ${password}
    wait until it checks and display error message
    verify error message is correct

open the browser with Mortgage payment url
    Create Webdriver    Chrome
    Go To    https://rahulshettyacademy.com/loginpagePractise/

Fill the login form
    [Arguments]    ${username}    ${password}
    Input Text    id:username    ${username}
    Input Password    id:password    ${password}
    Click Button    id:signInBtn

wait until it checks and display error message
    Wait Until Element Is Visible    ${error_msg_login}

verify error message is correct
    Element Text Should Be    ${error_msg_login}    Incorrect username/password.
