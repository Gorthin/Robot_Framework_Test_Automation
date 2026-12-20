*** Settings ***
Documentation     This .robot file is a suite
...
...               Keywords are imported from the resource file
Resource          ../Resources/keywords.resource
Library           DateTime


*** Test Cases ***
Simple Test Case
    [Documentation]    Shows some assertion keywords
    Should Be Title Case    Robot Framework
    Should Be Equal    Text123    Text123
    Should Be True    5 + 5 == 10

Test with Keywords
    Store Text    Hail Our Robot
    Add Text To Stored Text     Overlords!
    Verify Stored Text Length    25
    ${current_text}=    Get Stored Text
    Should Be Equal    ${current_text}    Hail Our Robot Overlords!

Test for the current year
    [Documentation]    Verifies that the current date reports the current year.
    ${date}=    Get Current Date    result_format=datetime
    Log    ${date}
    ${current_year}=    Get Current Date    result_format=%Y
    Should Be Equal As Strings    ${date.year}    ${current_year}

Test Case that fails
    Check Correct Greeting    Hail Our Robot Overlords!
    Run Keyword And Expect Error
    ...    Sorry. But that was the wrong answer*
    ...    Check Correct Greeting    Hello World!
