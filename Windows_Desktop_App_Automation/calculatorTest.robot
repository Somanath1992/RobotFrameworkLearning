*** Settings ***
Library    FlaUILibrary
Library     BuiltIn
Library     String
Library    Process

*** Variables ***
${expected_result}  12

*** Test Cases ***
Calculate Sum in Windows Calculator
    Launch Application    calc.exe
    Sleep    2s
    Click    //Button[@AutomationId='num5Button']
    Click    //Button[@AutomationId='plusButton']
    Click    //Button[@AutomationId='num7Button']
    Click    //Button[@AutomationId='equalButton']
    ${TEXT}    Get Name From Element    //Text[@AutomationId='CalculatorResults']
    ${RESULT}    Replace String    ${TEXT}    Display is     ${EMPTY}
    ${RESULT}   Strip String    ${RESULT}
    Log To Console    The result is: ${RESULT}
    ${acutal_result}=   Convert To Number   ${RESULT}
    Should Be Equal As Numbers    ${acutal_result}    ${expected_result}
    Click    //Button[@AutomationId='Close']