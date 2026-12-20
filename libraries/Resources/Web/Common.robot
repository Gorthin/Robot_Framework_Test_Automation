*** Settings ***
Library  SeleniumLibrary
Resource  ./Chrome.robot

*** Variables ***
${BROWSER} =    chrome
*** Keywords ***
Begin Web Test
    Open Browser For Automation    about:blank    ${BROWSER}
    # Maximize Browser Window

End Web Test
    Close Browser