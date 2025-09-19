*** Settings ***
Documentation    All the page objects and keywords of login page
Library    SeleniumLibrary

*** Variables ***
${error_msg_login}    css:.alert-danger
*** Keywords ***
Fill the login form
    [Arguments]    ${username}    ${password}
    Input Text    id:username    ${username}
    Input Password    id:password    ${password}
    Click Button    id:signInBtn

wait until Element is located in the page
     Wait Until Element Is Visible    ${error_msg_login}

verify error message is correct
    Element Text Should Be    ${error_msg_login}    Incorrect username/password.

Fill the Login Details and Login Form
    Input Text    id:username    rahulshettyacademy
    Input Password    id:password    learning
    Click Element    xpath=//input[@value='user']/following::span[@class='checkmark']
    Wait Until Element Is Visible    xpath=//div[@class='modal-content']
    Click Element    id:okayBtn
    Wait Until Element Is Not Visible        xpath=//div[@class='modal-content']
    Select From List By Value    css:select.form-control    teach
    Select Checkbox    id:terms
    Checkbox Should Be Selected    id:terms
