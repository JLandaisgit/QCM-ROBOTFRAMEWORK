# Fichier pour tester la connexion aux services Zup2Co
*** Settings ***
Library    SeleniumLibrary
Library    Screenshot
Library    DateTime
Library    String
Library    OperatingSystem
Test Teardown    Fermeture navigateur

#Cas de test brut : chaque action est codée en direct dans le cas de test.

*** Keywords ***
Fermeture navigateur
    [Documentation]    Fait une capture d'ecran, Deconnecte l'utilisateur et Ferme le navigateur après l'exécution des tests
    ${timestamp}=    Get Current Date    result_format=%Y%m%d_%H%M%S
    ${CHEMIN_CAPTURE}    Set Variable    ${CURDIR}/screenshots/${SUITE_NAME}_${TEST_NAME}_${timestamp}.png
    Sleep     1s
    Capture Page Screenshot    ${CHEMIN_CAPTURE}     
    Click Element    xpath=//*[@id="root"]/section/div[3]/div[2]/div/div
    Close Browser

Déplacer Et Renommer Le Log
    ${log_file}    Set Variable    geckodriver.log
    ${exists}      File Should Exist    ${log_file}

    ${timestamp}   Get Current Date    result_format=%Y%m%d_%H%M%S
    ${new_name}    Set Variable    geckodriver_${timestamp}.log
    ${destination}    Set Variable    logs/${new_name}

    Move File    ${log_file}    ${destination}
    Log    Fichier déplacé vers ${destination}

    


Test Connexion_Admin
    [Documentation]    Test de la connexion en tant qu'administrateur
    [Tags]    connexion    admin
    Open browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window
    Input Text    id=emailLoginForm_email    ${USERNAME}
    Input Text    id=emailLoginForm_password        ${PASSWORD}
    Click Button    xpath=//button[text()="S'identifier"]
    Sleep    10s
    # Vérifier la connexion réussie
    
    ${current_url}=    Get Location
    Should Be Equal As Strings    ${current_url}    https://zupdeco-preprod-5qvv9.ondigitalocean.app/

    [Teardown]    Fermeture navigateur

*** Variables ***
# LOGIN_URL = URL de connexion
# BROWSER = Navigateur utilisé pour les tests
# USERNAME = Nom d'utilisateur pour la connexion
# PASSWORD = Mot de passe pour la connexion
${LOGIN_URL}    https://zupdeco-preprod-5qvv9.ondigitalocean.app
${BROWSER}    Firefox
${USERNAME}    zupdeco.org@yopmail.com
${PASSWORD}    Zupdeco2024*
${SEANCE_PROG}    "HomeClass"
${SEANCE_TYPE}    "Individuel"
${SEANCE_TUTEUR}    Zineb Belfous
${SEANCE_ELEVE}    hedi erray
${SEANCE_STATUT}    "Programmée"
${SEANCE_LIEU}    "Domicile" 
${SEANCE_RECUR}    "Une seule fois"
${DISPO_VACANCES}    "Oui"


