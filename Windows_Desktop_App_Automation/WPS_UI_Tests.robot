*** Settings ***
Library     FlaUILibrary



*** Test Cases ***
Open HP Wolf Security Console
    Launch Application  C:\\Program Files\\HP\\HP Client Security Manager\\HP.ClientSecurityManager.exe
    Sleep    10s
    #Focus    //Window[@Name='HP Wolf Security']
    #Click    //Window[@Name='HP Wolf Security']//Button[@Name='Expand or Collapse menu']


