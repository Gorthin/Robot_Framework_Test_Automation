*** Settings ***
Library  SeleniumLibrary
Resource  ../../libraries/Resources/Web/Chrome.robot

*** Variables ***
${BROWSER} =    chrome
*** Keywords ***
Begin Web Test
    Open Browser For Automation    about:blank    ${BROWSER}
    Maximize Browser Window

End Web Test
    Close All Browsers