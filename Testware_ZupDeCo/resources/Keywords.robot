*** Settings ***
Library    SeleniumLibrary
Library    Screenshot
Library    DateTime
Library    String
Library    OperatingSystem
Resource    ../resources/Variables.robot

*** Keywords ***
Fermeture navigateur
    [Documentation]    Fait une capture d'ecran, Deconnecte l'utilisateur et Ferme le navigateur après l'exécution des tests
    ${timestamp}=    Get Current Date    result_format=%Y%m%d_%H%M%S
    ${CHEMIN_CAPTURE}    Set Variable    ${CURDIR}/screenshots/${SUITE_NAME}_${TEST_NAME}_${timestamp}.png
    Sleep     1s
    Capture Page Screenshot    ${CHEMIN_CAPTURE}     
    Click Element    xpath=//*[@id="root"]/section/div[3]/div[2]/div/div
    Close Browser

Déplacer Et Renommer Le Log Firefox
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
    Input Text    id=emailLoginForm_email    ${USERNAME}
    Input Text    id=emailLoginForm_password        ${PASSWORD}
    Click Button    xpath=//button[text()="S'identifier"]
    Sleep    10s

    # Vérifier la connexion réussie
    ${current_url}=    Get Location
    Should Be Equal As Strings    ${current_url}    https://zupdeco-preprod-5qvv9.ondigitalocean.app/
    [Teardown]    Fermeture navigateur

Ouvrir le navigateur et se connecter
    Open browser    ${LOGIN_URL}    ${BROWSER}
    Maximize Browser Window
    Input Text    id=emailLoginForm_email    ${USERNAME}
    Input Text    id=emailLoginForm_password        ${PASSWORD}
    Click Button    xpath=//button[text()="S'identifier"]
    Sleep    ${TIMER}

Clic bouton "Tutorat"
    Click Element    xpath=//div[@data-tooltip="Tutorat"]
    Sleep    ${TIMER}

Clic bouton "Seances"
    Click Element    xpath=//a[@data-tooltip="Séances"]
    Sleep    ${TIMER}

Clic bouton "Nouvelle séance"
    Click Element    xpath=//button[contains(@class, "new-session-button")]
    Sleep    ${TIMER}
    # Vérifier que l'URL est correcte
    ${current_url}=    Get Location
    Should Be Equal As Strings    ${current_url}    https://zupdeco-preprod-5qvv9.ondigitalocean.app/internal-system/tutoring/sessions

Choix du Programme
    Click Element    xpath=//div[@class="ant-select-selector" and .//input[@id="program"]]
    Wait Until Element Is Visible    xpath=//div[contains(@class, "ant-select-item-option-content") and text()=${SEANCE_PROG}]    timeout=5s
    Click Element    xpath=//div[contains(@class, "ant-select-item-option-content") and text()=${SEANCE_PROG}]

Choix Type de séance
    Click Element    xpath=//div[@class="ant-select-selector" and .//input[@id="sessionType"]]
    Wait Until Element Is Visible    xpath=//div[contains(@class, "ant-select-item-option-content") and text()=${SEANCE_TYPE}]    timeout=5s
    Click Element    xpath=//div[contains(@class, "ant-select-item-option-content") and text()=${SEANCE_TYPE}]

Saisie Tuteur
    ${TUTEUR}=    Get Substring    ${SEANCE_TUTEUR}    0    4
    Input Text    xpath=//*[@id='tutors_0_fullName']    ${TUTEUR}
    Wait Until Element Is Visible    xpath=//div[@class='ant-select-item-option-content' and contains(normalize-space(.), '${SEANCE_TUTEUR}')]    timeout=10s
    Click Element    xpath=//div[@class='ant-select-item-option-content' and contains(normalize-space(.), '${SEANCE_TUTEUR}')]

