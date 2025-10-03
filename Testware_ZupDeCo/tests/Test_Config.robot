*** Settings ***
Library    SeleniumLibrary

# Ce cas de test permet de vérifier la configuration du Testware.
# Il permet d'ouvrir un navigateur, d'afficher une page de recherhe, et de fermer le navigateur.

*** Test Cases ***
Test Config Chrome
    [Documentation]    Test configuration settings for SeleniumLibrary
    [Tags]    test config

    # Open a browser with a specific configuration
    Open Browser    https://www.google.com/    Chrome
    Set Selenium Implicit Wait    10 seconds

    # Verify the browser is opened with the correct URL
    ${current_url}=    Get Location
    Should Be Equal As Strings    ${current_url}    https://www.google.com/

    # Close the browser
    Close Browser

Test Config Firefox
    [Documentation]    Test configuration settings for SeleniumLibrary
    [Tags]    test config

    # Open a browser with a specific configuration
    Open Browser    https://www.google.com/    Firefox
    Set Selenium Implicit Wait    10 seconds

    # Verify the browser is opened with the correct URL
    ${current_url}=    Get Location
    Should Be Equal As Strings    ${current_url}    https://www.google.com/

    # Close the browser
    Close Browser