*** Settings ***
Documentation   Validate Register form
Library     SeleniumLibrary

*** Variables ***
${browser}      Chrome
${url}          http://localhost:5173/


*** Test Cases ***
Validate Succesful Register
    Open browser and register button
    Fill the Register Form
    Wait until sucessfull register

*** Keywords ***    
Open browser and register button
    Open Browser    ${url}    ${browser} 
    Maximize Browser Window
    Click Element    xpath=//*[@id="root"]/nav/div/a[2]
    Sleep    2S


Fill the Register Form
    Input Text          css=input[placeholder="Username"]     Emiliano1  
    Input Text          css=input[placeholder="Email address"]     emialiano1@hotmail.com
    Input Text          css=input[placeholder="Set password"]     Emiliano
    Click Button        xpath=//*[@id="root"]/div/div/div/form/button
    Sleep    2S
    
Wait until sucessfull register
    ${result}=   Get Text       xpath=//*[@id="root"]/div/div/div/form/div[4]
    Log To Console   ${result}
    Should Be Equal As Strings     ${result}     Registration Successful