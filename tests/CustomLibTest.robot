*** Settings ***
Documentation    To validate the Login form
Library    SeleniumLibrary
Library    Collections
Library    String
Library    ../CustomLibraries/Shop.py
Test Setup    open the browser with Mortgage payment url
#Test Teardown    Close Browser session
Resource    resource.robot

*** Variables ***
${error_msg_login}    css:.alert-danger
${shop_page_load}    css:.nav-link
${email_text}
@{list_of_products}    Blackberry    Nokia Edge
*** Test Cases ***
Validate Cards display in the Shopping page
    Fill the login form    ${user_name}    ${valid_password}
    wait until Element is located in the page       ${shop_page_load}
    Add Items To Cart And Checkout    ${list_of_products}

*** Keywords ***
Fill the login form
    [Arguments]    ${username}    ${password}
    Input Text    id:username    ${username}
    Input Password    id:password    ${password}
    Click Button    id:signInBtn

wait until Element is located in the page
    [Arguments]    ${element}
    Wait Until Element Is Visible    ${element}


