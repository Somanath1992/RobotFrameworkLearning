*** Settings ***
Documentation    To validate the Login form
Library    SeleniumLibrary
Library    Collections
Library    String
Test Setup    open the browser with url    Edge
#Test Teardown    Close Browser session
Resource    resource.robot

*** Variables ***
${error_msg_login}    css:.alert-danger
${shop_page_load}    css:.nav-link
${email_text}
*** Test Cases ***
Validate UnSuccessful Login
    Fill the login form    ${user_name}    ${invalid_password}
    wait until Element is located in the page    ${error_msg_login}
    verify error message is correct

Validate Cards display in the Shopping page
    Fill the login form    ${user_name}    ${valid_password}
    wait until Element is located in the page       ${shop_page_load}
    Verify Card titles in the Shop Page
    Select the Card    Blackberry

Select the Form and navigate to Child Window
    Fill the Login Details and Select User Option

Validate Child Window Functionality
    Select the link of Child window
    Verify the user is Switch to Child window
    Grab the Email id in the Child window
    Switch to Parent window and enter the Email

*** Keywords ***
Fill the login form
    [Arguments]    ${username}    ${password}
    Input Text    id:username    ${username}
    Input Password    id:password    ${password}
    Click Button    id:signInBtn

wait until Element is located in the page
    [Arguments]    ${element}
    Wait Until Element Is Visible    ${element}

verify error message is correct
    Element Text Should Be    ${error_msg_login}    Incorrect username/password.

Verify Card titles in the Shop Page
    ${expected_items}=    Create List    iphone X    Samsung Note 8    Nokia Edge    Blackberry
    ${elements_list}=    Get Webelements    xpath=//h4[@class='card-title']
    ${actual_items}=    Create List    
    FOR    ${element}    IN    @{elements_list}
          Log    ${element.text}
          Append To List    ${actual_items}    ${element.text}
    END
    Lists Should Be Equal    ${expected_items}    ${actual_items}
    
Select the Card 
    [Arguments]    ${card_name}
    ${elements_list}=    Get Webelements    xpath=//h4[@class='card-title']
    ${index}=    Set Variable    1
    FOR    ${element}    IN    @{elements_list}
        Exit For Loop If    '${card_name}' == '${element.text}'
          ${index}=    Evaluate    ${index} + 1
    END
    Click Button    xpath=(//div[@class='card-footer'])[${index}]/button

Fill the Login Details and Select User Option
    Input Text    id:username    rahulshettyacademy
    Input Password    id:password    learning
    Click Element    xpath=//input[@value='user']/following::span[@class='checkmark']
    Wait Until Element Is Visible    xpath=//div[@class='modal-content']    
    Click Element    id:okayBtn
    Wait Until Element Is Not Visible        xpath=//div[@class='modal-content']
    Select From List By Value    css:select.form-control    teach
    Select Checkbox    id:terms
    Checkbox Should Be Selected    id:terms

Select the link of Child window
    Click Element    xpath=//a[contains(text(),'Free Access')]

Verify the user is Switch to Child window
    Switch Window    NEW
    Title Should Be    RS Academy

Grab the Email id in the Child window
    ${para_text}=    Get Text    css:p.red
    @{split_para}=    Split String    ${para_text}    at
    ${right_para}=    Get From List    ${split_para}    1
    @{split_right_para}=    Split String    ${right_para}
    ${email_text}=    Get From List    ${split_right_para}    0
    Set Global Variable    ${email_text}
    Log    ${email_text}
    
Switch to Parent window and enter the Email
    Switch Window    MAIN
    Title Should Be    LoginPage Practise | Rahul Shetty Academy
    Input Text    id:username    ${email_text}

    
    

    

