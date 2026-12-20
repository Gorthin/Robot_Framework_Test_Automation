*** Settings ***
Documentation  These are some web tests
Resource  ../Resources/Web/Common.robot
Resource  ../Resources/Web/AmazonApp.robot
Library  OperatingSystem
Test Setup  Start Manual Dialog Test
Test Teardown  End Manual Dialog Test

# robot -d results/dialogs tests/dialogs.robot

*** Variables ***
${BROWSER} =  chrome
${START_URL} =  https://www.amazon.com
${SEARCH_TERM} =  Ferrari 458

*** Test Cases ***
Logged out user can search for products
    [Tags]  Web  Manual
    ${new_browser} =  Get Selection From User  Which browser?  chrome  ie  firefox    # robotcode: ignore[KeywordNotFound]
    Set Global Variable  ${BROWSER}  ${new_browser}
    AmazonApp.Search for Products

Logged out user can add product to cart
    [Tags]  Web  Manual
    AmazonApp.Search for Products
    Execute Manual Step  Do something manually!  It failed!    # robotcode: ignore[KeywordNotFound]
    AmazonApp.Select Product from Search Results
    Pause Execution    # robotcode: ignore[KeywordNotFound]
    AmazonApp.Add Product to Cart

*** Keywords ***
Start Manual Dialog Test
    ${enabled}=    Get Environment Variable    RUN_MANUAL_DIALOG_TESTS    false
    IF    $enabled.lower() != "true"
        Skip    Set RUN_MANUAL_DIALOG_TESTS=true on an interactive desktop to run this test.
    END
    Import Library    Dialogs
    Common.Begin Web Test

End Manual Dialog Test
    ${browser_ids}=    Get Browser Ids
    IF    $browser_ids
        Close All Browsers
    END