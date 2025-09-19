*** Settings ***
Documentation    All the page objects and keywords of shop page
Library    SeleniumLibrary
Library    Collections

*** Variables ***
${shop_page_load}    css:.nav-link
*** Keywords ***
wait until Element is located in the page
    Wait Until Element Is Visible    ${shop_page_load}

Verify Card titles in the Shop Page
    ${expected_items}=    Create List    iphone X    Samsung Note 8    Nokia Edge    Blackberry
    ${elements_list}=    Get Webelements    xpath=//h4[@class='card-title']
    ${actual_items}=    Create List
    FOR    ${element}    IN    @{elements_list}
          Log    ${element.text}
          Append To List    ${actual_items}    ${element.text}
    END
    Lists Should Be Equal    ${expected_items}    ${actual_items}