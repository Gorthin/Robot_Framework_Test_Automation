*** Settings ***
Library  SeleniumLibrary
Resource  ../../libraries/Resources/Web/Chrome.robot

*** Variables ***
${BROWSER} =    chrome

*** Keywords ***
Begin Web Test
    set selenium timeout  30 seconds
    Open Browser For Automation    about:blank    ${BROWSER}    options=add_argument("--headless")

End Web Test
    Close Browser
