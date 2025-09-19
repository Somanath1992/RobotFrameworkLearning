*** Settings ***
Documentation   Common Reusable Keywords Required for BankSystem Application
Library     FlaUILibrary

*** Variables ***
${application_exe_path}     C:\\Users\\<folder_name>\\Downloads\\FlaUIPractice-master\\FlaUIPractice\\BankSystem\\bin\\Release\\BankSystem.exe


*** Keywords ***
Launch BankSystem Application
    Launch Application    ${application_exe_path}

Close BankSystem Application
    Click    //Button[@Name='Exit']
    Click    //Button[@Name='Yes']

Navigate to Registration Page
    Click    //Button[@AutomationId='button1']
