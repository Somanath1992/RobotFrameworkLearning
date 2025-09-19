*** Settings ***
Documentation    All the page objects and keywords of shop page
Library    SeleniumLibrary
Library    Collections

*** Variables ***

*** Keywords ***
Enter the Country and select the terms
    [Arguments]    ${country_name}
    Input Text    country    ${country_name}
    Wait Until Element Is Visible    xpath=//a[text()='${country_name}']    10s
    Click Element    xpath=//a[text()='${country_name}']
    Sleep    2
    Click Element    xpath=//label[@for='checkbox2']


Purchase the Product and Confirm the Purchase
    Click Element    css:input.btn-success
    Element Should Be Visible    css:div.alert-success
    Page Should Contain    Success!