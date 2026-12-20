*** Settings ***
Library    SeleniumLibrary

*** Keywords ***
Open Browser For Automation
    [Arguments]    ${url}    ${browser}
    IF    $browser.lower() in ("chrome", "headlesschrome")
        ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    sys, selenium.webdriver
        Call Method    ${options}    add_argument    --headless=new
        Call Method    ${options}    add_argument    --no-sandbox
        Call Method    ${options}    add_argument    --disable-dev-shm-usage
        Call Method    ${options}    add_argument    --disable-gpu
        Call Method    ${options}    add_argument    --window-size=1920,1080
        Open Browser    ${url}    chrome    options=${options}
    ELSE
        Open Browser    ${url}    ${browser}
    END
