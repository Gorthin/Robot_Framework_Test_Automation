*** Settings ***
Library  SeleniumLibrary
Resource  ../../../libraries/Resources/Web/Chrome.robot

*** Variables ***
${BROWSER} =    chrome

*** Keywords ***
Begin Web Test
    Open Browser For Automation    about:blank    ${BROWSER}
    maximize browser window

End Web Test
    close all browsers