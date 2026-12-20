*** Settings ***
Documentation  This is some basic info about the whole suite
Library  SeleniumLibrary
Resource  ../../libraries/Resources/Web/Chrome.robot

*** Variables ***
${BROWSER} =  chrome

*** Test Cases ***
User must sign in to check out
    [Documentation]  This is some basic info about the test
    [Tags]  Smoke
    Open Browser For Automation    http://www.amazon.com    ${BROWSER}
    Close Browser

*** Keywords ***
