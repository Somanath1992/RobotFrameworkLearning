*** Settings ***
Documentation    To validate the Login form
Library    SeleniumLibrary
Library    DataDriver    file=resources/data.csv    encoding=utf_8    dialect=unix
Test Teardown    Close Browser
Test Template    Validate UnSuccessful Login

*** Keywords ***
Validate UnSuccessful Login
    [Arguments]    ${username}    ${password}
    open the browser with Mortgage payment url
    Fill the login form    ${username}    ${password}
    wait until it checks and display error message
    verify error message is correct
    
*** Variables ***
${error_msg_login}    css:.alert-danger

*** Test Cases ***
Login with user ${username} and password ${password}    xyz    abcd

*** Keywords ***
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