Saisie Eleve
    ${ELEVE}=    Get Substring    ${SEANCE_ELEVE}    0    4
    Input Text    xpath=//*[@id='students_0_fullName']    ${ELEVE}
    Wait Until Element Is Visible    xpath=//div[@class='ant-select-item-option-content' and contains(normalize-space(.), '${SEANCE_ELEVE}')]    timeout=10s
    Click Element    xpath=//div[@class='ant-select-item-option-content' and contains(normalize-space(.), '${SEANCE_ELEVE}')]

Choix Statut
    Click Element    xpath=//div[@class="ant-select-selector" and .//input[@id="status"]]
    Wait Until Element Is Visible    xpath=//div[contains(@class, "ant-select-item-option-content") and text()=${SEANCE_STATUT}]    timeout=5s
    Click Element    xpath=//div[contains(@class, "ant-select-item-option-content") and text()=${SEANCE_STATUT}]

Choix Lieu
    Click Element    xpath=//div[@class="ant-select-selector" and .//input[@id='placeOrRoom']]
    Wait Until Element Is Visible    xpath=//div[contains(@class, "ant-select-item-option-content") and text()=${SEANCE_LIEU}]    timeout=5s
    Click Element    xpath=//div[contains(@class, "ant-select-item-option-content") and text()=${SEANCE_LIEU}]
    Sleep    ${TIMER}

Choix Date et heure début
    ${SEANCE_DATE}=    Get Current Date    result_format=%d
    Log    Date du jour : ${SEANCE_DATE}

    # Ouvrir le calendrier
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
    Click Element    xpath=//div[contains(@class, "ant-picker-time-panel-cell-inner") and text()="00"]
    Click Element    xpath=//button[contains(@class, "ant-btn") and contains(@class, "ant-btn-primary") and contains(@class, "ant-btn-sm") and .//span[text()="OK"]]
    Sleep    ${TIMER}

Choix Date et heure fin
    ${SEANCE_DATE}=    Get Current Date    result_format=%d
    Log    Date du jour : ${SEANCE_DATE}

    # Ouvrir le calendrier
    Click Element    xpath=//div[@class="ant-picker-input" and .//input[@id='day']]

    # Attendre que le calendrier soit visible
    Wait Until Element Is Visible    xpath=//div[contains(@class, "ant-picker-dropdown")]    timeout=5s

    # Sélectionner la date du jour dans le calendrier
    Click Element    xpath=//a[contains(@class, 'ant-picker-today-btn') and text()="Aujourd'hui"]
    # Sélectionner l'heure de fin
    ${HEURE}         Get Current Date    result_format=%H
    ${HEURE_INT}     Convert To Integer    ${HEURE}
    ${HEURE_FIN}     Evaluate    ${HEURE_INT} + 2
    
    Click Element    xpath=//input[@id='endingTime']
    #Wait Until Element Is Visible    xpath=//div[contains(@class, 'ant-picker-dropdown')]    timeout=5s
    Click Element    xpath=//ul[contains(@class, 'ant-picker-time-panel-column')]//div[@class='ant-picker-time-panel-cell-inner' and text()=${HEURE_FIN} ]
    Click Element    xpath=//div[contains(@class, "ant-picker-time-panel-cell-inner") and text()="00"]
    Click Element    xpath=//button[contains(@class, "ant-btn") and contains(@class, "ant-btn-primary") and contains(@class, "ant-btn-sm") and .//span[text()="OK"]]
    Sleep    ${TIMER}

Choix Récurence
    Click Element    xpath=//div[@class="ant-select-selector" and .//input[@id='recurrence_recurrenceName']]
    Wait Until Element Is Visible    xpath=//div[contains(@class, "ant-select-item-option-content") and text()=${SEANCE_RECUR}]    timeout=5s
    Click Element    xpath=//div[contains(@class, "ant-select-item-option-content") and text()=${SEANCE_RECUR}]

 Choix Vacances
    IF    ${DISPO_VACANCES} == "Oui"
        Click Element    xpath=//input[@id='scheduleDuringHolidays']        
    END

Ajouter seance
    # Validation de l'ajout de la séance
    Click Element    xpath=//div[contains(@class, "hp-d-flex") and contains(@class, "hp-justify-content-end")]/button[contains(text(), "Ajouter")]