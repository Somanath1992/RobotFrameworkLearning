*** Settings ***
Documentation    To validate the Login form
Library    SeleniumLibrary
Test Teardown    Close Browser

*** Test Cases ***
Validate UnSuccessful Login
    open the browser with Mortgage payment url
    Fill the login form
    wait until it checks and display error message
    verify error message is correct
    
*** Variables ***
${error_msg_login}    css:.alert-danger

*** Keywords ***
open the browser with Mortgage payment url
    Create Webdriver    Chrome
    Go To    https://rahulshettyacademy.com/loginpagePractise/
Fill the login form
    Input Text    id:username    rahulshettyacademy
    Input Password    id:password    learning1
    Click Button    id:signInBtn
wait until it checks and display error message
    Wait Until Element Is Visible    ${error_msg_login}
verify error message is correct
    Element Text Should Be    ${error_msg_login}    Incorrect username/password.
