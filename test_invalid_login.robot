*** Settings ***
Documentation   No Login form
Library     SeleniumLibrary

*** Variables ***
${browser}      Chrome
${url}          http://localhost:5173/


*** Test Cases ***
Validate Unsuccesful Login
    Find Navigation Page
    Fill the login Form
    Wait until invalid user

*** Keywords ***    
Find Navigation Page
    Open Browser    ${url}    ${browser} 
    Maximize Browser Window
    Click Element    xpath=//*[@id="root"]/nav/div/a[1]     


Fill the login Form
    Input Text          css=input[placeholder="Username"]     invalid_user    
    Input Text          css=input[placeholder="Set password"]     invalid_user
    Click Button        xpath=//*[@id="root"]/div/div/div/form/button
    Sleep    1S
    
Wait until invalid user
    ${result}=   Get Text       xpath=//*[@id="root"]/div/div/div/form/div[3]
    Log To Console   ${result}
    Should Be Equal As Strings     ${result}     Invalid credentials


