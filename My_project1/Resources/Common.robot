*** Settings ***
Library  SeleniumLibrary
Library  BuiltIn
Library  String
Library  Process
Resource    ../Data/InputData.robot
Resource    ../../libraries/Resources/Web/Chrome.robot

*** Variables ***

*** Keywords ***
Begin Web Test
    Open Browser For Automation    about:blank    ${BROWSER}
    maximize browser window
    sleep   1

End Web Test
    close all browsers