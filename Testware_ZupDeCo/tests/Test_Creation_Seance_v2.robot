*** Settings ***
Library    SeleniumLibrary
Library    Screenshot
Library    DateTime
Library    String
Test Teardown    Fermeture navigateur
Resource    ../resources/Keywords.robot

#Cas de test faisant appels à des mots clés

*** Test Cases ***
Test Creation_Seance
    # Vérification de la connectivité et de la connexion
    Test Connexion_Admin
    
    # Début du test - Ouverture du navigateur et connexion
    Ouvrir le navigateur et se connecter

    Clic bouton "Tutorat"
    Clic bouton "Seances"
    Clic bouton "Nouvelle séance"
    Choix du Programme
    Choix Type de séance
    Saisie Tuteur
    Saisie Eleve
    Choix Statut
    Choix Lieu
    Choix Date et heure début
    Choix Date et heure fin
    Choix Récurence
    Choix Vacances
    Ajouter seance

    # Femeture navigateur (y compris en cas d'erreur)
    Sleep    2s
    [Teardown]    Fermeture navigateur