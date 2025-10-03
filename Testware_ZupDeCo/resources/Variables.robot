*** Variables ***
# LOGIN_URL = URL de connexion
${LOGIN_URL}    https://zupdeco-preprod-5qvv9.ondigitalocean.app
# BROWSER = Navigateur utilisé pour les tests
${BROWSER}    Firefox
# USERNAME = Nom d'utilisateur pour la connexion
${USERNAME}    zupdeco.org@yopmail.com
# PASSWORD = Mot de passe pour la connexion
${PASSWORD}    Zupdeco2024*
# Programme
${SEANCE_PROG}    "HomeClasse"
# Type de séance
${SEANCE_TYPE}    "Individuel"
# Nom du tuteur
${SEANCE_TUTEUR}    Zineb Belfous
# Nom de l'élève
${SEANCE_ELEVE}    hedi erray
# Statut de la séance
${SEANCE_STATUT}    "Programmée"
# Lieu de la séance
${SEANCE_LIEU}    "Domicile" 
# Récurence de la séance
${SEANCE_RECUR}    "Une seule fois"
# Disponibilité pendant les vacances
${DISPO_VACANCES}    "Oui"
# Temps d'attente entre les actions (en secondes)
${TIMER}    2s