*** Test Cases ***
Test Creation_Seance_Manuel
    [Documentation]    Test de la création d'une séance manuelle
    [Tags]    creation_seance    manuel

    # Vérification de l'accès au site
    Test Connexion_Admin

    # Ouvrir le navigateur et se connecter
    Open browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window
    Input Text    id=emailLoginForm_email    ${USERNAME}
    Input Text    id=emailLoginForm_password        ${PASSWORD}
    Click Button    xpath=//button[text()="S'identifier"]
    Sleep    2s

    # Clic bouton "Tutorat"
    Click Element    xpath=//div[@data-tooltip="Tutorat"]
    
    Sleep    2s
    # Clic bouton "Seances"
    Click Element    xpath=//a[@data-tooltip="Séances"]
    Sleep    2s

    # Clic bouton "Nouvelle séance"
    Click Element    xpath=//button[contains(@class, "new-session-button")]
    Sleep    2s
    # Vérifier que l'URL est correcte
    ${current_url}=    Get Location
    Should Be Equal As Strings    ${current_url}    https://zupdeco-preprod-5qvv9.ondigitalocean.app/internal-system/tutoring/sessions
    

    # Selection catégorrie de la séance "Tutorat"
    Click Element    xpath=//button[contains(@class, "selection-button") and contains(text(), "Tutorat")]
    Sleep    2s

    #Type de séance
    #Click Element    xpath=//div[contains(@class, "ant-select-item-option-content") and text()=${SEANCE_TYPE}]
    Click Element    xpath=//div[@class="ant-form-item-control-input-content"]//div[@id="sessionType"]//button[contains(text(), ${SEANCE_TYPE})]
    Sleep    2s

    # Saisie des informations de la séance
    #Programme
    Click Element    xpath=//button[contains(@class, "selection-button") and contains(text(), "HomeClass")]
    Sleep    2s

    #Tuteur
    ${TUTEUR}=    Get Substring    ${SEANCE_TUTEUR}    0    4
    Input Text    xpath=//input[@role="combobox" and @id="tutors_0_fullName"]   ${TUTEUR}
    Wait Until Element Is Visible    xpath=//div[@class='ant-select-item-option-content' and contains(normalize-space(.), '${SEANCE_TUTEUR}')]    timeout=10s
    Click Element    xpath=//div[contains(@class, "ant-select-item-option-content") and contains(normalize-space(.), '${SEANCE_TUTEUR}')]
    Sleep    2s
    

    #Élève
    ${ELEVE}=    Get Substring    ${SEANCE_ELEVE}    0    4
    Input Text    xpath=//*[@id='students_0_fullName']    ${ELEVE}
    Wait Until Element Is Visible    xpath=//div[contains(@class, "ant-select-item-option-content") and contains(normalize-space(.), '${SEANCE_ELEVE}')]    timeout=10s
    Click Element    xpath=//div[contains(@class, "ant-select-item-option-content") and contains(normalize-space(.), '${SEANCE_ELEVE}')] 
    Sleep    2s

    #Date et heure
    ${SEANCE_DATE}=    Get Current Date    result_format=%d
    Log    Date du jour : ${SEANCE_DATE}

    # Ouvrir le calendrier
    Execute JavaScript    document.querySelector('input[placeholder="Sélectionner une date"]').scrollIntoView({block: "center"})
    Click Element    xpath=//div[@class="ant-picker-input" and .//input[@id='day']]

    # Attendre que le calendrier soit visible
    Wait Until Element Is Visible    xpath=//div[contains(@class, "ant-picker-dropdown")]    timeout=5s

    # Sélectionner la date du jour dans le calendrier
    Click Element    xpath=//a[contains(@class, 'ant-picker-today-btn') and text()="Aujourd'hui"]
    
    # Sélectionner l'heure de début
    ${HEURE}         Get Current Date    result_format=%H
    ${HEURE_INT}     Convert To Integer    ${HEURE}
    ${HEURE_DEB}     Evaluate    ${HEURE_INT} + 1
    Click Element    xpath=//input[@id='startingTime']
    Click Element    xpath=//div[contains(@class, "ant-picker-time-panel-cell-inner") and text()=${HEURE_DEB}]
    Click Element    xpath=//div[text()="00"]
    Click Element    xpath=//button[contains(@class, "ant-btn") and contains(@class, "ant-btn-primary") and contains(@class, "ant-btn-sm") and .//span[text()="OK"]]
    Sleep    1s

    # Sélectionner l'heure de fin
    ${HEURE_FIN}     Evaluate    ${HEURE_INT} + 2
    Click Element    id=endingTime
    Click Element    xpath=/html/body/div[4]/div/div/div/div/div[1]/div/ul[1]
    Click Element    xpath=/html/body/div[4]/div/div/div/div/div[1]/div/ul[2]/li[1]
    Click Element    xpath=/html/body/div[4]/div/div/div/div/div[2]/ul/li
    Sleep    1s

    # Récurence
    Click Element    id=recurrence_recurrenceName
    Click Element    xpath=//div[@class="ant-select-item-option-content" and text()=${SEANCE_RECUR}]
    
   
    #Vacances
    IF    ${DISPO_VACANCES} == "Oui"
        Click Element    xpath=//input[@id='scheduleDuringHolidays']        
    END

    #Cliquer sur "Ajouter"
    Click Element    xpath=//div[contains(@class, "hp-d-flex") and contains(@class, "hp-justify-content-end")]/button[contains(text(), "Ajouter")]

    # Femeture navigateur (y compris en cas d'erreur)
    Sleep    2s
    [Teardown]    Fermeture navigateur