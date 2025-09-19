*** Settings ***
Documentation   Common Reusable Keywords for Registration Page of BankSystem Application
Library     FlaUILibrary

*** Variables ***
${country_name}     India
${first_name}
*** Keywords ***
Fill the user registration details
    Set Text To Textbox    //Edit[@AutomationId='InFName']    Somanath
    Set Text To Textbox    //Edit[@AutomationId='InLName']    Jadhav
    Click   //ComboBox[@AutomationId='InAge']//Button[@Name='Open']
    Click    //ListItem[@Name='33']
    Click   //ComboBox[@AutomationId='InCountry']//Button[@Name='Open']
    Select ComboBox Item By Name    //ComboBox[@AutomationId='InCountry']    ${country_name}
    Set Text To Textbox    //Edit[@AutomationId='InPhone']    8788337307
    Set Text To Textbox    //Edit[@AutomationId='InEmail']    spj@spj.com
    Set Text To Textbox    //Edit[@AutomationId='InPass']    Hello@123
    Set Text To Textbox    //Edit[@AutomationId='InCard']    8788337307
    Set Checkbox State    //CheckBox[@AutomationId='VipCheck']    ${True}
    Click    //Button[@AutomationId='button1']
Verify Confirmation Pop Up is Seen
    Element Should Exist    //Window[@Name='Congratulations']
    ${pop_up_msg}   Get Text From Textbox    //Text[@AutomationId='65535']
    Should Be Equal    ${pop_up_msg}    You Have Been Registered Successfully You Can Login Now!
    Log To Console    ${pop_up_msg}
    Click   //Button[@Name='OK']
