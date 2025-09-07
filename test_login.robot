*** Settings ***
Documentation   Validate the Login form
Library     SeleniumLibrary

*** Variables ***
${browser}      Chrome
${url}          http://localhost:5173/


*** Test Cases ***
Validate Succesful Login
    Find Navigation Page
    Fill the login Form
    Wait until Dashboard page is loadded

*** Keywords ***    
Find Navigation Page
    Open Browser    ${url}    ${browser} 
    Maximize Browser Window
    Click Element    xpath=//*[@id="root"]/nav/div/a[1]   


Fill the login Form
    Input Text          css=input[placeholder="Username"]     test    
    Input Text          css=input[placeholder="Set password"]     fernando
    Click Button        xpath=//*[@id="root"]/div/div/div/form/button
    Sleep    1S
    
Wait until Dashboard page is loadded
    ${result}=   Get Text       xpath=//*[@id="root"]/nav/div/a
    Log To Console   ${result}
    Should Be Equal As Strings     ${result}     Dashboard


