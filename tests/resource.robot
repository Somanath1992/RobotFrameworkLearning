*** Settings ***
Documentation    A resource file with reusable keywords and variables.
...    The system specific keywords created here from our own
...    domain specific language.They utilize keywords provided by the imported
...     SeleniumLibrary
Library    SeleniumLibrary

*** Variables ***
${user_name}    rahulshettyacademy
${invalid_password}    learning1
${valid_password}    learning
${url}    https://rahulshettyacademy.com/loginpagePractise/
*** Keywords ***
open the browser with Mortgage payment url
     ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
    Call Method    ${options}    add_experimental_option    debuggerAddress    127.0.0.1:9222
    Create Webdriver    Chrome    options=${options}
    Go To    ${url}

# to work for cross browser testing
open the browser with url
    [Arguments]    ${browser_name}
    Create Webdriver    ${browser_name}
    Go To    ${url}
       
Close Browser session
    Close Browser