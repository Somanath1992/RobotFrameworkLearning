*** Settings ***
Library     FlaUILibrary
Library     Registration.py
Resource    bank_system_resource.robot
Resource    Registration_page.robot
Library     BuiltIn
Test Setup  Launch BankSystem Application
Test Teardown   Close BankSystem Application

*** Test Cases ***
Open Bank System Application and Fill Registration Details
    Navigate to Registration Page
    Fill the user registration details
    Verify Confirmation Pop Up is Seen

print table data
    ${data}     Get Text From Textbox  //Edit[@Name='Log Row 0']
    Log To Console    ${data}







