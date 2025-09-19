*** Settings ***
Documentation    All the page objects and keywords of shop page
Library    SeleniumLibrary
Library    Collections


*** Keywords ***
Verify items in the Checkout Page and proceed
    Click Element    css:button.btn-success
